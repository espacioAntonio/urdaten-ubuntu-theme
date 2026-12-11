#!/bin/bash

LOGO="urdaten_favicon.png"
SOURCE_DIR="images"
OUTPUT_DIR="theme_urdaten_spinner_images"

# 1. Creamos la carpeta de salida
mkdir -p $OUTPUT_DIR

# 2. Iniciamos el bucle del 0 al 23
for i in {0..47}; do
    # Calculamos el nuevo número para que empiece en 1 en lugar de 0
    # (Opcional, pero recomendado para el motor de Ubuntu)
    img_index=$((i % 24))
    nuevo_numero=$((i + 1))
    
    # Formateamos el número para que tenga 4 dígitos (ej: 1 -> 0001)
    image_file="$SOURCE_DIR/progress-$img_index.png"
    padd=$(printf "%04d" $nuevo_numero)
    

    output_image_file="$OUTPUT_DIR/animation-$padd.png"
    magick "$image_file" \( "$LOGO" -resize 50% \) -gravity center -composite -fuzz 5% -transparent black -resize 100x100 "$output_image_file"
    cp "$output_image_file" "${output_image_file/animation/throbber}"
    
    echo "Procesado: $image_file -> $output_image_file"

done

for frame in "lock.png" "entry.png"; do
    magick $frame -fuzz 10% -fill "#0090f2" -opaque "#EF8661" $OUTPUT_DIR/$frame
    echo "Procesado: $frame -> $OUTPUT_DIR/$frame"
done

magick $LOGO -resize 128x128 $OUTPUT_DIR/bgrt-fallback.png
echo "Procesado: $LOGO -> $OUTPUT_DIR/bgrt-fallback.png"

magick logo_Urdaten-blanco-azul.png -resize 187x72 $OUTPUT_DIR/watermark.png
echo "Procesado: logo_Urdaten-blanco-azul.png -> $OUTPUT_DIR/watermark.png"
