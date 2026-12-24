# kaiki-jp: Japanese input, fonts, screen OCR and readers

An add-on pack for [KaikiDE](https://github.com/LapisuZXC/KaikiDE) 0.3 or newer
(pack format version 2).

```sh
kaiki pack apply --pack=jp https://github.com/LapisuZXC/kaiki-theme-extra
```

`kaiki` shows the plan and asks before it writes anything. Add `--dry-run` to
only see the plan.

## What it brings

| Part | File | Result |
|---|---|---|
| Hyprland | `wm/hypr/user.d/jp.lua` → `~/.config/hypr/user.d/jp.lua` | `XMODIFIERS=@im=fcitx`, `QT_IM_MODULE=fcitx`; `fcitx5 -d` at session start; two OCR binds |
| fcitx5 starter | `config/fcitx5/{profile,config}` → `~/.config/fcitx5/` | one group with `keyboard-us` and `mozc`; `Ctrl + Space` switches between them |
| Packages | `packages/pkg_user.lst`, `packages/pkg_aur.lst` | listed with the command to install them; KaikiDE never installs packages itself |

`GTK_IM_MODULE` stays unset on purpose: GTK 3/4 apps use the Wayland text-input
protocol, as fcitx5 recommends.

### Packages

| From | Packages | For |
|---|---|---|
| `extra` (`packages/pkg_user.lst`) | `fcitx5-im` (a group: `fcitx5`, `fcitx5-configtool`, `fcitx5-gtk`, `fcitx5-qt`), `fcitx5-mozc` | input |
| `extra` (`packages/pkg_user.lst`) | `noto-fonts-cjk` | fonts |
| `extra` (`packages/pkg_user.lst`) | `tesseract`, `tesseract-data-jpn`, `tesseract-data-jpn_vert` | screen OCR |
| `extra` (`packages/pkg_user.lst`) | `foliate` | e-books |
| AUR (`packages/pkg_aur.lst`) | `mcomix` | manga and comics |
| KaikiDE's base, already installed | `grim`, `slurp`, `wl-clipboard`, `libnotify` (`notify-send`) | used by the OCR binds |

The readers get no config from this pack.

To install them:

- `kaiki pack apply` adds the pack's lists to `~/.config/kaiki/pkg_user.lst`
  and prints one `pacman` line and one AUR line to run yourself.
- With KaikiDE ≥ the next release, running KaikiDE's `scripts/install.sh` again
  installs everything in `~/.config/kaiki/pkg_user.lst`.

Until the packages are installed the session is not broken: the binds and the
fcitx5 autostart raise a notification that names the missing program.

### Keys

| Keys | Action |
|---|---|
| `SUPER + J` | OCR a screen area, horizontal text (`tesseract -l jpn --psm 6`) |
| `SUPER + SHIFT + J` | OCR a screen area, vertical text (`tesseract -l jpn_vert --psm 5`) |

Select the area; the recognized text goes to the clipboard and into a
notification, with spaces and line breaks removed. A cancelled selection or an
empty result leaves the clipboard as it was. Both binds show in the keybind
reference (`SUPER + /`) under "Japanese", with the mark 日本 in the Kaiki style
(needs a KaikiDE newer than 0.4.0; an older one shows the heading as "Japanese:日本").

KaikiDE's default keybinds put "toggle split" on `SUPER + J`; this is being
changed in the KaikiDE core. Until then, or if you have your own `SUPER + J`
bind, both actions run on one key press: remove one of the two binds.

## Good to know

- **Apply before the first fcitx5 start, or with fcitx5 stopped.** fcitx5
  rewrites `profile` when it exits, so a running fcitx5 would overwrite the
  starter file.
- **An existing `~/.config/fcitx5` is left alone.** If it holds files of your
  own, the plan says `Would skip config/fcitx5` and the rest of the pack still
  applies. `--replace-config=fcitx5` replaces them and keeps each as
  `<file>.kaiki-backup`.
- **Your own `hyprland.lua`** does not load `user.d/*.lua`; the plan says so and
  the KaikiDE docs ("A Hyprland file per pack") show the loader to add.
- **Language menu.** Once fcitx5 runs, `kaiki lang` and the bar's language
  button list Mozc next to your keyboard layouts. Other layouts stay in
  Hyprland's `kb_layout`; the pack does not set it.
- **Chromium and Electron apps** running natively on Wayland take input
  from fcitx5 only with `--enable-wayland-ime` (see
  [Using Fcitx 5 on Wayland](https://fcitx-im.org/wiki/Using_Fcitx_5_on_Wayland));
  the pack does not change their flags.
- **Log out and in** after applying: the environment variables and the fcitx5
  autostart take effect at session start.
- The fcitx5 candidate window is not themed yet.

## Removing it

`kaiki deploy rollback` right after the apply removes everything it wrote.
Later, delete `~/.config/hypr/user.d/jp.lua` and, if you want, `~/.config/fcitx5`
and the packages.

## Sources and licenses

Everything in this pack was written for it; nothing is bundled from elsewhere.
`config/fcitx5/profile` and `config/fcitx5/config` follow the file format fcitx5
itself writes ([fcitx5 configuration](https://fcitx-im.org/wiki/Configtool_(Fcitx_5))).
The packages are installed from the Arch repositories and the AUR under their
own licenses and are not redistributed here.
