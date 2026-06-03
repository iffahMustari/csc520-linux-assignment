#!/bin/bash
# file_organizer.sh — Organises files into folders

BASE=~/linux_assignment
mkdir -p "$BASE/Images" "$BASE/Documents" "$BASE/Others"

moved=0
for f in "$BASE/documents"/*; do
  ext="${f##*.}"
  case "$ext" in
    txt|md|pdf)
      mv "$f" "$BASE/Documents/"
      echo "Moved $f -> Documents/"
      ((moved++)) ;;
    csv|conf)
      mv "$f" "$BASE/Others/"
      echo "Moved $f -> Others/"
      ((moved++)) ;;
  esac
done

echo ""
echo "Summary: $moved file(s) moved."
