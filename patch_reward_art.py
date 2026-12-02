"""Replace video glyphs on the four original Unity reward textures."""
import argparse
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont
import UnityPy
from UnityPy.export.Texture2DConverter import get_image_from_texture2d, image_to_texture2d
from UnityPy.streams.EndianBinaryReader import EndianBinaryReader


BUTTON_ICONS = {
    87: (31, 29, 75, 72), 105: (59, 29, 106, 72), 135: (60, 28, 120, 74),
    140: (60, 28, 120, 74), 162: (81, 28, 125, 72), 168: (101, 28, 145, 72),
    191: (88, 28, 134, 72), 198: (69, 28, 126, 72), 264: (28, 28, 88, 74),
}
TEXT = {
    102: ("Clear the main levels\nor tap Unlock", "white"),
    125: ("Tap Claim 3 times for 24 hours\nof unlimited energy", "#79410c"),
    205: ("通关主线后自动解锁\n也可点击提前解锁", "white"),
    256: ("点击领取三次可获\n24小时无限体力", "#79410c"),
}


def label(image, text, color, maximum):
    draw = ImageDraw.Draw(image)
    font_path = Path("C:/Windows/Fonts/msyhbd.ttc")
    for size in range(maximum, 10, -1):
        font = ImageFont.truetype(str(font_path), size)
        bounds = draw.multiline_textbbox((0, 0), text, font=font, spacing=0)
        width, height = bounds[2] - bounds[0], bounds[3] - bounds[1]
        if width <= image.width - 4 and height <= image.height - 2:
            break
    draw.multiline_text(((image.width - width) // 2 - bounds[0],
                         (image.height - height) // 2 - bounds[1]),
                        text, fill=color, font=font, align="center", spacing=0)


def button_background(image, box):
    x0, y0, x1, y1 = box
    for y in range(y0, y1):
        for x in range(x0, x1):
            # The original stripe spacing is roughly 36 px. Sample a clear
            # stripe to the left or right while keeping the row's gradient.
            source_x = 38 + (x - 38) % 36
            if x0 < 75:
                source_x = 303 + (x - 303) % 32
            image.putpixel((x, y), image.getpixel((source_x, y)))


def redraw(path_id, name, image, blank_button):
    draw = ImageDraw.Draw(image)
    if path_id in BUTTON_ICONS:
        box = BUTTON_ICONS[path_id]
        image.paste(blank_button.crop(box), box[:2])
        x, y = box[0] + 8, box[1] + 12
        draw.line([(x, y + 7), (x + 10, y + 17), (x + 24, y - 3)],
                  fill="#562b13", width=7, joint="curve")
    elif path_id == 165:
        image.paste(blank_button)
        label(image, "领取奖励", "#572403", 43)
    elif path_id in TEXT:
        text, color = TEXT[path_id]
        image.paste((0, 0, 0, 0), (0, 0, *image.size))
        label(image, text, color, image.height // 2)
    elif name == "coinVideo":
        for y in range(52, 81):
            for x in range(159, 191):
                image.putpixel((x, y), image.getpixel((x - 35, y)))
        draw.line([(169, 66), (176, 72), (187, 59)], fill="#5b2a03", width=5, joint="curve")
    elif name == "video3":
        draw.rectangle((11, 11, 46, 43), fill="#927020")
        draw.line([(15, 28), (25, 39), (43, 19)], fill="#ffe885", width=7, joint="curve")
    else:
        draw.rounded_rectangle((0, 0, 29, 29), radius=5, fill="#fff5cd", outline="#71511c", width=2)
        draw.line([(6, 15), (12, 21), (24, 8)], fill="#77511f", width=4, joint="curve")


def patch(project):
    path = project / "assets/bin/Data/data.unity3d"
    environment = UnityPy.load(str(path))
    bundle = next(iter(environment.files.values()))
    resource_name = "sharedassets1.assets.resS"
    resource = bundle.files[resource_name]
    payload = bytearray(resource.bytes)
    expected_icons = {127: "coinVideo", 158: "video3", 191: "video2", 199: "video"}
    target_ids = set(expected_icons) | set(BUTTON_ICONS) | set(TEXT) | {165}
    objects = bundle.files["sharedassets1.assets"].objects
    blank_button = get_image_from_texture2d(objects[56].read(check_read=False)).convert("RGBA")
    button_background(blank_button, (148, 22, 238, 73))
    for path_id in sorted(target_ids):
        texture = objects[path_id].read(check_read=False)
        name = texture.m_Name
        if name != expected_icons.get(path_id, name) or texture.m_StreamData.path != resource_name:
            raise ValueError(f"Unexpected stream for reward texture {path_id}")
        image = get_image_from_texture2d(texture).convert("RGBA")
        redraw(path_id, name, image, blank_button)
        data, texture_format = image_to_texture2d(image, texture.m_TextureFormat)
        offset = texture.m_StreamData.offset
        size = texture.m_StreamData.size
        if len(data) != size or texture_format != texture.m_TextureFormat:
            raise ValueError(f"The layout changed for reward texture {name}")
        payload[offset:offset + size] = data
    updated_reader = EndianBinaryReader(payload, endian=resource.endian)
    updated_reader.flags = resource.flags
    bundle.files[resource_name] = updated_reader
    bundled_data = bundle.save(packer="lz4hc")
    verified_bundle = next(iter(UnityPy.load(bundled_data).files.values()))
    verified_objects = verified_bundle.files["sharedassets1.assets"].objects
    for path_id in target_ids:
        updated = verified_objects[path_id].read(check_read=False)
        offset, size = updated.m_StreamData.offset, updated.m_StreamData.size
        stream = verified_bundle.files[resource_name]
        stream.Position = offset
        if stream.read(size) != payload[offset:offset + size]:
            raise ValueError(f"Reward texture {path_id} is invalid in the rebuilt bundle")
    path.write_bytes(bundled_data)
    print(f"Updated {len(target_ids)} reward textures")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    patch(parser.parse_args().project)
