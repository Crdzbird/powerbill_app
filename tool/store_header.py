#!/usr/bin/env python3
"""Builds the App Store product page header and search results art.

    python3 tool/store_header.py

Reads  store/screenshots/*.png, the same captures tool/store_art.py frames
Writes store/header/header.png             3840x1646, the product page header
       store/header/search-<lang>.png     3840x2560, shown in search results

App Store Connect crops both to fit whichever device shows them, keeping the
middle, so everything that has to be seen sits in a centred column and the
edges only carry the gradient.

The header has no words on it: the page lays the icon, the name and the Get
button over its lower part, and anything written there would be covered.
"""
from pathlib import Path

from PIL import Image, ImageDraw

import store_art as art

OUT = art.ROOT / "store/header"

HEADER = (3840, 1646)
SEARCH = (3840, 2560)

SEARCH_COPY = {
    "en": ("Electricity prices in Spain,\nhour by hour",
           "The price right now, and the cheapest hours to run the washer or charge the car."),
    "es": ("El precio de la luz, hora a hora",
           "Lo que cuesta ahora y las horas más baratas para la lavadora o el coche."),
}


def phones(canvas: Image.Image, names: list[str], centre_x: int, top: int,
           width: int, step: int, drop: int) -> None:
    """Three screens, the middle one forward and higher, side ones behind."""
    order = [(0, -step, drop), (2, step, drop), (1, 0, 0)]
    for index, dx, dy in order:
        w = width if index == 1 else round(width * 0.88)
        shot = Image.open(art.SHOTS / names[index]).convert("RGB")
        shot = shot.resize((w, round(shot.height * w / shot.width)), Image.LANCZOS)
        device = art.bezel(shot, round(w * 0.058), rim=max(round(w * 0.016), 8))
        x = centre_x + dx - device.width // 2
        y = top + dy
        canvas.alpha_composite(
            art.shadow(device.size, round(w * 0.07), round(w * 0.045), round(w * 0.012)),
            (x - round(w * 0.09), y - round(w * 0.075)),
        )
        canvas.alpha_composite(device, (x, y))


def stage(size: tuple[int, int], light_y: int) -> Image.Image:
    w, h = size
    canvas = art.gradient(size, art.BRAND, art.INK).convert("RGBA")
    canvas.alpha_composite(art.glow(size, (w // 2, light_y), round(h * 0.6), SOFT_LIFT))
    return canvas


SOFT_LIFT = (58, 108, 142)

TRIO = ["02-best-hours.png", "01-dashboard.png", "04-day-trend.png"]


def header() -> None:
    w, h = HEADER
    canvas = stage(HEADER, round(h * 0.45))
    phones(canvas, TRIO, w // 2, round(h * 0.1), 780, 780, 150)
    path = OUT / "header.png"
    canvas.convert("RGB").save(path, "PNG")
    print(f"  {path.relative_to(art.ROOT)}")


def search(lang: str) -> None:
    w, h = SEARCH
    art.set_canvas(w, h)
    canvas = stage(SEARCH, round(h * 0.7))
    draw = ImageDraw.Draw(canvas)
    head, sub = SEARCH_COPY[lang]
    column = 2200
    y = 190
    for size in (150, 138, 126, 116):
        f_head = art.font("black", size)
        lines = [part for chunk in head.split("\n")
                 for part in art.wrap(draw, chunk, f_head, column + 400)]
        if len(lines) == 1 or len(lines[-1].split()) > 1:
            break
    for line in lines:
        lw = draw.textlength(line, font=f_head)
        draw.text(((w - lw) / 2, y), line, font=f_head, fill=art.PAPER)
        y += round(size * 1.17)
    y += 30
    for line in art.wrap(draw, sub, art.font("regular", 80), column):
        lw = draw.textlength(line, font=art.font("regular", 80))
        draw.text(((w - lw) / 2, y), line, font=art.font("regular", 80), fill=(214, 228, 240))
        y += 104
    phones(canvas, TRIO, w // 2, y + 110, 860, 860, 150)
    path = OUT / f"search-{lang}.png"
    canvas.convert("RGB").save(path, "PNG")
    print(f"  {path.relative_to(art.ROOT)}")


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    print("Product page header and search results")
    header()
    for lang in SEARCH_COPY:
        search(lang)


if __name__ == "__main__":
    main()
