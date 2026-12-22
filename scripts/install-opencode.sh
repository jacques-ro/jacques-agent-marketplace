#!/usr/bin/env bash
# Link the skills of the chosen plugins into OpenCode's global skills folder.
#   bash scripts/install-opencode.sh documentation frontend
#   bash scripts/install-opencode.sh --all
#   bash scripts/install-opencode.sh --remove documentation
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target="${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills"
remove=0

if [[ "${1:-}" == "--remove" ]]; then remove=1; shift; fi
if [[ "${1:-}" == "--all" ]]; then
  set --
  for dir in "$repo"/plugins/*/; do set -- "$@" "$(basename "$dir")"; done
fi
if [[ $# -eq 0 ]]; then
  echo "usage: $0 [--remove] --all | <plugin>..." >&2
  echo "plugins: $(ls "$repo/plugins" | tr '\n' ' ')" >&2
  exit 2
fi

mkdir -p "$target"
status=0
for plugin in "$@"; do
  if [[ ! -d "$repo/plugins/$plugin/skills" ]]; then
    echo "unknown plugin: $plugin" >&2; status=1; continue
  fi
  for skill in "$repo/plugins/$plugin/skills"/*/; do
    skill="${skill%/}"
    link="$target/$(basename "$skill")"
    if [[ $remove -eq 1 ]]; then
      if [[ -L "$link" && "$(readlink "$link")" == "$skill" ]]; then
        rm "$link"; echo "removed  $link"
      fi
    elif [[ -L "$link" || ! -e "$link" ]]; then
      ln -sfn "$skill" "$link"; echo "linked   $link"
    else
      echo "skipped  $link (a real folder is already there; move it away first)" >&2; status=1
    fi
  done
done
exit $status
