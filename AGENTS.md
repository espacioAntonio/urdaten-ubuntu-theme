# UrdatenUbuntuTheme — Plymouth boot splash

## Repo structure

```
createImages/          # Image build pipeline (source)
  images/               - 24 source frames progress-{0..23}.png
  urdaten_favicon.png   - logo overlaid on each frame
  00-make-urtdante_spinner.sh  - generates animation frames via ImageMagick
urdaten_spinner/       # Installation target (copy of generated output)
  urdaten_spinner.plymouth       - Plymouth theme descriptor
  animation-{0001..0048}.png     - 48 animation frames (24 unique × 2 cycles)
  throbber-{0001..0048}.png      - identical copies for boot progress
  {entry,lock,bgrt-fallback,watermark,bullet,capslock,keyboard,...}.png
```

## Commands

```bash
# Install the theme (requires sudo, rebuilds initramfs)
sudo ./install.sh

# Regenerate animation images (requires ImageMagick)
cd createImages && bash 00-make-urtdante_spinner.sh
# Output goes to createImages/theme_urdaten_spinner_images/ — copy to urdaten_spinner/ after
```

## Key details

- Uses Plymouth `two-step` module
- ImageMagick `magick` command required for `00-make-urtdante_spinner.sh`
- 24 source frames cycled twice → 48 animation frames (throbber = animation copies)
- Lock/entry images recolored: `#EF8661` → `#0090f2`
- Frames composited with logo at 50% size, then fuzz 5% black → transparent, resized to 100×100
- `urdaten_spinner/urdaten_spinner.plymouth:50` has `//` in `ImageDir` path (minor)
