"""On-demand thumbnails for the web UI. Source images remain untouched."""

from functools import lru_cache
from io import BytesIO
from pathlib import Path

from PIL import Image, ImageFilter, ImageOps


@lru_cache(maxsize=256)
def render_display_image(path: str, modified_ns: int) -> bytes:
    """Cache at most 256 PNGs, invalidating when the source changes."""
    with Image.open(Path(path)) as source:
        image = ImageOps.exif_transpose(source).convert("RGB")
        image = ImageOps.contain(image, (240, 320), Image.Resampling.LANCZOS)
        image = image.filter(ImageFilter.UnsharpMask(radius=1, percent=85, threshold=2))
        canvas = Image.new("RGB", (240, 320), "white")
        canvas.paste(image, ((240 - image.width) // 2, (320 - image.height) // 2))
        output = BytesIO()
        canvas.save(output, format="PNG")
        return output.getvalue()
