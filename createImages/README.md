# createImages — Urdaten Plymouth animation pipeline

Generates the animation frames and auxiliary assets for the [Urdaten Plymouth boot splash theme](../).

## Contents

| File | Purpose |
|---|---|
| `images/progress-{0..23}.png` | 24 source animation frames (spinner blades at each position) |
| `urdaten_favicon.png` | Logo composited onto each frame |
| `00-make-urtdante_spinner.sh` | Build script (ImageMagick) |
| `lock.png`, `entry.png` | Source images for lock/entry screens (recolored on build) |
| `theme_urdaten_spinner_images/` | Generated output directory |

## Usage

Requires ImageMagick (`magick` command).

```bash
bash 00-make-urtdante_spinner.sh
```

### What the script does

1. For each of 24 source frames, creates 2 animation frames (48 total) by:
   - Compositing the logo at 50% size centered
   - Converting black pixels to transparent (5% fuzz)
   - Resizing to 100×100
2. Copies each animation frame to a matching throbber frame (`throbber-*`)
3. Recolors `lock.png` and `entry.png`: `#EF8661` → `#0090f2`
4. Generates `bgrt-fallback.png` from the logo at 128×128

Output goes to `theme_urdaten_spinner_images/`. Copy to `../urdaten_spinner/` after generating:

```bash
cp -r theme_urdaten_spinner_images/* ../urdaten_spinner/
```

## Customization

- **Replace logo**: swap `urdaten_favicon.png`
- **Change accent color**: edit `-fill "#0090f2"` and `-opaque "#EF8661"` in the script
- **Different frame size**: change `-resize 100x100`
- **Source frames**: add/replace images in `images/` (must be `progress-{N}.png`)
