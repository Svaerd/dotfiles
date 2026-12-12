import os
from typing import Any

from kitty.boss import Boss
from kitty.window import Window

SESSION_PATH = os.path.expanduser("~/.local/share/kitty/sessions/default.kitty-session")


def _save(boss: Boss) -> None:
    if not boss.os_window_map:
        return
    lines = list(boss.serialize_state_as_session(SESSION_PATH))
    if not lines:
        return
    os.makedirs(os.path.dirname(SESSION_PATH), exist_ok=True)
    tmp_path = SESSION_PATH + ".tmp"
    with open(tmp_path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
    os.replace(tmp_path, SESSION_PATH)


def on_cwd_change(boss: Boss, window: Window, data: dict[str, Any]) -> None:
    _save(boss)


def on_focus_change(boss: Boss, window: Window, data: dict[str, Any]) -> None:
    _save(boss)


def on_cmd_startstop(boss: Boss, window: Window, data: dict[str, Any]) -> None:
    _save(boss)


def on_close(boss: Boss, window: Window, data: dict[str, Any]) -> None:
    if data.get("reason") != "quit":
        _save(boss)
