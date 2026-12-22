#!/usr/bin/env bash
# Rofi script mode: recent projects tab. Opens the selection in Zed.
# Lists Zed's recent projects (latest first), then VS Code's, without duplicates.
if [ "${ROFI_RETV:-0}" = 0 ]; then
  printf '\0no-custom\x1ftrue\n'
  /usr/bin/python3 - <<'PY'
import json, os, sqlite3
from urllib.parse import unquote

def zed():
    db = os.path.expanduser("~/.local/share/zed/db/0-stable/db.sqlite")
    # Read-only; "immutable" is the fallback for when Zed is closed
    for mode in ("mode=ro", "immutable=1"):
        try:
            con = sqlite3.connect(f"file:{db}?{mode}", uri=True, timeout=1)
            rows = con.execute(
                "SELECT paths FROM workspaces WHERE paths <> '' "
                "AND remote_connection_id IS NULL ORDER BY timestamp DESC").fetchall()
            return [p for (paths,) in rows for p in paths.split("\n")]
        except sqlite3.Error:
            pass
    return []

def vscode():
    try:
        with open(os.path.expanduser("~/.config/Code/User/globalStorage/storage.json")) as f:
            uris = list(json.load(f)["profileAssociations"]["workspaces"])
    except (OSError, ValueError, KeyError):
        return []
    return [unquote(u[7:]) for u in reversed(uris) if u.startswith("file://")]

home = os.path.expanduser("~/")

# dict.fromkeys removes duplicates and keeps the order; deleted folders are hidden
for path in dict.fromkeys(p.rstrip("/") for p in zed() + vscode()):
    if os.path.isdir(path):
        # Show the path without the home folder; the full one goes in ROFI_INFO
        print(f"{path.removeprefix(home)}\0info\x1f{path}")
PY
elif [ "$ROFI_RETV" = 1 ]; then
  setsid -f zeditor "$ROFI_INFO" >/dev/null 2>&1
fi
