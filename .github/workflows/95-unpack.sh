#!/bin/bash
set -e
cd "$(git rev-parse --show-toplevel)"
shopt -s nullglob
ZS=(*.zip)
if [ ${#ZS[@]} -gt 0 ]; then
  for z in "${ZS[@]}"; do unzip -o "$z" -d .; rm -f "$z"; done
fi
find . -path './.git' -prune -o -path './.github' -prune -o -type f -name '[0-9]*-*' -print | while read f; do
  d=$(dirname "$f"); b=$(basename "$f" | sed 's/^[0-9]*-//')
  mv "$f" "$d/$b"
done
rm -f 1-index.html
git config user.email "actions@github.com"
git config user.name "github-actions"
git add -A
git commit -m "Deploy site files" || echo "nothing to commit"
git push
