#!/usr/bin/env bash
# Cuts the raw CLI take down to under 20 seconds and writes site/video/cli.mp4 and its poster.
# Run from the repository root: bash recordings/cli-cut.sh [raw.mp4]
#
# The cut points below belong to one take: the 62-second recording committed in 305eaf0.
# Without an argument the script reads that take from the git history. After a new
# recording (vhs recordings/cli.tape), find the new cut points before reusing this script.
set -euo pipefail

raw="${1:-}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
if [ -z "$raw" ]; then
  raw="$tmp/raw.mp4"
  git show 305eaf0:site/video/cli.mp4 > "$raw"
fi

# Kept stretches, in seconds of the raw take. The waits between them are dropped.
keep=(
  "0.00 2.00"    # type "ersilia fetch", first line of output
  "5.30 7.10"    # image downloaded, set-up starts
  "16.30 17.10"  # model set up, check starts
  "23.30 24.00"  # the model runs
  "30.30 31.30"  # model fetched
  "32.08 41.60"  # serve, example, run starts
  "46.50 51.70"  # output written, predictions shown
)
speed=1.1

filter=""
labels=""
i=0
for span in "${keep[@]}"; do
  read -r from to <<< "$span"
  filter+="[0:v]trim=start=$from:end=$to,setpts=PTS-STARTPTS[v$i];"
  labels+="[v$i]"
  i=$((i + 1))
done
filter+="${labels}concat=n=$i:v=1:a=0,setpts=PTS/$speed,fps=25[out]"

ffmpeg -v error -y -i "$raw" -filter_complex "$filter" -map "[out]" \
  -c:v libx264 -preset veryslow -crf 22 -pix_fmt yuv420p -movflags +faststart -an \
  site/video/cli.mp4

# Poster: the last frame, with the predictions on screen.
ffmpeg -v error -y -sseof -0.1 -i site/video/cli.mp4 -frames:v 1 -q:v 3 site/video/cli.jpg
