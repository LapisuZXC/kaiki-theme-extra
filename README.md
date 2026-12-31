# kaiki-theme-extra

Optional fan themes for [KaikiDE](https://github.com/LapisuZXC/KaikiDE).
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

The Japanese and Neovim packs that were here are in
[kaiki-extra](https://github.com/LapisuZXC/kaiki-extra).

## Dependencies

The themes need KaikiDE and nothing from the other repositories. Fonts and
cursors come with the theme, except these, which are part of KaikiDE's base:

| Theme | From KaikiDE's base |
|---|---|
| `miku` | `ttf-jetbrains-mono-nerd`, `noto-fonts-cjk` for icons and Japanese text |
| `kasane-teto` | `ttf-jetbrains-mono-nerd`, `noto-fonts-cjk` |
| `red-priest` | the same fonts, `bibata-cursor-theme` for its cursor |

## Layout

Each top-level directory is one theme bundle: `theme.json` plus
`wallpapers/`, `emblems/` and, when the theme has its own, `cursors/<name>/` and a
fastfetch logo in `logos/`, fonts in `fonts/` and their licenses in `licenses/`.
`reading` in `theme.json` is optional: colours for long texts, used by the reader of
the Japanese pack and ignored without it.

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
