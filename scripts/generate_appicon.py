#!/usr/bin/env python3
"""
Programmatic AppIcon generator for Reality-Distortion iOS.

Emits a 1024x1024 master PNG plus all iOS-required sizes into the
Assets.xcassets/AppIcon.appiconset bundle, and writes a Contents.json that
the asset compiler will index.

Design: dark slate background (#0a0a0f) → violet radial gradient (#8b5cf6 →
#581c87) center, with a stylized fractured-frame mark (concentric rotated
squares + a small displaced offset) to signal "reality distortion."

Single-file PNG generator using only stdlib + zlib + struct. No PIL.
"""

from __future__ import annotations

import struct
import zlib
import math
import json
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
ICONSET = REPO / "RealityDistortion" / "Assets.xcassets" / "AppIcon.appiconset"

MASTER_SIZE = 1024


def write_png(filename: Path, width: int, height: int, pixels: bytearray) -> None:
    """Write an RGBA PNG to disk."""
    def chunk(tag: bytes, data: bytes) -> bytes:
        return (
            struct.pack(">I", len(data))
            + tag
            + data
            + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF)
        )

    sig = b"\x89PNG\r\n\x1a\n"
    ihdr = struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0)  # RGBA
    # Filter: prepend 0 to each scanline
    raw = bytearray()
    stride = width * 4
    for y in range(height):
        raw.append(0)
        raw.extend(pixels[y * stride:(y + 1) * stride])
    idat = zlib.compress(bytes(raw), 9)
    iend = b""
    with filename.open("wb") as f:
        f.write(sig)
        f.write(chunk(b"IHDR", ihdr))
        f.write(chunk(b"IDAT", idat))
        f.write(chunk(b"IEND", iend))


def lerp(a: tuple[int, int, int], b: tuple[int, int, int], t: float) -> tuple[int, int, int]:
    t = max(0.0, min(1.0, t))
    return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3))


def render_master(size: int) -> bytearray:
    """Render the master icon. Returns RGBA pixel buffer."""
    pixels = bytearray(size * size * 4)
    cx = size / 2
    cy = size / 2
    # Gradient stops
    center_color = (139, 92, 246)   # #8b5cf6 violet
    mid_color = (88, 28, 135)       # #581c87 deep violet
    edge_color = (10, 10, 15)       # #0a0a0f near-black
    max_radius = size * 0.65

    # Pre-compute fractured-frame geometry — three concentric squares with
    # progressively larger rotations, plus a small offset highlight square.
    frames = [
        {"size_frac": 0.62, "rot_deg": 0, "stroke_frac": 0.012, "color": (255, 255, 255), "alpha": 0.92},
        {"size_frac": 0.50, "rot_deg": 8, "stroke_frac": 0.010, "color": (236, 72, 153), "alpha": 0.88},  # pink
        {"size_frac": 0.38, "rot_deg": -14, "stroke_frac": 0.008, "color": (139, 92, 246), "alpha": 1.0}, # violet
        # offset displacement square (the "reality distortion")
        {"size_frac": 0.20, "rot_deg": 22, "stroke_frac": 0.012,
         "color": (255, 255, 255), "alpha": 1.0, "offset_x": 0.04, "offset_y": -0.03},
    ]

    # Pre-compute squared distances and corner check for each frame
    def in_square_ring(px: float, py: float, fcx: float, fcy: float,
                        half: float, theta_rad: float, half_inner: float) -> bool:
        """Return True if (px,py) is inside the rotated square outline (between half_inner and half)."""
        # Rotate (px,py) around (fcx,fcy) by -theta
        dx = px - fcx
        dy = py - fcy
        ct = math.cos(-theta_rad)
        st = math.sin(-theta_rad)
        rx = dx * ct - dy * st
        ry = dx * st + dy * ct
        ax = abs(rx)
        ay = abs(ry)
        outer = max(ax, ay) <= half
        inner = max(ax, ay) <= half_inner
        return outer and not inner

    for y in range(size):
        for x in range(size):
            # Radial gradient from center
            dx = x - cx
            dy = y - cy
            r = math.sqrt(dx * dx + dy * dy)
            t = r / max_radius
            if t < 0.5:
                col = lerp(center_color, mid_color, t * 2)
            elif t < 1.2:
                col = lerp(mid_color, edge_color, (t - 0.5) / 0.7)
            else:
                col = edge_color

            # Slight vignette darkening at far edges
            if t > 1.0:
                fade = max(0.0, 1.0 - (t - 1.0) * 0.8)
                col = lerp(edge_color, col, fade)

            r_out, g_out, b_out = col

            # Compose frames (back-to-front)
            for frame in frames:
                half = (frame["size_frac"] * size) / 2
                stroke = max(2, int(frame["stroke_frac"] * size))
                half_inner = half - stroke
                theta = math.radians(frame["rot_deg"])
                fcx = cx + frame.get("offset_x", 0) * size
                fcy = cy + frame.get("offset_y", 0) * size
                if in_square_ring(x, y, fcx, fcy, half, theta, half_inner):
                    alpha = frame["alpha"]
                    fcol = frame["color"]
                    r_out = int(r_out * (1 - alpha) + fcol[0] * alpha)
                    g_out = int(g_out * (1 - alpha) + fcol[1] * alpha)
                    b_out = int(b_out * (1 - alpha) + fcol[2] * alpha)

            i = (y * size + x) * 4
            pixels[i] = r_out
            pixels[i + 1] = g_out
            pixels[i + 2] = b_out
            pixels[i + 3] = 255

    return pixels


def downscale(master: bytearray, mw: int, mh: int, target: int) -> bytearray:
    """Nearest-neighbor + simple 2x2 box average downscale to `target` size."""
    out = bytearray(target * target * 4)
    scale = mw / target
    for y in range(target):
        sy = int(y * scale)
        for x in range(target):
            sx = int(x * scale)
            # Box-average 2x2 to reduce aliasing
            r = g = b = a = 0
            samples = 0
            for oy in range(2):
                for ox in range(2):
                    px = min(mw - 1, sx + ox)
                    py = min(mh - 1, sy + oy)
                    src = (py * mw + px) * 4
                    r += master[src]
                    g += master[src + 1]
                    b += master[src + 2]
                    a += master[src + 3]
                    samples += 1
            dst = (y * target + x) * 4
            out[dst] = r // samples
            out[dst + 1] = g // samples
            out[dst + 2] = b // samples
            out[dst + 3] = a // samples
    return out


# iOS app icon size manifest (modern: just the 1024x1024 marketing size is
# strictly required; Xcode 14+ auto-generates other sizes. But we generate the
# legacy size set for backwards compatibility.)
SIZES = [
    # (filename, pt-size, scale)
    ("icon-1024.png", 1024, 1),
]

CONTENTS_JSON = {
    "images": [
        {
            "filename": "icon-1024.png",
            "idiom": "universal",
            "platform": "ios",
            "size": "1024x1024"
        }
    ],
    "info": {"author": "xcode", "version": 1}
}


def main():
    ICONSET.mkdir(parents=True, exist_ok=True)
    print(f"[appicon] Rendering master {MASTER_SIZE}x{MASTER_SIZE} ...")
    master = render_master(MASTER_SIZE)

    for fname, pt, scale in SIZES:
        size = pt * scale
        if size == MASTER_SIZE:
            buf = master
        else:
            buf = downscale(master, MASTER_SIZE, MASTER_SIZE, size)
        write_png(ICONSET / fname, size, size, buf)
        print(f"[appicon] Wrote {fname} ({size}x{size})")

    with (ICONSET / "Contents.json").open("w") as f:
        json.dump(CONTENTS_JSON, f, indent=2)
    print(f"[appicon] Wrote Contents.json")

    print(f"[appicon] Done. Master + manifest in {ICONSET}")


if __name__ == "__main__":
    main()
