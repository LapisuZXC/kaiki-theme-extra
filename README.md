# kaiki-theme-extra

Optional fan themes for [KaikiDE](https://github.com/LapisuZXC/KaikiDE). They are
not part of a clean install; import them when you want them:

```sh
kaiki theme import https://github.com/LapisuZXC/kaiki-theme-extra
```

| Theme | id | Cursor |
|---|---|---|
| Hatsune Miku · 01 | `miku` | `miku-cursor-linux` |
| Kasane Teto · 0401 | `kasane-teto` | `kasane-teto-cursor-linux` |
| Red Priest · Iron | `red-priest` | Bibata-Modern-Classic |

Remove one with `kaiki theme delete <id>`; it takes only the files that theme brought.

## Layout

Each top-level directory is one theme bundle: `theme.json` plus `wallpapers/`,
`emblems/` and, when the theme has its own, `cursors/<name>/` and a fastfetch logo in
`logos/`.

## Art

Fan art and character art belong to their authors and rights holders. Nothing
here is offered under a license by this repository, and none of it ships with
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
