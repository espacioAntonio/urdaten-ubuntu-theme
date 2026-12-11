# Tema Urdaten para Ubuntu — Plymouth Boot Splash

Tema personalizado de pantalla de arranque Plymouth para Ubuntu con la animación del spinner de Urdaten.

Probado en **Ubuntu 26.04 LTS**.

## Requisitos

- Plymouth (incluido por defecto en Ubuntu)
- ImageMagick (comando `magick`) — solo necesario para regenerar los frames de animación

## Instalación

```bash
sudo ./install.sh
```

Esto copia el tema a `/usr/share/plymouth/themes/`, lo registra mediante `update-alternatives`, **te pide seleccionarlo como predeterminado** (interactivo) y reconstruye el initramfs.

### Desinstalación

```bash
sudo rm -rf /usr/share/plymouth/themes/urdaten_spinner
sudo update-alternatives --config default.plymouth  # elige otro tema
sudo update-initramfs -u
```

Si el sistema no arranca después de instalar, mantén presionada Mayús durante el inicio para entrar al menú GRUB, selecciona el modo recovery, abre una shell como root y ejecuta los pasos de desinstalación de arriba.

## Personalización

### Regenerar frames de animación

El spinner se construye a partir de 24 frames fuente (`createImages/images/progress-{0..23}.png`) con el logo de Urdaten superpuesto al 50% de tamaño.

```bash
cd createImages
bash 00-make-urtdante_spinner.sh
```

La salida se genera en `createImages/theme_urdaten_spinner_images/`. Copia el resultado a `urdaten_spinner/`:

```bash
cp -r createImages/theme_urdaten_spinner_images/* urdaten_spinner/
```

### Cambiar colores

`lock.png` y `entry.png` tienen su color de acento mapeado: `#EF8661` → `#0090f2`. Edita los argumentos `-fill "#0090f2"` y `-opaque "#EF8661"` en `00-make-urtdante_spinner.sh` para modificarlos.

## Cómo funciona

| Directorio | Propósito |
|---|---|
| `createImages/` | Pipeline de construcción — frames fuente, logo, script de generación |
| `urdaten_spinner/` | Tema instalado — contiene el descriptor de Plymouth y todos los assets |

- Usa el módulo `two-step` de Plymouth
- 24 frames fuente se ciclan dos veces para producir 48 frames de animación (secuencia suave de 2 vueltas)
- Los frames de throbber son copias idénticas de los frames de animación (requisito de Plymouth)
- Los frames se componen, se vuelven transparentes (fuzz 5% negro → transparente) y se redimensionan a 100×100
