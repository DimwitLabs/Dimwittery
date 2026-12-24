#!/bin/sh
# Copies each skill's files from its own repository into plugin/skills.
set -eu
cd "$(dirname "$0")"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for skill in grug-grug no-comments ai-declare; do
  git clone --quiet --depth 1 "https://github.com/DimwitLabs/$skill.git" "$tmp/$skill"
done

out=plugin/skills
rm -rf "$out"
mkdir -p "$out/grug-grug" "$out/no-comments" "$out/ai-declare"
cp -R "$tmp/grug-grug/SKILL.md" "$tmp/grug-grug/context.md" "$tmp/grug-grug/skills" "$tmp/grug-grug/LICENSE" "$out/grug-grug/"
cp "$tmp/no-comments/SKILL.md" "$tmp/no-comments/LICENSE" "$out/no-comments/"
cp "$tmp/ai-declare/ai-declare/SKILL.md" "$tmp/ai-declare/LICENSE" "$out/ai-declare/"

# ic and lead also get commands of their own, which hand over to the files above
for mode in ic lead; do
  mkdir -p "$out/grug-grug-$mode"
  {
    echo ---
    echo "name: grug-grug-$mode"
    grep -m1 '^description:' "$out/grug-grug/skills/$mode/SKILL.md"
    echo ---
    echo
    echo "Read \`../grug-grug/skills/$mode/SKILL.md\`, next to this folder, and follow it."
  } > "$out/grug-grug-$mode/SKILL.md"
done
