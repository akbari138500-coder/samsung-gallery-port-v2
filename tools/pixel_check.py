#!/usr/bin/env python3
"""Fail if a Gallery screenshot shows grey placeholders instead of
the seeded colourful photos.

Usage: pixel_check.py <png> <min_saturated_fraction> <min_hues>
A pixel counts as saturated when max(r,g,b)-min(r,g,b) > 80 and
max(r,g,b) > 100. Grey placeholders, white/black UI and text score
~0; the seeded solid-colour photos cover most of the timeline grid
and the album cards, in many distinct hues.
"""
import colorsys
import sys

from PIL import Image


def main():
    path, min_frac, min_hues = sys.argv[1], float(sys.argv[2]), int(sys.argv[3])
    im = Image.open(path).convert("RGB")
    w, h = im.size
    # Sample every 4th pixel: plenty for a fraction estimate.
    px = list(im.resize((w // 4, h // 4)).getdata())
    saturated = 0
    hues = set()
    for r, g, b in px:
        mx, mn = max(r, g, b), min(r, g, b)
        if mx - mn > 80 and mx > 100:
            saturated += 1
            hue = colorsys.rgb_to_hsv(r / 255, g / 255, b / 255)[0]
            hues.add(int(hue * 12))
    frac = saturated / max(len(px), 1)
    print(f"{path}: {w}x{h} saturated={frac:.3f} "
          f"(need >={min_frac}) hues={len(hues)} (need >={min_hues}) "
          f"hue_buckets={sorted(hues)}")
    if frac < min_frac or len(hues) < min_hues:
        print("FAIL: thumbnails look grey/placeholder, not the "
              "seeded colourful photos")
        return 1
    print("OK: colourful thumbnails visible")
    return 0


if __name__ == "__main__":
    sys.exit(main())
