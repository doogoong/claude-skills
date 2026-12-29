#!/bin/bash
# Installs the skills in this repo and the reviewed ones listed in sources.txt. One failure never stops the rest.
HERE=$(cd "$(dirname "$0")" && pwd); DEST=${SKILLS_DIR:-$HOME/.claude/skills}; T=$(mktemp -d); mkdir -p "$DEST"
trim() { echo "$1" | xargs -d '\n' | sed 's/^ *//;s/ *$//'; }

again() { # run a download up to 4 times, giving up on a stalled try after 25 seconds
  local n; for n in 1 2 3 4; do rm -f .git/*.lock; timeout 25 "$@" && return 0; sleep "$n"; done; return 1
}

fetch() { # repo commit folder names newname: download only the needed folders of that exact commit
  local d; d=$(mktemp -d -p "$T"); cd "$d" || return 1
  git init -q && git config gc.auto 0 && git remote add origin "https://github.com/$1"
  git config remote.origin.promisor true; git config remote.origin.partialclonefilter blob:none
  again git fetch -q --depth 1 --filter=blob:none origin "$2" || { echo "FAILED  $1"; return 1; }
  local names=$4 n paths=()
  [ "$names" = "*" ] && names=$(git ls-tree --name-only -d "$2:$3" | tr '\n' ' ')
  for n in $names; do if [ "$n" = . ]; then paths+=(.); else paths+=("$3/$n"); fi; done
  again git checkout -q "$2" -- "${paths[@]}" || { echo "FAILED  $1"; return 1; }
  for n in $names; do
    [ -f "$3/$n/SKILL.md" ] || { echo "FAILED  $1 $n has no SKILL.md"; continue; }
    local out="$DEST/${5:-$n}"; rm -rf "$out"; mkdir -p "$out"; tar c --exclude=.git -C "$3/$n" . | tar x -C "$out"
  done
  # nano-coding is written as always on. Here it runs only when asked for by name.
  [ "$5" = nano-coding ] && sed -i '0,/^name: nano-coding$/s//name: nano-coding\ndisable-model-invocation: true/' "$DEST/nano-coding/SKILL.md"
  echo "ok      $1"
}

bob() { # the bob program, checked against the reviewed fingerprint
  curl -fsSL --retry 2 -m 60 -o "$T/bob" https://raw.githubusercontent.com/Bndrwe/bob/7534cf796d80b7f8e25a39d527825c07d521bb35/dist/bob-linux-x86_64 &&
  echo "4dddf1efefe726e28ce609f941261d51837717cc09961dfd063032f098e5d7d0  $T/bob" | sha256sum -c --quiet &&
  install -m755 "$T/bob" /usr/local/bin/bob && echo "ok      bob program" || echo "FAILED  bob program"
}

blender() { # Blender's official Python build, about 1 GB on disk
  python3 -m venv /opt/blender-py && /opt/blender-py/bin/pip install -q --disable-pip-version-check bpy==5.3.1 &&
  install -m755 "$HERE/bin/blender" /usr/local/bin/blender && echo "ok      blender 5.3.1" || echo "FAILED  blender"
}

graphics() { # software graphics, which Blender's fast renderer (EEVEE) needs on a machine with no screen
  export DEBIAN_FRONTEND=noninteractive
  { dpkg --configure -a; apt-get update -qq; } >/dev/null 2>&1
  apt-get install -y -qq --no-install-recommends libegl1 libegl-mesa0 libgl1-mesa-dri mesa-vulkan-drivers >/dev/null 2>&1 &&
  echo "ok      graphics" || echo "FAILED  graphics"
}

while IFS='|' read -r repo sha dir names new; do
  case "$repo" in ''|'#'*) continue;; esac
  fetch "$(trim "$repo")" "$(trim "$sha")" "$(trim "$dir")" "$(trim "$names")" "$(trim "$new")" &
done < "$HERE/sources.txt"
[ -n "$SKIP_PROGRAMS" ] || { bob & blender & graphics & python3 -m pip install -q --break-system-packages --root-user-action=ignore playwright & }
wait
cp -r "$HERE"/skills/. "$DEST"/ && echo "ok      own skills"
rm -rf "$T"; echo "installed: $(ls "$DEST" | wc -l) skills in $DEST"
exit 0
