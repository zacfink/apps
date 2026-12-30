#!/bin/zsh
# usage: cold-test.sh App.zip   Opens the app like a new person would, then builds the "make it yours" copy and opens that.
set -e
t=$(mktemp -d); ditto -x -k "$1" $t; d=$(echo $t/*(/)); app=$(echo $d/*.app); name=${${app:t}%.app}
echo "macOS $(sw_vers -productVersion) $(uname -m): $name"
codesign --verify --strict "$app"
check() {  # opens, stays up for 8 seconds, leaves no crash report
  local exe=$(plutil -extract CFBundleExecutable raw "$1/Contents/Info.plist"); open "$1"; sleep 8
  pgrep -f "$1/Contents/MacOS/$exe" >/dev/null || { echo "FAILED: $1 is not running"; ls ~/Library/Logs/DiagnosticReports 2>/dev/null; exit 1; }
  screencapture -x "$2" || true; pkill -f "$1/Contents/MacOS/$exe" || true; sleep 1
  if ls ~/Library/Logs/DiagnosticReports 2>/dev/null | grep -i "^$exe"; then echo "FAILED: $exe crashed"; exit 1; fi
  echo "ok: ${1:t} opened and stayed open"
}
mkdir -p ~/Applications; ditto "$app" ~/Applications/"$name.app"; check ~/Applications/"$name.app" "$PWD/$name.png"
zsh "$d/Make it yours/make.sh" "Test Copy" T "#ff4fb6"; check ~/Applications/"Test Copy.app" "$PWD/$name-copy.png"
if [[ $name == "Claude Status" ]]; then   # connecting must keep settings that are already there, and undo cleanly
  mkdir -p ~/.claude; echo '{"model":"keep-me"}' > ~/.claude/settings.json
  i=~/Applications/"$name.app"/Contents/Resources/install.py
  python3 "$i"; grep -q keep-me ~/.claude/settings.json; grep -q claude-status ~/.claude/settings.json
  python3 "$i" --remove; grep -q keep-me ~/.claude/settings.json; ! grep -q claude-status ~/.claude/settings.json; echo "ok: connect and undo"
fi
if [[ $name == Whiteboard ]]; then
  w=~/Applications/"$name.app"/Contents/MacOS/whiteboard; echo '<h1>Hello</h1>' > $t/a.html
  "$w" show $t/a.html & sleep 5; "$w" list | tee $t/l; [[ -s $t/l ]]; screencapture -x "$PWD/board.png" || true; echo "ok: showed a board"
fi
