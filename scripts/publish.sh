#!/usr/bin/env bash
# Publish the website: build the production site with the pinned Hugo version
# into `public/` and, unless told otherwise, rsync it to the web server.
#
#   scripts/publish.sh --build-only  # build public/ and stop: copy it yourself
#   scripts/publish.sh --dry-run     # build, then show what rsync WOULD change
#   scripts/publish.sh               # build and publish with rsync
#   scripts/publish.sh --force       # skip the branch/clean-tree/up-to-date checks
#
# --build-only needs no settings file.  For rsync, settings come from
# publish.conf in the repository root (copy publish.conf.example; the file is
# git-ignored because it contains the server path).  RSYNC_TARGET may be a
# mounted folder ("/Volumes/web/resonantoptics/") or "user@host:/path/".
# Requires: git, hugo (extended, version in .hugo-version), Node.js (npm);
# for rsync to a remote host also an SSH login that works without a password.
set -euo pipefail
cd "$(dirname "$0")/.."

DRY=""
FORCE=0
BUILD_ONLY=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY="--dry-run" ;;
    --force) FORCE=1 ;;
    --build-only) BUILD_ONLY=1 ;;
    -h|--help) sed -n '2,16p' "$0"; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 2 ;;
  esac
done

CONF="publish.conf"
if [ -f "$CONF" ]; then
  # shellcheck source=publish.conf.example
  source "$CONF"
elif [ "$BUILD_ONLY" -eq 0 ]; then
  echo "Missing $CONF - copy publish.conf.example to publish.conf and fill in RSYNC_TARGET," >&2
  echo "or run with --build-only and copy public/ yourself." >&2
  exit 1
fi
if [ "$BUILD_ONLY" -eq 0 ]; then
  : "${RSYNC_TARGET:?RSYNC_TARGET is not set in $CONF}"
fi
BASE_URL="${BASE_URL:-https://resonantoptics.physics.otago.ac.nz/}"
DELETE_REMOTE="${DELETE_REMOTE:-yes}"

# --- 1. Right Hugo? ---------------------------------------------------------
want="$(tr -d '[:space:]' < .hugo-version)"
have="$(hugo version 2>/dev/null | sed -E 's/^hugo v([0-9]+\.[0-9]+\.[0-9]+).*/\1/')"
if [ "$have" != "$want" ]; then
  echo "Hugo $have is installed but .hugo-version pins $want." >&2
  echo "Install that version (https://github.com/gohugoio/hugo/releases/tag/v$want) or change the pin deliberately." >&2
  exit 1
fi
if ! hugo version | grep -q '+extended'; then
  echo "The 'extended' build of Hugo is required (SCSS)." >&2
  exit 1
fi

# --- 2. Publishing what is on GitHub's main? --------------------------------
if [ "$FORCE" -eq 0 ]; then
  branch="$(git rev-parse --abbrev-ref HEAD)"
  if [ "$branch" != "main" ]; then
    echo "You are on branch '$branch'. Publish from 'main' only (git switch main), or use --force." >&2
    exit 1
  fi
  if [ -n "$(git status --porcelain)" ]; then
    echo "Working tree has uncommitted changes. Commit, stash or discard them first, or use --force." >&2
    git status --short >&2
    exit 1
  fi
  git fetch -q origin main
  if [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]; then
    echo "Local main is not identical to origin/main. 'git pull' (or push) first, or use --force." >&2
    exit 1
  fi
fi

# --- 3. Build ---------------------------------------------------------------
command -v npm >/dev/null || { echo "Node.js/npm is required (Tailwind CSS and the search index): brew install node" >&2; exit 1; }
npm ci --no-audit --no-fund
rm -rf public
HUGO_ENVIRONMENT=production hugo --gc --minify --baseURL "$BASE_URL"
npx pagefind --site public
pages="$(find public -name index.html | wc -l | tr -d ' ')"
echo "Built $pages pages from commit $(git rev-parse --short HEAD)."

if [ "$BUILD_ONLY" -eq 1 ]; then
  # A marker so that it can be checked later which commit is on the server.
  printf 'commit %s\nbuilt  %s\n' "$(git rev-parse HEAD)" "$(date '+%Y-%m-%d %H:%M %Z')" > public/build-info.txt
  echo
  echo "Build only: the site is in $(pwd)/public/ ($(du -sh public | cut -f1))."
  echo "Copy the CONTENTS of that folder into the web server's folder, e.g."
  echo "  rsync -a --delete --itemize-changes public/ /Volumes/<mounted folder>/"
  echo "(--delete removes files on the server that are no longer part of the site;"
  echo " leave it out if the folder holds anything else.) Nothing was copied."
  exit 0
fi
printf 'commit %s\nbuilt  %s\n' "$(git rev-parse HEAD)" "$(date '+%Y-%m-%d %H:%M %Z')" > public/build-info.txt

# --- 4. Sync ----------------------------------------------------------------
opts=(-az --no-times --checksum --itemize-changes)
[ "$DELETE_REMOTE" = "yes" ] && opts+=(--delete)
[ -n "$DRY" ] && opts+=("$DRY")
echo "rsync ${opts[*]} public/ $RSYNC_TARGET"
rsync "${opts[@]}" public/ "$RSYNC_TARGET"

if [ -n "$DRY" ]; then
  echo "Dry run only - nothing was changed on the server."
else
  echo "Published $(git rev-parse --short HEAD) to $RSYNC_TARGET at $(date '+%Y-%m-%d %H:%M %Z')."
fi
