#!/bin/bash
# Run from the unpacked verification folder. Argument 1 is a Mathlib v4.33.1 project.
# Optionally give a local copy of the exact official statement as argument 2.
set -eu
project="$(cd "${1:?Pass a Lean project with built Mathlib v4.33.1}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
cd "$project"
export LEAN_PATH="$scratch:$(lake env printenv LEAN_PATH)"
leanbin="$(lake env which lean)"
"$leanbin" --version
cd "$here"
if [ "$#" -ge 2 ]; then
  cp "$2" "$scratch/original.lean"
else
  curl -fsSL --max-time 60 https://raw.githubusercontent.com/lefttosolve2/open-math-agents/10c2008d250af63944529793866a40a86ad4151f/statements/oeis-a005434.lean -o "$scratch/original.lean"
fi
cd "$scratch"
mkdir OMAStatements
stem=OMAStatements/S_oeis_a005434
# Keep the upstream definitions and drop the unproved theorem entirely.
grep -q '^theorem main :' original.lean
sed '/^theorem main :/,$d' original.lean > "$stem.lean"
echo 'end OMA.S_oeis_a005434' >> "$stem.lean"
"$leanbin" -o "$stem.olean" "$stem.lean"
cp "$here/Compression.lean" Audit.lean
printf '\n#print axioms Rowland.lower_bound\n#print axioms Rowland.sufficient\n' >> Audit.lean
"$leanbin" Audit.lean
"$leanbin" "$here/Weights.lean"
