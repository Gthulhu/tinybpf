#!/usr/bin/env bash
# Check that every relative Markdown link in the repo resolves to an existing file.
set -euo pipefail

broken=0
while IFS= read -r md; do
  dir=$(dirname "$md")
  while IFS= read -r link; do
    link=$(echo "$link" | sed 's/#.*//')
    if [ -n "$link" ] && [ ! -e "$dir/$link" ]; then
      echo "::error file=$md::broken link: $link"
      broken=1
    fi
  done < <(grep -oE '\]\([^)]+\)' "$md" | sed -E 's/^\]\(//;s/\)$//' | grep -v '^http' | grep -v '^#')
done < <(find . -name '*.md' -not -path './.git/*')
exit $broken
