# Finder & GUI file management

Yazi ([docs/yazi.md](yazi.md)) is the daily driver. For GUI-only work (Lightroom imports/exports, Photos, browser downloads, drag-and-drop), Finder is tamed by `macos.sh`, and a FOSS dual-pane manager covers bulk operations.

## What `macos.sh` changes

| Setting | Effect |
|---|---|
| Hidden files + all extensions | Nothing hidden (toggle hidden files with `⌘⇧.`) |
| Path bar + status bar | Breadcrumbs at the bottom, item count / free space |
| POSIX path in title | Full path in the window title |
| Folders first | In windows and on the desktop |
| List view default | No more icon grid |
| Search scope = current folder | `⌘F` searches where you are, not all of "This Mac" |
| No extension-change warning, no empty-trash prompt | Fewer dialogs |
| New windows open at `~` | Instead of Recents |
| No `.DS_Store` on network/USB volumes | Keeps NAS shares and camera cards clean |
| Expanded Save dialogs | Full browser in every save sheet (Lightroom export, downloads) |
| `~/Library` visible | — |

Some settings only apply to Finder windows opened after the change. If an existing folder still shows an old view, open View Options (`⌘J`) and click **Use as Defaults**.

## Finder shortcuts that make it bearable

| Key | Action |
|---|---|
| `⌘⇧G` | Go to folder: type/paste a path (tab-completes). Works in Open/Save dialogs too |
| `⌥⌘C` | Copy the selected item's full path |
| `⌘⇧.` | Toggle hidden files |
| `⌘↑` / `⌘↓` | Parent folder / open |
| `⌘⌥V` | **Move** the copied item here (Finder's "cut/paste") |
| `Space` | Quick Look |
| `⌘⇧D` / `⌘⌥L` / `⌘⇧H` | Desktop / Downloads / Home |
| `⌘1`–`⌘4` | Icon / list / column / gallery view |
| `⌘⌥P` / `⌘/` | Toggle path bar / status bar |
| Drag a file onto an Open/Save dialog | Jumps the dialog to that file's folder |

From the terminal: `open .` opens the current directory in Finder, and `open -R file` reveals a file (`F` in Yazi).

## FOSS dual-pane GUI managers

### muCommander (in Brewfile)

Norton Commander-style: two panes, F-key operations, tabs, and built-in SFTP/SMB/S3/FTP. Written in Java, and it looks dated.

### Double Commander (manual install)

A Total Commander clone with a native Cocoa build: two panes, tabs, multi-rename, folder compare/sync, and archives you browse like folders. It's the more capable of the two.

Its Homebrew cask was disabled on 2026-09-01 because the app isn't notarized, so install it by hand:

1. Download `doublecmd-<version>.cocoa.<aarch64|x86_64>.dmg` from https://github.com/doublecmd/doublecmd/releases
2. Drag it to /Applications and launch it. macOS will block it.
3. Go to System Settings → Privacy & Security, click **Open Anyway** next to Double Commander, and confirm.

This is a deliberate one-time approval. Nothing in this repo strips quarantine attributes automatically.
