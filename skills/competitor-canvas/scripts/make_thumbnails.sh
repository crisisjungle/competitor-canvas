#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 || $# -gt 5 ]]; then
  echo "Usage: $0 SOURCE_DIR OUTPUT_DIR [MAX_WIDTH=720] [JPEG_QUALITY=82] [--overwrite]" >&2
  exit 2
fi

task_source_input=$1
task_output_input=$2
task_max_width=${3:-720}
task_jpeg_quality=${4:-82}
task_overwrite=${5:-}

if [[ -n "$task_overwrite" && "$task_overwrite" != "--overwrite" ]]; then
  echo "The fifth argument must be --overwrite when provided" >&2
  exit 2
fi

if [[ ! -d "$task_source_input" ]]; then
  echo "Source directory does not exist: $task_source_input" >&2
  exit 2
fi

if [[ ! "$task_max_width" =~ ^[1-9][0-9]*$ ]]; then
  echo "MAX_WIDTH must be a positive integer" >&2
  exit 2
fi

if [[ ! "$task_jpeg_quality" =~ ^[1-9][0-9]?$|^100$ ]]; then
  echo "JPEG_QUALITY must be an integer from 1 to 100" >&2
  exit 2
fi

task_source_dir=$(cd "$task_source_input" && pwd -P)
mkdir -p "$task_output_input"
task_output_dir=$(cd "$task_output_input" && pwd -P)

if [[ "$task_source_dir" == "$task_output_dir" ]]; then
  echo "Source and output directories must differ" >&2
  exit 2
fi

if command -v sips >/dev/null 2>&1; then
  task_backend=sips
elif command -v magick >/dev/null 2>&1; then
  task_backend=magick
else
  echo "Requires macOS sips or ImageMagick magick" >&2
  exit 3
fi

task_count=0
task_skipped=0
task_seen_outputs=()
while IFS= read -r -d '' task_source_file; do
  if [[ "$task_source_file" == "$task_output_dir"/* ]]; then
    continue
  fi

  task_relative=${task_source_file#"$task_source_dir"/}
  task_relative_stem=${task_relative%.*}
  task_output_file="$task_output_dir/$task_relative_stem.jpg"
  mkdir -p "$(dirname "$task_output_file")"

  for task_seen_output in "${task_seen_outputs[@]-}"; do
    if [[ "$task_seen_output" == "$task_output_file" ]]; then
      echo "Refusing ambiguous output: multiple source files map to $task_output_file" >&2
      exit 4
    fi
  done
  task_seen_outputs+=("$task_output_file")

  if [[ -e "$task_output_file" && "$task_overwrite" != "--overwrite" ]]; then
    task_skipped=$((task_skipped + 1))
    continue
  fi

  if [[ "$task_backend" == "sips" ]]; then
    sips -Z "$task_max_width" -s format jpeg -s formatOptions "$task_jpeg_quality" "$task_source_file" --out "$task_output_file" >/dev/null
  else
    magick "$task_source_file" -auto-orient -resize "${task_max_width}x>" -quality "$task_jpeg_quality" "$task_output_file"
  fi
  task_count=$((task_count + 1))
done < <(find "$task_source_dir" -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) -print0)

echo "Created $task_count thumbnails and skipped $task_skipped existing files in $task_output_dir using $task_backend"
