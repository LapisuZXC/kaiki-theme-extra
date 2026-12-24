# kaiki-theme-extra

Optional fan themes and add-on packs for [KaikiDE](https://github.com/LapisuZXC/KaikiDE).
They are not part of a clean install; take what you want.

## Themes

```sh
kaiki theme import https://github.com/LapisuZXC/kaiki-theme-extra
```

| Theme | id | Cursor |
|---|---|---|
| Hatsune Miku · 01 | `miku` | `miku-cursor-linux` |
| Kasane Teto · 0401 | `kasane-teto` | `kasane-teto-cursor-linux` |
| Red Priest · Iron | `red-priest` | Bibata-Modern-Classic |

Remove one with `kaiki theme delete <id>`; it takes only the files that theme brought.

## Packs

Add-on packs bring settings for one purpose: an app's config, a Hyprland file
of the pack's own, and a list of packages. They need KaikiDE 0.3 or newer.

```sh
kaiki pack list https://github.com/LapisuZXC/kaiki-theme-extra
kaiki pack apply --pack=<name> https://github.com/LapisuZXC/kaiki-theme-extra
```

| Pack | `--pack=` | What it brings |
|---|---|---|
| [kaiki-jp](packs/jp/README.md) | `jp` | Japanese input (fcitx5 + Mozc), CJK fonts, screen OCR on `SUPER + J`, readers |
| [kaiki-nvim](packs/nvim/README.md) | `nvim` | LazyVim config that follows the KaikiDE theme |

`kaiki pack apply` prints its plan and asks before writing; `--dry-run` only
prints the plan. It never installs packages: it lists them with the command to
copy. A config directory that already holds your own files is skipped, and
`kaiki deploy rollback` undoes the last apply. Each pack's README records where
its files come from and their licenses.

## Layout

Each top-level directory except `packs/` is one theme bundle: `theme.json` plus
`wallpapers/`, `emblems/` and, when the theme has its own, `cursors/<name>/` and a
fastfetch logo in `logos/`, fonts in `fonts/` and their licenses in `licenses/`. Each `packs/<name>/` is one pack with its own
`pack.json` ([pack format](https://github.com/LapisuZXC/KaikiDE/blob/main/docs/deploy.md#pack-format));
`kaiki theme import` skips `packs/`.

## Fonts

| Files | Source | License |
|---|---|---|
| `miku/fonts/Monocraft*.ttf` | [Monocraft](https://github.com/IdreesInc/Monocraft) 4.2.1 by Idrees Hassan, a monospaced font in the style of Minecraft's, with Cyrillic; unmodified files | [OFL 1.1](miku/licenses/Monocraft-OFL.txt) |

The theme uses it for the interface and the terminal. Icons and Japanese text
come from the fonts KaikiDE uses anyway. To go back to another font:
Settings → Fonts, or `kaiki theme fonts set`.

## Art

Fan art and character art in the theme bundles belong to their authors and rights holders. None
of it is offered under a license by this repository, and none of it ships with
KaikiDE. If you own a piece and want it removed, open an issue and it will be.
Sources are recorded below as they are found; "unknown" means not traced yet.

| Files | Source |
|---|---|
| `miku/wallpapers/*`, `miku/emblems/*` | unknown |
| `miku/cursors/miku-cursor-linux` | unknown |
| `miku/logos/miku.png` | niwako, [pixiv 81983812](https://www.pixiv.net/artworks/81983812); background removed and cropped |
| `kasane-teto/wallpapers/*`, `kasane-teto/emblems/*` | unknown |
| `kasane-teto/cursors/kasane-teto-cursor-linux` | unknown |
| `kasane-teto/logos/kasane-teto.png` | shira_461, [@Shiratama_4617](https://twitter.com/Shiratama_4617/status/1907922174201192699); background removed and cropped |
| `red-priest/wallpapers/*`, `red-priest/emblems/*` | unknown |
| `red-priest/logos/red-priest.png` | cut from `red-priest/emblems/red-priest.png` (the Red Priest pathway symbol): glow and ring removed, kept as a mask tinted to the theme accent |
