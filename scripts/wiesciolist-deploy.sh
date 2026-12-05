#!/usr/bin/env bash
set -euo pipefail

SITE_DIR="${SITE_DIR:-$HOME/git/wiesciolist.pl}"
REMOTE="${REMOTE:-offlink@ssh.cluster130.hosting.ovh.net:~/wiesciolist.pl}"

# Static site: no build step, just sync the contents of website/.
rsync -rit --delete "$SITE_DIR/website/" "$REMOTE" \
  --exclude=/proposals --exclude=/README.md --exclude=/LICENSE \
  --exclude=.well-known --exclude='*.m4a'
