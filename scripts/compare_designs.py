import os
import sys

from PIL import Image, ImageChops, ImageDraw, ImageFont

WIDTH, HEIGHT = 375, 812
STATUS_BAR, HOME_INDICATOR = 44, 34
DEVICE_SAFE_TOP_PT = 62
THRESHOLD = 32
GAP, HEADER = 16, 64

IGNORED_ROWS = {
    "01_language": [(662, 812)],
    "02_language_selected": [(662, 812)],
    "06_home": [(606, 748)],
    "07_in_progress": [(614, 770)],
    "08_player": [(614, 770)],
    "10_platform_facebook": [(748, 812)],
    "11_generate_tags": [(614, 812)],
    "12_generate_tags_result": [(614, 812)],
}

TITLES = {
    "01_language": "Language",
    "02_language_selected": "Language (selected)",
    "03_onboarding_1": "Onboarding 1",
    "04_onboarding_2": "Onboarding 2",
    "05_onboarding_3": "Onboarding 3",
    "06_home": "Home",
    "07_in_progress": "In Progress",
    "08_player": "Video Player",
    "09_settings": "Settings",
    "10_platform_facebook": "Facebook screen",
    "11_generate_tags": "Generate Tags",
    "12_generate_tags_result": "Generate Tags (result)",
}


def font(size):
    try:
        return ImageFont.load_default(size=size)
    except TypeError:
        return ImageFont.load_default()


def load_design(path):
    image = Image.open(path).convert("RGB")
    image = image.resize((WIDTH, round(image.height * WIDTH / image.width)), Image.LANCZOS)
    canvas = Image.new("RGB", (WIDTH, HEIGHT), "white")
    canvas.paste(image.crop((0, 0, WIDTH, min(HEIGHT, image.height))), (0, 0))
    return canvas


def load_app(path):
    shot = Image.open(path).convert("RGB")
    device_width_pt = shot.width / 3
    scaled = shot.resize((WIDTH, round(shot.height * WIDTH / shot.width)), Image.LANCZOS)
    shift = round(DEVICE_SAFE_TOP_PT * WIDTH / device_width_pt - STATUS_BAR)
    canvas = Image.new("RGB", (WIDTH, HEIGHT), "white")
    canvas.paste(scaled, (0, -shift))
    return canvas


def ignore_mask(name):
    mask = Image.new("L", (WIDTH, HEIGHT), 255)
    draw = ImageDraw.Draw(mask)
    draw.rectangle((0, 0, WIDTH, STATUS_BAR - 1), fill=0)
    draw.rectangle((0, HEIGHT - HOME_INDICATOR, WIDTH, HEIGHT), fill=0)
    for top, bottom in IGNORED_ROWS.get(name, []):
        draw.rectangle((0, top, WIDTH, bottom), fill=0)
    return mask


def compare(name, design, app):
    gray = ImageChops.difference(design, app).convert("L")
    hits = gray.point(lambda value: 255 if value > THRESHOLD else 0)
    keep = ignore_mask(name)
    hits = ImageChops.multiply(hits, keep)

    counted = sum(1 for value in keep.getdata() if value)
    mismatched = sum(1 for value in hits.getdata() if value)
    match = 100 - (100 * mismatched / counted if counted else 0)

    panel = Image.blend(design, Image.new("RGB", design.size, "white"), 0.55)
    shade = Image.new("RGB", design.size, (210, 210, 210))
    panel.paste(shade, mask=ImageChops.invert(keep).point(lambda value: 90 if value else 0))
    panel.paste(Image.new("RGB", design.size, (229, 57, 53)), mask=hits)
    return panel, match


def sheet(name, design, app, diff, match):
    width = WIDTH * 3 + GAP * 4
    canvas = Image.new("RGB", (width, HEIGHT + HEADER + GAP), (36, 36, 42))
    draw = ImageDraw.Draw(canvas)
    draw.text((GAP, 12), f"{TITLES.get(name, name)}  -  match {match:.1f}%", fill="white", font=font(20))
    labels = ["FIGMA DESIGN", "iOS APP  (iPhone 17 Pro Max)", "DIFFERENCE  (red = not matching, grey = ignored)"]
    for index, (label, image) in enumerate(zip(labels, [design, app, diff])):
        x = GAP + index * (WIDTH + GAP)
        draw.text((x, 40), label, fill=(200, 200, 205), font=font(13))
        canvas.paste(image, (x, HEADER))
    return canvas


def main():
    shots_dir, designs_dir, out_dir = sys.argv[1], sys.argv[2], sys.argv[3]
    os.makedirs(out_dir, exist_ok=True)
    rows = []
    for file in sorted(os.listdir(designs_dir)):
        if not file.endswith(".png"):
            continue
        name = file[:-4]
        shot_path = os.path.join(shots_dir, file)
        if not os.path.exists(shot_path):
            rows.append(f"| {TITLES.get(name, name)} | missing screenshot |")
            continue
        design = load_design(os.path.join(designs_dir, file))
        app = load_app(shot_path)
        diff, match = compare(name, design, app)
        sheet(name, design, app, diff, match).save(os.path.join(out_dir, file))
        rows.append(f"| {TITLES.get(name, name)} | {match:.1f}% |")

    with open(os.path.join(out_dir, "summary.md"), "w") as handle:
        handle.write("| Screen | Match |\n|---|---|\n" + "\n".join(rows) + "\n")
    print("\n".join(rows))


if __name__ == "__main__":
    main()
