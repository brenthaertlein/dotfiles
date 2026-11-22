# Yazi

[Yazi](https://github.com/sxyazi/yazi) is a fast terminal file manager (Rust, async I/O) with image/PDF/video previews rendered inline in iTerm2. Catppuccin Mocha flavor.

## Usage

```bash
y            # open yazi; on quit, your shell cd's to wherever you ended up
y ~/Pictures # open at a path
yazi         # plain launch, no cd-on-exit
```

The `y` wrapper lives in `yazi/.zshrc.d/yazi.zsh`.

## Keys worth knowing

| Key | Action |
|---|---|
| `h` `j` `k` `l` | Parent / down / up / enter (arrows work too) |
| `Space` | Select (multi-select), `v` visual mode, `Ctrl+A` select all |
| `y` / `x` / `p` | Copy / cut / paste |
| `d` / `D` | Trash / permanently delete |
| `a` / `r` | Create (end with `/` for a folder) / rename |
| `r` on a selection | Bulk rename in `$EDITOR` |
| `o` / `O` | Open / "open with" picker |
| `.` | Toggle hidden files |
| `f` / `/` / `s` / `S` | Filter / find / search names (fd) / search contents (rg) |
| `z` / `Z` | Jump with fzf / zoxide |
| `t` then `t` | New tab; `1`–`9` switch, `[` `]` cycle |
| `,` then `m`/`s`/`n` | Sort by mtime / size / natural |
| `w` | Task manager (copy progress etc.) |
| `~` or `F1` | Help (searchable list of every binding) |

### Custom bindings (keymap.toml)

| Key | Action |
|---|---|
| `Ctrl+P` | **Quick Look** the selection (renders RAW, HEIC, PSD, video; arrow keys page through) |
| `F` | **Reveal in Finder** (for drag-and-drop into GUI apps) |
| `g` `p` | ~/Pictures |
| `g` `s` | ~/Pictures/Screenshots |
| `g` `D` | ~/Desktop |
| `g` `o` | ~/Documents |
| `g` `a` | /Applications |
| `g` `d` / `g` `h` | ~/Downloads / ~ (built-in) |

For images and video, `O` offers Open (default app), Quick Look, Reveal in Finder and **Show EXIF** (exiftool).

## Config

`yazi/.config/yazi/` → `~/.config/yazi/`

- `yazi.toml` — natural sort, folders first, mtime column, hidden files shown, wider preview pane, Quick Look opener
- `keymap.toml` — the bindings above (prepended, so the defaults remain)
- `theme.toml` — selects the `catppuccin-mocha` flavor

`bootstrap.sh` installs the flavor with `ya pkg add yazi-rs/flavors:catppuccin-mocha`. That writes `~/.config/yazi/package.toml` and `flavors/`, which are local and not part of the repo.

## Preview dependencies

Installed via the Brewfile: `ffmpeg` (video), `poppler` (PDF), `sevenzip` (archives), `resvg` (SVG), `imagemagick` (HEIC/AVIF/JXL), `fd`, `ripgrep`, `fzf`, `zoxide`, `exiftool`.

Camera RAW files won't render in the preview pane with Homebrew's standard `imagemagick` (no libraw). Press `Ctrl+P` to Quick Look them instead, which uses macOS's native RAW decoder.

## References

- Docs: https://yazi-rs.github.io/docs/
- Default keymap: https://github.com/sxyazi/yazi/blob/main/yazi-config/preset/keymap-default.toml
- Plugins & flavors: https://github.com/yazi-rs/plugins, https://github.com/yazi-rs/flavors
