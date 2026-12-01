#!/usr/bin/env bash
set -euo pipefail

owner="FredericValette"
repo="architecture-decision-record.github.io"
branch="prototype/mobile-dashboard"

# Repository klonen, falls noch nicht vorhanden
if [[ ! -d "$repo" ]]; then
  git clone "https://github.com/$owner/$repo.git"
fi

cd "$repo"
git switch main
git pull --ff-only origin main
git switch -c "$branch"

mkdir -p src/routes/prototype static

cat > static/prototype-config.json <<'JSON'
{
  "sharePoint": {
    "tenantOverviewUrl": "",
    "documentsUrl": "",
    "contactsUrl": ""
  }
}
JSON

echo "Prototype scaffold created on branch: $branch"
echo "Next: add src/routes/prototype/+page.svelte and your CSS."

git add src/routes/prototype static/prototype-config.json
git diff --cached --stat
git commit -m "Add prototype structure and SharePoint configuration scaffold"
git push -u origin "$branch"
