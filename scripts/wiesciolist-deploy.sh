#!/usr/bin/env bash
set -euo pipefail

SITE_DIR="${SITE_DIR:-$HOME/git/wiesciolist.pl}"
REMOTE="${REMOTE:-offlink@ssh.cluster130.hosting.ovh.net:~/wiesciolist.pl}"

# Static site: no build step, just sync the repo contents.
rsync -rit --delete "$SITE_DIR/" "$REMOTE" \
  --exclude=/scripts --exclude=/website --exclude=/.git --exclude=/.gitignore \
  --exclude=/.idea --exclude=/.claude --exclude=/README.md --exclude=/LICENSE \
  --exclude=.well-known --exclude='*.m4a'
