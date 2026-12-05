#!/usr/bin/env python3
"""Check an image file against its Roblox destination before upload or use.

Free and local: reads the file only, never uploads. Requires Pillow
(`pip install pillow`). Platform facts come from
.agents/skills/roblox-image-generation/references/game-image-specs.md;
items marked "guidance" are production defaults, not platform limits.

Usage
  python scripts/check_image.py FILE --kind icon|thumbnail|texture|ui|skybox-face|flipbook|normal
                                [--grid 2|4|8] [--tileable]
Exit code 1 when a platform requirement fails.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

try:
    from PIL import Image, ImageChops, ImageStat
except ImportError:
    sys.exit("Pillow is required: pip install pillow")

FORMATS = {".png", ".jpg", ".jpeg", ".tga", ".bmp"}
THUMB_FORMATS = FORMATS | {".gif"}
fails: list[str] = []
notes: list[str] = []


def fail(message: str) -> None:
    fails.append(message)


def note(message: str) -> None:
    notes.append(message)


def check_size(kind: str, width: int, height: int, grid: int | None) -> None:
    square = width == height
    if kind == "icon":
        if not square or width < 512:
            fail(f"experience icon must be square and at least 512x512, got {width}x{height}")
    elif kind == "thumbnail":
        if abs(width / height - 16 / 9) > 0.01:
            fail(f"thumbnail must be 16:9 or it is stretched, got {width}x{height}")
        elif (width, height) != (1920, 1080):
            note("guidance: 1920x1080 is the recommended thumbnail size")
    elif kind in ("texture", "normal"):
        if max(width, height) > 4096:
            fail(f"texture exceeds 4096 px, got {width}x{height}")
        elif max(width, height) > 1024:
            note("guidance: mesh texture spaces are documented at 1024 px; confirm higher resolution renders in the target build")
        if width & (width - 1) or height & (height - 1):
            note("guidance: power-of-two sizes tile and mip cleanly")
    elif kind == "ui":
        if max(width, height) > 512:
            note("guidance: UI images above 512 px rarely gain visible detail; size to screen coverage")
    elif kind == "skybox-face":
        if not square:
            fail(f"skybox faces should be square and equal in size, got {width}x{height}")
    elif kind == "flipbook":
        if grid is None:
            fail("flipbook needs --grid 2, 4 or 8 to match FlipbookLayout")
        elif not square or width % grid:
            fail(f"flipbook sheet should be square and divisible by {grid}, got {width}x{height}")


def check_alpha(image: Image.Image) -> None:
    if "A" not in image.getbands():
        return
    rgba = image.convert("RGBA")
    alpha = rgba.getchannel("A")
    histogram = alpha.histogram()
    total = rgba.width * rgba.height
    clear, partial = histogram[0], total - histogram[0] - histogram[255]
    if clear == 0:
        note("alpha channel present but fully opaque; drop it to save memory")
        return
    opaque_mask = alpha.point(lambda a: 255 if a >= 250 else 0)
    clear_mask = alpha.point(lambda a: 255 if a == 0 else 0)
    if opaque_mask.getbbox() is None:
        return
    opaque_mean = ImageStat.Stat(rgba.convert("RGB"), opaque_mask).mean
    clear_mean = ImageStat.Stat(rgba.convert("RGB"), clear_mask).mean
    gap = max(abs(a - b) for a, b in zip(opaque_mean, clear_mean))
    if gap > 64:
        note(
            f"heuristic: transparent pixels average a color far from the subject ({gap:.0f}/255); "
            "edges may show a halo under filtering, so dilate edge colors into transparent areas"
        )
    note(f"alpha: {100 * clear / total:.1f}% transparent, {100 * partial / total:.1f}% partial")


def check_tileable(image: Image.Image) -> None:
    gray = image.convert("L")
    w, h = gray.size
    if w < 4 or h < 4:
        return

    def mean_diff(a: Image.Image, b: Image.Image) -> float:
        return ImageStat.Stat(ImageChops.difference(a, b)).mean[0]

    # Compare each wrap edge with the average neighbor difference along the same axis.
    seam_x = mean_diff(gray.crop((w - 1, 0, w, h)), gray.crop((0, 0, 1, h)))
    seam_y = mean_diff(gray.crop((0, h - 1, w, h)), gray.crop((0, 0, w, 1)))
    inner_x = mean_diff(gray.crop((0, 0, w - 1, h)), gray.crop((1, 0, w, h)))
    inner_y = mean_diff(gray.crop((0, 0, w, h - 1)), gray.crop((0, 1, w, h)))
    ratio = max(seam_x / max(inner_x, 1.0), seam_y / max(inner_y, 1.0))
    if ratio > 2.0:
        fail(f"wrap seam is {ratio:.1f}x stronger than interior neighbor variation; not seamless")
    else:
        note(f"wrap seam ratio {ratio:.1f} (<= 2.0 passes); still review a 3x3 tiling for repeated features")


def check_normal(image: Image.Image) -> None:
    r, g, b = ImageStat.Stat(image.convert("RGB")).mean
    if b < 180 or abs(r - 128) > 40 or abs(g - 128) > 40:
        fail(f"mean color ({r:.0f},{g:.0f},{b:.0f}) does not look like a tangent-space normal map (about 128,128,255)")
    else:
        note("normal map mean is plausible; confirm OpenGL Y+ by checking that raised edges are lit from above")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("file")
    parser.add_argument("--kind", required=True, choices=["icon", "thumbnail", "texture", "ui", "skybox-face", "flipbook", "normal"])
    parser.add_argument("--grid", type=int, choices=[2, 4, 8])
    parser.add_argument("--tileable", action="store_true")
    args = parser.parse_args()

    path = Path(args.file)
    allowed = THUMB_FORMATS if args.kind == "thumbnail" else FORMATS
    if path.suffix.lower() not in allowed:
        fail(f"format {path.suffix} is not accepted for {args.kind}: {sorted(allowed)}")
    with Image.open(path) as image:
        image.load()
        print(f"{path.name}: {image.width}x{image.height} {image.mode}")
        check_size(args.kind, image.width, image.height, args.grid)
        check_alpha(image)
        if args.tileable:
            check_tileable(image)
        if args.kind == "normal":
            check_normal(image)

    for message in notes:
        print(f"note: {message}")
    for message in fails:
        print(f"FAIL: {message}")
    print("result: " + ("fail" if fails else "pass (platform checks); judge style and readability in context"))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
