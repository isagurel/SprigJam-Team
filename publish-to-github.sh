#!/bin/bash
# SprigJam-Team → isagurel GitHub hesabına yükle
set -euo pipefail

REPO_NAME="SprigJam-Team"
GH_BIN="${GH_BIN:-/tmp/gh/gh_2.63.2_macOS_arm64/bin/gh}"
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

cd "$PROJECT_DIR"

if [[ ! -x "$GH_BIN" ]]; then
  echo "gh CLI yok. İndiriliyor..."
  curl -sL "https://github.com/cli/cli/releases/download/v2.63.2/gh_2.63.2_macOS_arm64.zip" -o /tmp/gh.zip
  unzip -qo /tmp/gh.zip -d /tmp/gh
  GH_BIN="/tmp/gh/gh_2.63.2_macOS_arm64/bin/gh"
fi

if ! "$GH_BIN" auth status &>/dev/null; then
  echo "GitHub girişi gerekli — tarayıcı açılacak."
  "$GH_BIN" auth login -h github.com -p ssh -w
fi

if "$GH_BIN" repo view "isagurel/${REPO_NAME}" &>/dev/null; then
  echo "Repo zaten var, push ediliyor..."
  git remote remove origin 2>/dev/null || true
  git remote add origin "git@github.com:isagurel/${REPO_NAME}.git"
  git push -u origin main
else
  echo "Yeni repo oluşturuluyor: isagurel/${REPO_NAME}"
  "$GH_BIN" repo create "${REPO_NAME}" --public --source=. --remote=origin --push \
    --description "SprigJam Unity 2022.3.62f3 — ekip jam projesi"
fi

echo ""
echo "Tamam: https://github.com/isagurel/${REPO_NAME}"
echo "Ekip üyesi ekle: Settings → Collaborators"
