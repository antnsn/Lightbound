"""Lightbound's painted proc icons (the same script as Ragebound's tools/react_art): the maintainer's paintings (one per ability, next to this
script), brought to life the way Felbound's Nightfall and Stormbound's Maelstrom hammer were: the
painting stays sharp and still, the life is laid on top.

  ~/.venvs/taichi/bin/python painted.py <out dir> [Media dir] [ability ...]
  (any Python with numpy + pillow; no abilities given: all of them)

Per ability (ART below): a halo round the painting that breathes; light that sweeps along it toward
the point it strikes with, catching the bright paint (blade edges, flames) and flashing a glint at
the point as it arrives; wisps of fire torn back off the flames. Every motion repeats a whole number
of times per loop, so frame LOOP is frame 0. Writes <Name>.tga (the still, 128 px) and
<Name>Loop.tga (96 frames of 128 px, 16 x 8 grid, 2048 x 1024) to [Media dir] (default <out dir>),
and <name>-loop.png (frames at 256 px) + <name>-preview.png to <out dir>.
"""
import math
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

N = 512
LOOP, FRAME, COLS, ROWS = 96, 128, 16, 8
TAU = 2 * math.pi
MARGIN = 0.84                 # the painting's share of the frame
HERE = os.path.dirname(os.path.abspath(__file__))

# back -> tip: the way the light sweeps (fractions of the painting, x right, y down); glint: where
# the star flashes as the light passes (default the tip). Colours: the halo (wide, tight), the light
# on the fire and on the rest, the wisps. wisp_from: "fire" (off the flames) or "edge" (the outline);
# wisp_dir: None (torn back against the sweep) or a direction such as (0, -1) (rising).
# sweep_gain: how strong the light is. spot: a glow that flares in time with the glint
# (centre, radius, colour), such as an eye.
ART = {
    # a skull in holy fire: golden light, flames rising, its eyes and mouth blazing in time
    "exorcism": dict(name="Exorcism", back=(0.92, 0.50), tip=(0.10, 0.52), glint=(0.24, 0.50),
                     halo_wide=(255, 160, 20), halo_tight=(255, 235, 140),
                     fire_light=(255, 250, 220), metal_light=(255, 250, 220), sweep_gain=0.45,
                     wisp=(255, 190, 50), wisp_core=(255, 255, 225), wisp_from="fire", wisp_dir=(0, -1),
                     wisps=30, wisp_size=(3.0, 6.0),
                     spot=((0.40, 0.50), 0.26, (255, 255, 235)), spot_mask="bright", seed=5),
}


def band(x, lo, hi):
    t = np.clip((x - lo) / (hi - lo), 0, 1)
    return t * t * (3 - 2 * t)


def blur(a, r):
    """About a Gaussian of radius r: three box blurs (cumulative sums), edges padded."""
    a = a.astype(np.float32)
    k = max(1, int(round(r * 0.9)))
    for _ in range(3):
        for axis in (0, 1):
            pad = [(k + 1, k) if i == axis else (0, 0) for i in range(2)]
            c = np.cumsum(np.pad(a, pad, mode="edge"), axis=axis)
            n = c.shape[axis]
            a = (np.take(c, range(2 * k + 1, n), axis=axis) - np.take(c, range(0, n - 2 * k - 1), axis=axis)) / (2 * k + 1)
    return a


def rgba(col, a):
    return Image.fromarray(np.dstack([np.clip(col, 0, 255), np.clip(a, 0, 1) * 255]).astype(np.uint8), "RGBA")


class Icon:
    def __init__(self, key, cfg):
        self.key, self.cfg = key, cfg
        # a margin round the painting, so the halo, the wisps and the glint have room
        src = Image.open(os.path.join(HERE, key + ".png")).convert("RGBA")
        inner = int(N * MARGIN)
        im = Image.new("RGBA", (N, N), (0, 0, 0, 0))
        im.paste(src.resize((inner, inner), Image.LANCZOS), ((N - inner) // 2, (N - inner) // 2))
        c = np.array(im, np.float32)
        self.A = c[..., 3] / 255
        self.COL = c[..., :3]
        r, g, b = c[..., 0], c[..., 1], c[..., 2]
        self.LUM = (0.3 * r + 0.59 * g + 0.11 * b) / 255
        # fire: red, orange and yellow paint (red well above blue); the rest is metal and gold
        self.FIRE = self.A * band(r - b, 60, 120) * band(r - g, 20, 70)
        off = (1 - MARGIN) / 2 * N
        self.back = np.array(cfg["back"]) * N * MARGIN + off
        self.tip = np.array(cfg["tip"]) * N * MARGIN + off
        self.glint_pt = np.array(cfg.get("glint", cfg["tip"])) * N * MARGIN + off
        ax = self.tip - self.back
        self.len = float(np.linalg.norm(ax))
        self.ax = ax / self.len
        yy, xx = np.mgrid[0:N, 0:N].astype(np.float32)
        self.U = ((xx - self.back[0]) * self.ax[0] + (yy - self.back[1]) * self.ax[1]) / self.len   # 0 back, 1 tip
        self.glint_u = float((self.glint_pt - self.back) @ self.ax) / self.len
        self.SPOT = None
        if cfg.get("spot"):
            (sx, sy), sr, scol = cfg["spot"]
            cx, cy, rr = sx * N * MARGIN + off, sy * N * MARGIN + off, sr * N * MARGIN
            # what the spot lights: an iris (greener than red) or the brightest paint (eyes of light)
            if cfg.get("spot_mask") == "bright":
                iris = band(self.LUM, 0.80, 0.95)
            else:
                iris = band(c[..., 1] - c[..., 0], 5, 40)
            self.SPOT = np.exp(-(((xx - cx) ** 2 + (yy - cy) ** 2) / (rr * rr))) * self.A * iris
            self.spot_col = np.array(scol, np.float32)
        self.HALO_W = blur(self.A, 16)
        self.HALO_T = blur(self.A, 5)
        self.rng = np.random.default_rng(cfg["seed"])
        src_mask = self.FIRE if cfg.get("wisp_from", "fire") == "fire" else self.A
        edge = np.clip(src_mask - blur(src_mask, 3), 0, 1) * 3
        ys, xs = np.nonzero(edge > 0.4)
        count, small = cfg.get("wisps", 24), cfg.get("wisp_size", (5.0, 9.0))
        picks = self.rng.choice(len(xs), min(count, len(xs)), replace=False)
        side = np.array([-self.ax[1], self.ax[0]])
        self.wisps = []
        for k in picks:
            p = np.array([float(xs[k]), float(ys[k])])
            rel = p - (self.back + self.ax * ((p - self.back) @ self.ax))
            out = rel / (np.linalg.norm(rel) + 1e-6)
            self.wisps.append(dict(p=p, out=out, off=self.rng.random(), life=self.rng.uniform(0.22, 0.38),
                                   speed=self.rng.uniform(0.16, 0.28) * N, size=self.rng.uniform(*small),
                                   sway=self.rng.uniform(0.01, 0.025) * N, side=side))

    def breathe(self, ph):
        x = TAU * ph
        return 0.62 + 0.25 * math.sin(2 * x) + 0.08 * math.sin(10 * x + 1.1) + 0.05 * math.sin(14 * x + 0.3)

    def sweep(self, ph):
        """Two bands of light per loop running from the back to the tip; returns the light and how
        close each band is to the tip (for the glint)."""
        out = np.zeros_like(self.U)
        glint = 0.0
        for k in range(2):
            c = ((ph * 2 + k * 0.5) % 1.0) * 1.4 - 0.2
            out += np.exp(-((self.U - c) / 0.09) ** 2)
            glint = max(glint, math.exp(-((c - self.glint_u) / 0.07) ** 2))
        return out, glint

    def wisp_layer(self, ph):
        col, core = tuple(self.cfg["wisp"]), tuple(self.cfg["wisp_core"])
        layer = Image.new("RGBA", (N, N), col + (0,))   # transparent in the wisp colour: blurs keep it
        d = ImageDraw.Draw(layer)
        for w in self.wisps:
            age = (ph - w["off"]) % 1.0
            if age >= w["life"]:
                continue
            t = age / w["life"]
            b = min(1.0, t * 6) * (1 - t) ** 1.4

            way = (np.array(self.cfg["wisp_dir"]) * 0.85 + w["out"] * 0.35) if self.cfg.get("wisp_dir") else (-self.ax * 0.8 + w["out"] * 0.5)

            def pos(tt):  # torn back against the strike (or rising), and out from it
                return (w["p"] + way * w["speed"] * tt
                        + w["side"] * w["sway"] * math.sin(TAU * (1.5 * tt + w["off"])))
            for q in range(20):
                tt = max(0.0, t - q * 0.012)
                x, y = pos(tt)
                r = w["size"] * (1 - q / 21) * (1 - 0.55 * t)
                d.ellipse([x - r, y - r, x + r, y + r], fill=col + (int(150 * b * (1 - q / 20)),))
            x, y = pos(t)
            r = w["size"] * 0.4 * (1 - 0.5 * t)
            d.ellipse([x - r, y - r, x + r, y + r], fill=core + (int(230 * b),))
        out = Image.new("RGBA", (N, N), (0, 0, 0, 0))
        g = layer.filter(ImageFilter.GaussianBlur(5))
        out.alpha_composite(g); out.alpha_composite(g)
        out.alpha_composite(layer.filter(ImageFilter.GaussianBlur(1.0)))
        return out

    def glint_layer(self, strength):
        """A four-pointed star of light on the tip."""
        layer = Image.new("RGBA", (N, N), (255, 245, 210, 0))   # transparent in the star colour: blurs keep it
        if strength < 0.02:
            return layer
        d = ImageDraw.Draw(layer)
        x, y = self.glint_pt if "glint" in self.cfg else self.tip + (-self.ax) * 0.03 * N
        a = int(255 * strength)
        L, w = 0.16 * N * (0.6 + 0.4 * strength), 2.5
        for dx, dy in ((1, 0), (0, 1), (0.7, 0.7), (0.7, -0.7)):
            s = L if dx * dy == 0 else L * 0.5
            d.polygon([(x - dx * s, y - dy * s), (x - dy * w, y + dx * w), (x + dx * s, y + dy * s), (x + dy * w, y - dx * w)],
                      fill=(255, 245, 210, a))
        r = 6 * (0.5 + strength)
        d.ellipse([x - r, y - r, x + r, y + r], fill=(255, 255, 240, a))
        out = Image.new("RGBA", (N, N), (0, 0, 0, 0))
        out.alpha_composite(layer.filter(ImageFilter.GaussianBlur(6)))
        out.alpha_composite(layer.filter(ImageFilter.GaussianBlur(1.2)))
        return out

    def frame(self, ph, still=False):
        cfg = self.cfg
        k = 0.55 if still else self.breathe(ph)
        out = Image.new("RGBA", (N, N), (0, 0, 0, 0))
        hw = np.clip(self.HALO_W * 1.3, 0, 1) * (0.25 + 0.45 * k)
        out.alpha_composite(rgba(np.broadcast_to(np.array(cfg["halo_wide"], np.float32), (N, N, 3)), hw))
        ht = np.clip(self.HALO_T * 1.5, 0, 1) * (0.15 + 0.45 * k)
        out.alpha_composite(rgba(np.broadcast_to(np.array(cfg["halo_tight"], np.float32), (N, N, 3)), ht))
        if still:
            light, glint = np.zeros_like(self.U), 0.0
        else:
            light, glint = self.sweep(ph)
        gain = light * band(self.LUM, 0.3, 0.8) * cfg.get("sweep_gain", 0.75) + band(self.LUM, 0.75, 0.95) * self.A * (0.10 + 0.25 * k)
        fire = (self.FIRE / np.maximum(self.A, 1e-3))[..., None]
        tint = np.array(cfg["fire_light"], np.float32) * fire + np.array(cfg["metal_light"], np.float32) * (1 - fire)
        col = self.COL + (tint - self.COL) * np.clip(gain, 0, 1)[..., None]
        out.alpha_composite(rgba(col, self.A))
        if self.SPOT is not None:  # the spot flares as the light passes, and simmers with the halo
            sp = self.SPOT * np.clip(0.15 + 0.25 * k + 0.9 * glint, 0, 1)
            col = col + (self.spot_col - col) * (sp * 0.75)[..., None]
            out.alpha_composite(rgba(col, self.A))
            out.alpha_composite(rgba(np.broadcast_to(self.spot_col, (N, N, 3)), blur(sp, 4) * 0.5))
        out.alpha_composite(rgba(tint, blur(np.clip(gain, 0, 1) * self.A, 6) * 0.45))
        if not still:
            out.alpha_composite(self.wisp_layer(ph))
            out.alpha_composite(self.glint_layer(glint))
        return out

    def build(self, out, media):
        name = self.cfg["name"]
        sheet = Image.new("RGBA", (FRAME * COLS, FRAME * ROWS), (0, 0, 0, 0))
        big = Image.new("RGBA", (256 * COLS, 256 * ROWS), (0, 0, 0, 0))
        picks = (0, 16, 32, 48, 64, 80)
        strip = Image.new("RGBA", (256 * len(picks), 256), (20, 22, 28, 255))
        self.frame(0, still=True).resize((FRAME, FRAME), Image.LANCZOS).save(os.path.join(media, name + ".tga"))
        for i in range(LOOP):
            f = self.frame(i / LOOP)
            sheet.paste(f.resize((FRAME, FRAME), Image.LANCZOS), ((i % COLS) * FRAME, (i // COLS) * FRAME))
            b = f.resize((256, 256), Image.LANCZOS)
            big.paste(b, ((i % COLS) * 256, (i // COLS) * 256))
            if i in picks:
                strip.alpha_composite(b, (picks.index(i) * 256, 0))
        sheet.save(os.path.join(media, name + "Loop.tga"))
        big.save(os.path.join(out, self.key + "-loop.png"))
        strip.save(os.path.join(out, self.key + "-preview.png"))
        print("wrote", name + ".tga and", name + "Loop.tga")


def main():
    out = sys.argv[1]
    media = sys.argv[2] if len(sys.argv) > 2 else out
    keys = sys.argv[3:] or list(ART)
    os.makedirs(out, exist_ok=True)
    for key in keys:
        Icon(key, ART[key]).build(out, media)


if __name__ == "__main__":
    main()
