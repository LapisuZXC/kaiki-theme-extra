-- KaikiDE Japanese pack (kaiki-jp): fcitx5 input method and screen OCR.
-- Loaded by the default hyprland.lua from ~/.config/hypr/user.d/ after user.lua.

-- XWayland and Qt apps find fcitx5 through these. GTK_IM_MODULE stays unset on
-- purpose: GTK 3/4 use the Wayland text-input protocol, as fcitx5 recommends.
hl.env("XMODIFIERS", "@im=fcitx")
hl.env("QT_IM_MODULE", "fcitx")

-- The pack only lists its packages; until they are installed nothing here may
-- break the session, so a missing program is reported and nothing else happens.
local function missing(program)
	return [[notify-send -a kaiki "Japanese pack" "]]
		.. program
		.. [[ is not installed, see the kaiki pack apply output"]]
end

hl.on("hyprland.start", function()
	hl.exec_cmd("if command -v fcitx5 >/dev/null 2>&1; then fcitx5 -d; else " .. missing("fcitx5") .. "; fi")
end)

-- One shell line per mode, as keybinds/screenshots.lua does it. A cancelled
-- selection or an empty result leaves the clipboard alone and says so.
-- Japanese has no spaces between words, so the spaces and line breaks that
-- tesseract puts between glyphs and lines are dropped.
-- The clipboard gets the text as recognized. The notification gets it with
-- & < > escaped: a notification body is markup, and text read off the screen
-- (a web page, a chat) must not become links or images in the notification.
local function ocr(lang, psm)
	return "tesseract --list-langs 2>/dev/null | grep -qx " .. lang .. " || { "
		.. missing("tesseract with tesseract-data-" .. lang) .. "; exit 0; }; "
		.. [[g="$(slurp)" || { notify-send -a kaiki "OCR" "Cancelled, clipboard unchanged"; exit 0; }; ]]
		.. [[t="$(grim -g "$g" - | tesseract - - -l ]] .. lang .. " --psm " .. psm .. [[ 2>/dev/null | tr -d ' \t\r\n\f')"; ]]
		.. [[if [ -n "$t" ]; then printf %s "$t" | wl-copy --type text/plain; ]]
		.. [[notify-send -a kaiki -- "OCR" "$(printf %s "$t" | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g')"; ]]
		.. [[else notify-send -a kaiki "OCR" "No text recognized, clipboard unchanged"; fi]]
end

hl.bind("SUPER + J", hl.dsp.exec_cmd(ocr("jpn", 6)), { description = "[Japanese:日本] OCR area (horizontal text)" })
hl.bind("SUPER + SHIFT + J", hl.dsp.exec_cmd(ocr("jpn_vert", 5)), { description = "[Japanese:日本] OCR area (vertical text)" })
