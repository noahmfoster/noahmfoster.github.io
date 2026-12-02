#!/usr/bin/env bash
set -euo pipefail

SITE_DIR="$(cd "$(dirname "$0")" && pwd)"
CV_PRIMARY="/Users/noah/Desktop/Applications/resume2p/resume_noah_foster.pdf"
CV_FALLBACK="/Users/noah/Documents/personal/resume/resume.pdf"

if [[ -f "$CV_PRIMARY" ]]; then
  SRC="$CV_PRIMARY"
elif [[ -f "$CV_FALLBACK" ]]; then
  SRC="$CV_FALLBACK"
else
  echo "sync-resume: no source CV found" >&2
  exit 1
fi

cp -p "$SRC" "$SITE_DIR/static/cv.pdf"
cp -p "$SRC" "$SITE_DIR/static/resume.pdf"
echo "sync-resume: copied $(basename "$SRC") → static/cv.pdf and static/resume.pdf"
