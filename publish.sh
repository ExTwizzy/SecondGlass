#!/usr/bin/env bash
# Uzycie: bash publish.sh [nazwa-repo] [tag]
set -euo pipefail
cd "$(dirname "$0")"
REPO="${1:-SecondGlass}"; TAG="${2:-v1.0.0}"
OWNER="$(gh api user -q .login)"

shopt -s nullglob
FILES=(dist/*)
[ ${#FILES[@]} -gt 0 ] || { echo "Brak plikow w dist/ (APK, .exe, paczka Linux)"; exit 1; }

sed -i "s#OWNER/REPO#$OWNER/$REPO#g" README.md READMEPL.md
for p in 'dist/' 'build/' '.gradle/' 'local.properties' '*.jks' '*.keystore' 'keystore.properties' '.env' '__pycache__/' '.venv/'; do
  grep -qxF -- "$p" .gitignore 2>/dev/null || printf '\n%s\n' "$p" >> .gitignore
done

[ -d .git ] || git init -b main
git config user.name  >/dev/null || git config user.name "$OWNER"
git config user.email >/dev/null || git config user.email "$OWNER@users.noreply.github.com"
git add -A
echo "--- Pliki, ktore beda PUBLICZNE:"; git ls-files
echo "--- Pliki w wydaniu:"; printf '%s\n' "${FILES[@]}"
read -rp "Opublikowac jako $OWNER/$REPO? [t/N] " ok
[ "$ok" = "t" ] || exit 0
git diff --cached --quiet || git commit -m "Release $TAG"
gh repo create "$REPO" --public --source=. --push \
  --description "Turn an old Android phone into a second monitor"
gh release create "$TAG" "${FILES[@]}" --title "$REPO $TAG" --generate-notes
echo "Gotowe: https://github.com/$OWNER/$REPO"
