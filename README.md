# Urdaten Ubuntu Theme — Plymouth Boot Splash

[**Español — README.es.md**](README.es.md)



Custom Plymouth boot splash theme for Ubuntu featuring the Urdaten spinner animation.

Tested on **Ubuntu 26.04 LTS**.

## Requirements

- Plymouth (default on Ubuntu)
- ImageMagick (`magick` command) — only needed to regenerate animation frames

## Installation

```bash
sudo ./install.sh
```

This copies the theme to `/usr/share/plymouth/themes/`, registers it via `update-alternatives`, **prompts you to select it as default** (interactive), and rebuilds the initramfs.

### Uninstall

```bash
sudo rm -rf /usr/share/plymouth/themes/urdaten_spinner
sudo update-alternatives --config default.plymouth  # pick a different theme
sudo update-initramfs -u
```

If the system fails to boot after installing, hold Shift during startup to reach the GRUB menu, select recovery mode, drop to a root shell, and run the uninstall steps above.

## Customization

### Regenerate animation frames

The spinner is built from 24 source frames (`createImages/images/progress-{0..23}.png`) with the Urdaten logo overlaid at 50% size.

```bash
cd createImages
bash 00-make-urtdante_spinner.sh
```

Output lands in `createImages/theme_urdaten_spinner_images/`. Copy the result to `urdaten_spinner/`:

```bash
cp -r createImages/theme_urdaten_spinner_images/* urdaten_spinner/
```

### Recoloring

`lock.png` and `entry.png` have their accent color mapped: `#EF8661` → `#0090f2`. Edit the `-fill "#0090f2"` and `-opaque "#EF8661"` arguments in `00-make-urtdante_spinner.sh` to change.

## How it works

| Directory | Purpose |
|---|---|
| `createImages/` | Build pipeline — source frames, logo, generation script |
| `urdaten_spinner/` | Installed theme — contains the Plymouth descriptor and all assets |

- Uses the Plymouth `two-step` module
- 24 source frames are cycled twice to produce 48 animation frames (smooth 2-loop sequence)
- Throbber frames are identical copies of animation frames (Plymouth requirement)
- Frames are composited, made transparent (fuzz 5% black → transparent), and resized to 100×100
