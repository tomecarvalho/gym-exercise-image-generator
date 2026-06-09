#!/usr/bin/env bash

set -euo pipefail

usage() {
    cat <<'EOF'
Usage: generate-images.sh [OPTIONS]

Generate gym-branded exercise images by compositing logos onto base images.

Options:
  -e, --exercises-dir DIR  Directory containing base exercise images (default: ./exercises/base)
  -g, --gyms-dir DIR       Directory containing gym logo images (default: ./gyms)

  -s, --size SIZE          ImageMagick resize dimensions (default: 120x120)
  -p, --position POSITION  ImageMagick gravity for logo placement (default: southeast)
  -o, --offset OFFSET      ImageMagick geometry offset from the chosen gravity (default: +10+10)
  
  -h, --help               Show this help message and exit
EOF
}

BASE_DIR="./exercises/base"
GYMS_DIR="./gyms"
SIZE="120x120"
POSITION="southeast"
OFFSET="+10+10"

while [[ $# -gt 0 ]]; do
    case "$1" in
        -e|--exercises-dir)
            BASE_DIR="$2"
            shift 2
            ;;
        -g|--gyms-dir)
            GYMS_DIR="$2"
            shift 2
            ;;
        -s|--size)
            SIZE="$2"
            shift 2
            ;;
        -p|--position)
            POSITION="$2"
            shift 2
            ;;
        -o|--offset)
            OFFSET="$2"
            shift 2
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            echo "Unknown option: $1" >&2
            usage >&2
            exit 1
            ;;
    esac
done

find_images() {
    find "$1" -maxdepth 1 -type f \( \
        -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o \
        -iname '*.webp' -o -iname '*.gif' -o -iname '*.bmp' -o \
        -iname '*.tif' -o -iname '*.tiff' \
    \) | sort
}

mapfile -t logos < <(find_images "$GYMS_DIR")
mapfile -t exercises < <(find_images "$BASE_DIR")

if ((${#logos[@]} == 0)); then
    echo "No gym logo images found in $GYMS_DIR" >&2
    exit 1
fi

if ((${#exercises[@]} == 0)); then
    echo "No base exercise images found in $BASE_DIR" >&2
    exit 1
fi

for logo in "${logos[@]}"; do
    gym_name="$(basename "$logo")"
    gym_name="${gym_name%.*}"

    output_dir="./exercises/$gym_name"
    mkdir -p "$output_dir"

    for exercise in "${exercises[@]}"; do
        exercise_name="$(basename "$exercise")"

        magick "$exercise" \
            \( "$logo" -resize "$SIZE" \) \
            -gravity "$POSITION" \
            -geometry "$OFFSET" \
            -composite \
            "$output_dir/$exercise_name"
    done

    echo "Generated exercises for gym: $gym_name"
done

echo "Done."
