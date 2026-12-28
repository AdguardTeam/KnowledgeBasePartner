#!/usr/bin/env bash
# Local counterpart of the tr:pull / tr:push console commands used in other
# AdGuard projects. Weblate components of this repo are bound to git, so
# "push" regenerates English strings for git and "pull" merges translations
# from the Weblate git exports.
set -euo pipefail

COMPONENTS="code navbar footer docs-categories docs-intro docs-update-kb"
EXPORT_BASE="https://weblate.service.agrd.dev/git/partner-kb"
WEBLATE_API="https://weblate.service.agrd.dev/api"

cmd="${1:-help}"
shift || true

case "$cmd" in
  pull)
    slug_filter="${1:-}"
    for slug in $COMPONENTS; do
      if [ -n "$slug_filter" ] && [ "$slug" != "$slug_filter" ]; then
        continue
      fi
      remote="weblate-$slug"
      if git remote get-url "$remote" >/dev/null 2>&1; then
        git remote set-url "$remote" "$EXPORT_BASE/$slug/"
      else
        git remote add "$remote" "$EXPORT_BASE/$slug/"
      fi
      git fetch --no-tags -q "$remote" master
      if [ -n "$(git rev-list HEAD..FETCH_HEAD)" ]; then
        git merge --no-edit -m "Merge translations from Weblate ($slug)" FETCH_HEAD
        echo "merged: $slug"
      else
        echo "up to date: $slug"
      fi
    done
    ;;
  push)
    pnpm exec docusaurus write-translations
    echo "English strings updated. Commit and push them to 'master' — Weblate pulls them automatically."
    if [ -n "${WEBLATE_TOKEN:-}" ]; then
      curl -sS -f -X POST \
        -H "Authorization: Token $WEBLATE_TOKEN" \
        -H "Content-Type: application/json" \
        -d '{"operation": "pull"}' \
        "$WEBLATE_API/projects/partner-kb/repository/" >/dev/null
      echo "Weblate pull triggered."
    fi
    ;;
  *)
    echo "Usage: pnpm tr:pull [component] | pnpm tr:push"
    echo "Components: $COMPONENTS"
    echo "Set WEBLATE_TOKEN to trigger the Weblate pull right after 'push'."
    ;;
esac
