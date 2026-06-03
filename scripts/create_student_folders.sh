#!/bin/bash
# create_student_folders.sh
# Reads student_list.txt and creates Group/Matric folder structure

INPUT=~/linux_assignment/student_list.txt
OUTPUT=~/linux_assignment/student_submissions
LOG=~/linux_assignment/logs/folder_creation.log

# Error handling: check input file exists
if [ ! -f "$INPUT" ]; then
  echo "ERROR: student_list.txt not found at $INPUT"
  exit 1
fi

mkdir -p "$OUTPUT"
echo "[$(date)] Folder creation started" > "$LOG"

total=0
declare -A groups_created

# Read file line by line, skip header
while IFS=$'\t' read -r no matric name class group; do
  # Skip header line and empty/malformed lines
  [[ "$no" == "No" ]] && continue
  [[ -z "$matric" || -z "$group" ]] && continue
  [[ ! "$group" =~ ^[0-9]+$ ]] && continue

  # Replace spaces with underscores in group name
  group_folder="Group_${group}"
  group_path="$OUTPUT/$group_folder"
  matric_path="$group_path/$matric"

  mkdir -p "$matric_path"
  groups_created["$group_folder"]=1

  echo "[$(date)] Created: $group_folder/$matric ($name)" >> "$LOG"
  ((total++))

done < "$INPUT"

# Summary
echo ""
echo "==============================="
echo "SUMMARY"
echo "==============================="
echo "Total students processed: $total"
echo "Number of groups created: ${#groups_created[@]}"
echo "Groups:"
for g in $(echo "${!groups_created[@]}" | tr ' ' '\n' | sort); do
  echo "  - $g"
done

echo "[$(date)] Done. $total students, ${#groups_created[@]} groups." >> "$LOG"
