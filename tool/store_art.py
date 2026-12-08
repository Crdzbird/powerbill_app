#!/usr/bin/env python3
"""Builds App Store artwork from the raw simulator captures.

Run it again whenever the screenshots are retaken, nothing here is hand-placed,
so the set stays consistent instead of drifting the way hand-edited artwork does.

    python3 tool/store_art.py

Reads  store/screenshots/*.png   (1320x2868, the 6.9" size Apple asks for)
Writes store/appstore/*.png      framed, captioned, same size
       store/banners/*.png       wide art for a site or a press kit

The headlines are the app's own words, taken from its Features screen. They are
not marketing copy invented for the store, which would be a claim nobody had
checked against what the app does.
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parent.parent
SHOTS = ROOT / "store/screenshots"
FONTS = ROOT / "packages/app/assets/fonts/kansas"
ICON = ROOT / "packages/app/macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_512.png"

# Sampled from the app itself rather than picked: the steel blue its controls
# actually use, with a darker partner mixed from it for the gradient.
INK = (26, 52, 72)
BRAND = (48, 96, 128)
LIFT = (74, 134, 172)
PAPER = (248, 249, 255)

# The canvas being drawn. Both store slots are generated from the same code,
# so this is a global the generator sets rather than a constant: every helper
# below already measures against it, and threading a size through all of them
# to change it twice per run would be worse.
W, H = 1284, 2778
SCALE = 1.0


def set_canvas(width: int, height: int) -> None:
    """Points the drawing at one of the two store sizes.

    SCALE is against the 6.9 inch phone, which every size in this file was
    picked on. An iPad page drawn with the phone's type would have a headline
    two thirds the size it should be.

    On a landscape canvas the height is what runs out first: scaled by its
    width, the unfolded iPhone Duo would set a headline so tall the device had
    no room under it. For every portrait size the width is still the smaller
    of the two, so their pages are unchanged.
    """
    global W, H, SCALE
    W, H = width, height
    SCALE = min(width, height * 0.86) / 1320


def px(value: float) -> int:
    """A size chosen on the phone canvas, at the current one."""
    return round(value * SCALE)


def font(weight: str, size: int) -> ImageFont.FreeTypeFont:
    return ImageFont.truetype(str(FONTS / f"kansasnew_{weight}.ttf"), size)


def gradient(size: tuple[int, int], top: tuple, bottom: tuple) -> Image.Image:
    """A vertical ramp, drawn a row at a time and then eased."""
    w, h = size
    ramp = Image.new("RGB", (1, h))
    px = ramp.load()
    for y in range(h):
        t = y / max(h - 1, 1)
        # Smoothstep, so the middle does not read as a hard band.
        t = t * t * (3 - 2 * t)
        px[0, y] = tuple(round(a + (b - a) * t) for a, b in zip(top, bottom))
    return ramp.resize((w, h), Image.BICUBIC)


def rounded(image: Image.Image, radius: int) -> Image.Image:
    mask = Image.new("L", image.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        [(0, 0), (image.width - 1, image.height - 1)], radius=radius, fill=255
    )
    out = image.convert("RGBA")
    out.putalpha(mask)
    return out


def shadow(size: tuple[int, int], radius: int, blur: int, spread: int) -> Image.Image:
    """A soft drop shadow shaped like the rounded card it sits behind."""
    w, h = size
    layer = Image.new("RGBA", (w + blur * 4, h + blur * 4), (0, 0, 0, 0))
    ImageDraw.Draw(layer).rounded_rectangle(
        [(blur * 2 - spread, blur * 2 - spread), (blur * 2 + w + spread, blur * 2 + h + spread)],
        radius=radius + spread,
        fill=(0, 0, 0, 110),
    )
    return layer.filter(ImageFilter.GaussianBlur(blur))


def bezel(screen: Image.Image, radius: int, rim: int = 16) -> Image.Image:
    """The screenshot inside a device body, with a lit edge.

    A bare rounded screenshot reads as a rectangle of app. The rim is what
    makes the eye see a phone, and the hairline inside it is what stops the
    body reading as a flat black card on a dark background.
    """
    w, h = screen.size
    body = Image.new("RGBA", (w + rim * 2, h + rim * 2), (0, 0, 0, 0))
    d = ImageDraw.Draw(body)
    d.rounded_rectangle(
        [(0, 0), (body.width - 1, body.height - 1)],
        radius=radius + rim,
        fill=(14, 22, 32, 255),
    )
    d.rounded_rectangle(
        [(2, 2), (body.width - 3, body.height - 3)],
        radius=radius + rim - 2,
        outline=(132, 166, 198, 150),
        width=3,
    )
    body.alpha_composite(rounded(screen, radius), (rim, rim))
    return body


def glow(size: tuple[int, int], centre: tuple[int, int], spread: int, colour: tuple) -> Image.Image:
    """A soft pool of light, for depth behind the device."""
    w, h = size
    small = (max(w // 6, 1), max(h // 6, 1))
    mask = Image.new("L", small, 0)
    cx, cy, r = centre[0] // 6, centre[1] // 6, spread // 6
    ImageDraw.Draw(mask).ellipse([(cx - r, cy - r), (cx + r, cy + r)], fill=255)
    mask = mask.filter(ImageFilter.GaussianBlur(r // 2)).resize(size, Image.BICUBIC)
    layer = Image.new("RGBA", size, colour + (0,))
    layer.putalpha(mask)
    return layer


def tracked(draw: ImageDraw.ImageDraw, text: str, f: ImageFont.FreeTypeFont,
            x: float, y: float, fill: tuple, track: float) -> float:
    """Draws [text] letter by letter with [track] extra between glyphs.

    Pillow has no tracking, and an eyebrow label set solid reads as a word
    rather than as a label. Returns the width drawn.
    """
    for ch in text:
        draw.text((x, y), ch, font=f, fill=fill)
        x += draw.textlength(ch, font=f) + track
    return x


def eyebrow(draw: ImageDraw.ImageDraw, text: str, y: int) -> int:
    """The small label above a headline, centred."""
    f = font("bold", px(32))
    track = px(7)
    width = sum(draw.textlength(c, font=f) + track for c in text) - track
    tracked(draw, text, f, (W - width) / 2, y, (150, 196, 232), track)
    return y + px(58)


def wrap(draw: ImageDraw.ImageDraw, text: str, f: ImageFont.FreeTypeFont, limit: int) -> list[str]:
    lines, line = [], ""
    for word in text.split():
        trial = f"{line} {word}".strip()
        if draw.textlength(trial, font=f) <= limit or not line:
            line = trial
        else:
            lines.append(line)
            line = word
    if line:
        lines.append(line)
    return lines


def caption(draw: ImageDraw.ImageDraw, head: str, sub: str, top: int,
            label: str | None = None) -> int:
    """Headline and supporting line, centred. Returns the y it ended at."""
    margin = px(96)
    limit = W - margin * 2
    y = eyebrow(draw, label, top) if label else top

    # Largest size that neither runs to three lines nor leaves one word
    # stranded on the last, "The cheapest time to run it" set at 82 put "it"
    # on a line by itself. Chosen rather than hand-tuned per headline, so
    # editing the copy cannot quietly reintroduce it.
    def fits(lines: list[str]) -> bool:
        return len(lines) <= 2 and not (len(lines) == 2 and len(lines[-1].split()) == 1)

    for size in (px(82), px(74), px(66), px(60)):
        f_head = font("black", size)
        lines = wrap(draw, head, f_head, limit)
        if fits(lines):
            break
    for line in lines:
        w = draw.textlength(line, font=f_head)
        draw.text(((W - w) / 2, y), line, font=f_head, fill=PAPER)
        y += round(size * 1.17)
    y += px(18)
    f_sub = font("regular", px(44))
    for line in wrap(draw, sub, f_sub, limit - px(60)):
        w = draw.textlength(line, font=f_sub)
        draw.text(((W - w) / 2, y), line, font=f_sub, fill=(214, 228, 240))
        y += px(58)
    return y


def stage(head: str, sub: str, label: str | None) -> tuple[Image.Image, int]:
    """The background and caption every page shares. Returns canvas and y."""
    canvas = gradient((W, H), BRAND, INK).convert("RGBA")
    # A pool of light where the device will sit, so it lifts off the gradient
    # instead of lying on it.
    centre = round(H * 0.62) if W > H else px(1750)
    canvas.alpha_composite(glow((W, H), (W // 2, centre), px(1100), LIFT))
    draw = ImageDraw.Draw(canvas)
    return canvas, caption(draw, head, sub, top=px(140), label=label)


def framed(shot: Path, head: str, sub: str, out: Path, label: str | None = None) -> None:
    """One store screenshot: caption above, the device bleeding off the bottom."""
    canvas, y = stage(head, sub, label)

    # A fraction of the canvas rather than a number of points: the two store
    # sizes have very different shapes, and 1000 of 1320 is a phone filling its
    # page while 1000 of 2064 is a phone lost on one.
    screen_w = round(W * (0.72 if W > H else 0.758))
    device = Image.open(shot).convert("RGB")
    device = device.resize((screen_w, round(device.height * screen_w / device.width)), Image.LANCZOS)
    device = bezel(device, px(58), rim=max(px(16), 8))

    # Directly under the caption rather than at a fixed line: a constant left a
    # band of empty gradient under the one-line headlines and none under the
    # two-line ones, so the set did not sit still from screen to screen.
    x = (W - device.width) // 2
    y += px(66)
    canvas.alpha_composite(
        shadow(device.size, px(74), px(46), px(12)), (x - px(92), y - px(76))
    )
    canvas.alpha_composite(device, (x, y))
    canvas.convert("RGB").save(out, "PNG")
    print(f"  {out.relative_to(ROOT)}")


# Where the medium widget sits in a 1320x2868 home screen capture, with a
# little air around it. Measured off the capture rather than derived from the
# springboard grid, which changes with the device.
WIDGET_CROP = (93, 282, 1227, 812)


def widget_page(shot: Path, head: str, sub: str, out: Path, label: str,
                crop: tuple[int, int, int, int] = WIDGET_CROP) -> None:
    """The home screen, with the widget lifted out of it and enlarged.

    The widget is the one part of this app that works with the app closed, and
    on a home screen at store scale it is a postage stamp among app icons. So
    it is shown twice: in place, which is the claim, and pulled forward at a
    size the numbers can be read at, which is the proof.
    """
    canvas, y = stage(head, sub, label)

    # The same width as every other page, and bleeding off the bottom the same
    # way, so the set reads as one set rather than as seven and an odd one.
    screen_w = round(W * (0.72 if W > H else 0.758))
    home = Image.open(shot).convert("RGB")
    device = home.resize((screen_w, round(home.height * screen_w / home.width)), Image.LANCZOS)
    device = bezel(device, px(58), rim=max(px(16), 8))

    x = (W - device.width) // 2
    y += px(66)
    canvas.alpha_composite(
        shadow(device.size, px(74), px(46), px(12)), (x - px(92), y - px(76))
    )
    canvas.alpha_composite(device, (x, y))

    # The widget again, over the icons rather than over the widgets it is
    # enlarging, and wider than the phone so it reads as lifted out of it
    # rather than as another thing on the screen.
    card = Image.open(shot).convert("RGB").crop(crop)
    card_w = round(W * 0.885)
    card = card.resize((card_w, round(card.height * card_w / card.width)), Image.LANCZOS)
    card = rounded(card, px(62))
    cx = (W - card_w) // 2
    # Over the icons on a phone, and clamped so it stays on the canvas. The
    # two store sizes have different shapes: a fraction of the device height
    # that sits the card nicely over a tall phone runs it off the bottom of a
    # squarer tablet page, taking half the price with it.
    cy = min(
        y + round(device.height * 0.63),
        H - card.height - px(44),
    )
    canvas.alpha_composite(
        shadow(card.size, px(62), px(54), px(18)), (cx - px(108), cy - px(92))
    )
    canvas.alpha_composite(card, (cx, cy))

    canvas.convert("RGB").save(out, "PNG")
    print(f"  {out.relative_to(ROOT)}")


def banner(shots: list[Path], out: Path, size: tuple[int, int] = (2400, 1260)) -> None:
    """Wide art: the mark, the name, a line about it, and three screens."""
    bw, bh = size
    canvas = gradient(size, BRAND, INK).convert("RGBA")
    draw = ImageDraw.Draw(canvas)

    icon = rounded(Image.open(ICON).convert("RGB").resize((150, 150), Image.LANCZOS), 34)
    canvas.alpha_composite(shadow(icon.size, 34, 24, 6), (150 - 48, 168 - 42))
    canvas.alpha_composite(icon, (150, 168))

    draw.text((330, 186), "PowerBill", font=font("black", 96), fill=PAPER)
    draw.text((334, 296), "Spanish electricity prices, hour by hour",
              font=font("regular", 40), fill=(198, 218, 234))

    # The text column stops short of the phones. It used to be given the full
    # width and ran underneath them, so every line was cut off mid-word.
    column = 1060
    f = font("light", 38)
    y = 470
    for line in [
        "The price right now, cheap, average or dear for today.",
        "The cheapest window to run a washing machine, and what it saves.",
        "The regulated tariff against the wholesale market.",
    ]:
        for j, part in enumerate(wrap(draw, line, f, column - 40)):
            draw.text((152 if j == 0 else 186, y), f"·  {part}" if j == 0 else part,
                      font=f, fill=(214, 228, 240))
            y += 54
        y += 14

    # Staggered, largest in front, so the group reads as one object. Shifted
    # right of the text column rather than overlapping it.
    plan = [(1500, 300, 360), (1815, 235, 400), (2130, 300, 360)]
    for shot, (cx, top, width) in zip(shots, plan):
        device = Image.open(shot).convert("RGB")
        device = device.resize((width, round(device.height * width / device.width)), Image.LANCZOS)
        device = rounded(device, 30)
        x = cx - width // 2
        canvas.alpha_composite(shadow(device.size, 30, 30, 6), (x - 60, top - 54))
        canvas.alpha_composite(device, (x, top))

    canvas.convert("RGB").crop((0, 0, bw, bh)).save(out, "PNG")
    print(f"  {out.relative_to(ROOT)}")


# Headlines are the app's own Features copy, trimmed to fit.
PAGES = [
    ("01-dashboard.png", "NOW", "Know what power costs, right now",
     "The price this hour, and whether that is cheap, average or dear for today."),
    ("02-best-hours.png", "BEST HOURS", "The cheapest time to run it",
     "The best window for a washing machine, dishwasher or dryer, and what it saves."),
    ("10-widget.png", "HOME SCREEN", "The price without opening anything",
     "Two sizes and a lock screen one, each showing the shape of the whole day."),
    ("06-charge.png", "PLAN A CHARGE", "And the cheapest hours to charge in",
     "A car does not need its hours in a row, so the planner does not ask for them."),
    ("04-day-trend.png", "THE DAY", "Every hour of the day",
     "Each hour with tax and without, coloured by how it compares."),
    ("03-compare.png", "COMPARE", "Tariff against the market",
     "The regulated tariff and the wholesale market, side by side."),
    ("05-history.png", "HISTORY", "How today compares",
     "Past days at a glance, with the month's cheapest and priciest."),
    ("08-alerts.png", "ALERTS", "Told when it is worth doing",
     "Six alerts, each worked out on the phone from that day's own prices."),
    ("09-features.png", "ALL OF IT", "Everything it does",
     "No accounts, no sign-up. Seventeen languages, and built to be read by everyone."),
]


# The iPhone slot, which App Store Connect states as 1242x2688 or 1284x2778
# (and their landscape twins). 1320x2868 is the 6.9 inch size and it is
# rejected outright by the slot this listing uploads to: "The dimensions of one
# or more screenshots are wrong." The captures stay 1320x2868, because that is
# what the simulator produces; only the canvas they are drawn on changes, and
# every size in this file scales with it.
IPHONE = (1284, 2778)

# The 6.9 inch slot, which App Store Connect now lists on its own and shows on
# every iPhone with Dynamic Island. Leaving the old set there hides the new one.
IPHONE_69 = (1320, 2868)

# The 13 inch iPad, which is the only iPad size App Store Connect insists on.
IPAD = (2064, 2752)

# Where the medium widget sits in an iPad home screen capture. Found by
# scanning for the card rather than measured by eye, then given a little air.
IPAD_WIDGET_CROP = (279, 108, 991, 428)

IPAD_PAGES = [
    ("01-dashboard.png", "NOW", "Know what power costs, right now",
     "The price this hour, and the whole day beside it."),
    ("02-best-hours.png", "BEST HOURS", "The cheapest time to run it",
     "The best window for a washing machine, dishwasher or dryer, and what it saves."),
    ("10-widget.png", "HOME SCREEN", "The price without opening anything",
     "Two sizes and a lock screen one, each showing the shape of the whole day."),
    ("04-day-trend.png", "THE DAY", "Every hour of the day",
     "Each hour with tax and without, coloured by how it compares."),
    ("03-compare.png", "COMPARE", "Tariff against the market",
     "The regulated tariff and the wholesale market, side by side."),
    ("05-history.png", "HISTORY", "How today compares",
     "Past days at a glance, with the month's cheapest and priciest."),
    ("06-settings.png", "SETTINGS", "Everything in reach",
     "Two columns on a tablet, so nothing worth changing is below the fold."),
    ("07-features.png", "ALL OF IT", "Everything it does",
     "No accounts, no sign-up. Seventeen languages, and built to be read by everyone."),
]


# The iPhone Duo unfolded, landscape. App Store Connect takes 2853x2007 for
# it, which is also exactly what the simulator captures, so nothing is resized
# but the device inside the page.
DUO = (2853, 2007)

DUO_PAGES = [
    ("01-dashboard.png", "NOW", "Know what power costs, right now",
     "The price this hour, and the whole day beside it."),
    ("02-best-hours.png", "BEST HOURS", "The cheapest time to run it",
     "The best window for a washing machine, dishwasher or dryer, and what it saves."),
    ("04-day-trend.png", "THE DAY", "Every hour of the day",
     "Each hour with tax and without, coloured by how it compares."),
    ("03-compare.png", "COMPARE", "Tariff against the market",
     "The regulated tariff and the wholesale market, side by side."),
    ("05-history.png", "HISTORY", "How today compares",
     "Past days at a glance, with the month's cheapest and priciest."),
    ("06-settings.png", "SETTINGS", "Everything in reach",
     "Two columns once it is unfolded, so nothing worth changing is below the fold."),
    ("07-features.png", "ALL OF IT", "Everything it does",
     "No accounts, no sign-up. Seventeen languages, and built to be read by everyone."),
]


def main() -> None:
    out_shots = ROOT / "store/appstore"
    out_banners = ROOT / "store/banners"
    out_shots.mkdir(parents=True, exist_ok=True)
    out_banners.mkdir(parents=True, exist_ok=True)

    for size, folder in ((IPHONE, out_shots), (IPHONE_69, ROOT / "store/appstore-69")):
        folder.mkdir(parents=True, exist_ok=True)
        set_canvas(*size)
        print(f"App Store screenshots ({size[0]}x{size[1]})")
        for i, (name, label, head, sub) in enumerate(PAGES, start=1):
            source = SHOTS / name
            if not source.exists():
                print(f"  skipped {name}: not captured")
                continue
            out = folder / f"{i:02d}-{source.stem.split('-', 1)[1]}.png"
            draw_page = widget_page if name == "10-widget.png" else framed
            draw_page(source, head, sub, out, label)

    print(f"iPad screenshots ({IPAD[0]}x{IPAD[1]})")
    set_canvas(*IPAD)
    out_ipad = ROOT / "store/ipad-appstore"
    out_ipad.mkdir(parents=True, exist_ok=True)
    for i, (name, label, head, sub) in enumerate(IPAD_PAGES, start=1):
        source = ROOT / "store/ipad" / name
        if not source.exists():
            print(f"  skipped {name}: not captured")
            continue
        out = out_ipad / f"{i:02d}-{source.stem.split('-', 1)[1]}.png"
        if name == "10-widget.png":
            widget_page(source, head, sub, out, label, crop=IPAD_WIDGET_CROP)
        else:
            framed(source, head, sub, out, label)

    print(f"iPhone Duo screenshots ({DUO[0]}x{DUO[1]})")
    set_canvas(*DUO)
    out_duo = ROOT / "store/duo-appstore"
    out_duo.mkdir(parents=True, exist_ok=True)
    for i, (name, label, head, sub) in enumerate(DUO_PAGES, start=1):
        source = ROOT / "store/duo" / name
        if not source.exists():
            print(f"  skipped {name}: not captured")
            continue
        framed(source, head, sub, out_duo / f"{i:02d}-{source.stem.split('-', 1)[1]}.png", label)
    set_canvas(*IPHONE)

    print("Banners")
    trio = [SHOTS / n for n in ("02-best-hours.png", "01-dashboard.png", "03-compare.png")]
    if all(p.exists() for p in trio):
        banner(trio, out_banners / "powerbill-wide.png")
        banner(trio, out_banners / "powerbill-github.png", size=(1280, 640))


if __name__ == "__main__":
    main()
