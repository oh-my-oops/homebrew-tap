#!/usr/bin/env bash
# Move every cask (or the ones named) to the latest GitHub release of its project.
#
#   scripts/bump.sh            # all casks in Casks/
#   scripts/bump.sh velox      # just one
#
# A cask is bumped when its `url` points at github.com/<owner>/<repo>/releases/download/...
# and uses #{version}. The script reads the latest release tag (leading "v" dropped), downloads
# the new file, and rewrites `version` and `sha256`. It changes files only; commit is up to you
# (the scheduled workflow commits and pushes).
set -euo pipefail

cd "$(dirname "$0")/.."
api() { curl -fsSL ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} "https://api.github.com/$1"; }

casks=("$@")
if ((${#casks[@]} == 0)); then
  for f in Casks/*.rb; do casks+=("$(basename "$f" .rb)"); done
fi

changed=0
for c in "${casks[@]}"; do
  f=Casks/$c.rb
  url_tpl=$(sed -n 's/^ *url "\(.*\)"$/\1/p' "$f" | head -1)
  repo=$(sed -n 's|^https://github.com/\([^/]*/[^/]*\)/releases/download/.*|\1|p' <<<"$url_tpl")
  if [[ -z $repo ]]; then echo "skip $c: url is not a GitHub release"; continue; fi

  tag=$(api "repos/$repo/releases/latest" | sed -n 's/^ *"tag_name": *"\(.*\)",$/\1/p' | head -1)
  new=${tag#v}
  old=$(sed -n 's/^ *version "\(.*\)"$/\1/p' "$f" | head -1)
  if [[ -z $new ]]; then echo "skip $c: no release found for $repo"; continue; fi
  if [[ $new == "$old" ]]; then echo "ok   $c $old"; continue; fi

  url=${url_tpl//'#{version}'/$new}
  sha=$(curl -fsSL "$url" | sha256sum | cut -d' ' -f1)
  sed -i -e "s/^\( *version \)\".*\"$/\1\"$new\"/" -e "s/^\( *sha256 \)\".*\"$/\1\"$sha\"/" "$f"
  echo "bump $c $old -> $new"
  changed=1
done

if [[ -n ${GITHUB_OUTPUT:-} ]]; then echo "changed=$changed" >>"$GITHUB_OUTPUT"; fi
