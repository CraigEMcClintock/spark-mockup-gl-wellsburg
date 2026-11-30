#!/bin/bash
# Download and process the free-license sample photos used by this mockup.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)/photos"
mkdir -p "$DIR"
UA="SparkMockup/1.0 (sample site photos; Pexels)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -sL -A "$UA" --fail -o "$tmp/hero.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/d/da/2023-04-28_09_50_37_Freshly_mowed_lawn_and_edged_sidewalk_along_Aquetong_Lane_in_the_Mountainview_section_of_Ewing_Township%2C_Mercer_County%2C_New_Jersey.jpg/1920px-2023-04-28_09_50_37_Freshly_mowed_lawn_and_edged_sidewalk_along_Aquetong_Lane_in_the_Mountainview_section_of_Ewing_Township%2C_Mercer_County%2C_New_Jersey.jpg"
curl -sL -A "$UA" --fail -o "$tmp/photo-2.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/4/43/2023-07-21_16_28_53_Front_yard_and_lawn_along_Lochatong_Road_in_the_Mountainview_section_of_Ewing_Township%2C_Mercer_County%2C_New_Jersey.jpg/1920px-2023-07-21_16_28_53_Front_yard_and_lawn_along_Lochatong_Road_in_the_Mountainview_section_of_Ewing_Township%2C_Mercer_County%2C_New_Jersey.jpg"
curl -sL -A "$UA" --fail -o "$tmp/photo-3.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/6/68/Lawn_Mowing_DVIDS119604.jpg/1920px-Lawn_Mowing_DVIDS119604.jpg"
curl -sL -A "$UA" --fail -o "$tmp/photo-4.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c7/OpenSprinkler_-_Front_yard.jpg/1920px-OpenSprinkler_-_Front_yard.jpg"
curl -sL -A "$UA" --fail -o "$tmp/photo-5.jpg" "https://thumb.wikimedia.org/wikipedia/commons/thumb/7/75/2021-04-20_11_22_52_Freshly_mowed_lawn_along_Glendundee_Drive_in_the_Chantilly_Highlands_section_of_Oak_Hill%2C_Fairfax_County%2C_Virginia.jpg/1920px-2021-04-20_11_22_52_Freshly_mowed_lawn_along_Glendundee_Drive_in_the_Chantilly_Highlands_section_of_Oak_Hill%2C_Fairfax_County%2C_Virginia.jpg"
curl -sL -A "$UA" --fail -o "$tmp/photo-6.jpg" "https://images.pexels.com/photos/280222/pexels-photo-280222.jpeg?auto=compress&cs=tinysrgb&w=1600"

python3 - "$tmp" "$DIR" << 'PY'
import sys
from pathlib import Path
from PIL import Image
src, dst = Path(sys.argv[1]), Path(sys.argv[2])

def save(im, path, max_w, quality):
    im = im.convert("RGB")
    w, h = im.size
    if w > max_w:
        im = im.resize((max_w, int(round(h * max_w / w))), Image.Resampling.LANCZOS)
    im.save(path, "JPEG", quality=quality, optimize=True, progressive=True)

save(Image.open(src / "hero.jpg"), dst / "hero.jpg", 1600, 80)
save(Image.open(src / "photo-2.jpg"), dst / "photo-2.jpg", 1400, 78)
save(Image.open(src / "photo-3.jpg"), dst / "photo-3.jpg", 1400, 78)
save(Image.open(src / "photo-4.jpg"), dst / "photo-4.jpg", 1400, 78)
save(Image.open(src / "photo-5.jpg"), dst / "photo-5.jpg", 1400, 78)
save(Image.open(src / "photo-6.jpg"), dst / "photo-6.jpg", 1400, 78)
print("photos ready in", dst)
PY
