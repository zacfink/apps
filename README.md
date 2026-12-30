# Mac apps

Small apps I made for myself. They're free, and I'd like to know what breaks. **Alpha** works but is rough. **Beta** has most features in and needs people to find the bugs.

| | |
|---|---|
| <img src="docs/set.png" width="400" alt="Set: two song waveforms above a pair of decks and a mixer"> | **Set** (alpha). Mix two songs with your trackpad. Hold a key, and your fingers become the faders.<br><br>**[Download](https://github.com/zacfink/apps/releases/latest/download/Set.zip)** |
| <img src="docs/whiteboard.png" width="400" alt="Whiteboard: a drawing of sound waves with a slider"> | **Whiteboard** (beta). Your AI assistant draws in a window, and you draw back. Works with Claude Code, Codex or anything that can run a command.<br><br>**[Download](https://github.com/zacfink/apps/releases/latest/download/Whiteboard.zip)**, and [Boards](https://github.com/zacfink/apps/releases/latest/download/Boards.zip) if you want to keep every drawing |
| <img src="docs/roundtable.png" width="400" alt="Roundtable: four AI characters around a table, debating how to spend a Saturday"> | **Roundtable** (beta). Ask once, and several AI models answer, then argue. The table starts empty, so you add the models.<br><br>**[Download](https://github.com/zacfink/apps/releases/latest/download/Roundtable.zip)** |
| <img src="docs/claude-status.png" width="400" alt="Claude Status: menu bar badges for running, waiting, done and idle"> | **Claude Status** (beta). See what Claude Code is doing from your menu bar.<br><br>**[Download](https://github.com/zacfink/apps/releases/latest/download/Claude-Status.zip)** |

## The first time you open one

Your Mac will say it can't check the app, because I don't pay for an Apple developer account. To allow it:

1. Drag the app to Applications, open it, and press **Done** on the warning.
2. Go to **System Settings › Privacy & Security**, scroll down, and press **Open Anyway**.

You only do this once per app.

Rather not? Every download has a **Make it yours** folder with all the code. It builds your own copy, with your own name and colour, and your Mac won't warn you about it.

## Good to know

- **Set** reads the trackpad in a way Apple doesn't officially support, so a macOS update could break it.
- **Claude Status** adds a hook to Claude Code's settings when you press Connect. It saves a backup first. To undo it, run `python3 "/Applications/Claude Status.app/Contents/Resources/install.py" --remove`.
- Set, Whiteboard and Roundtable need macOS 13. Boards and Claude Status need macOS 14.

Something broke? [Tell me](https://github.com/zacfink/apps/issues). [MIT licensed](LICENSE).
