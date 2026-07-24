-------------------
---- PROGRAMS -----
-------------------
local programs = {}

programs.terminal = "kitty"
programs.fileManager = "dolphin"
programs.menu = "wofi --show drun ~/.config/wofi/config --style ~/.config/wofi/mocha.css"
programs.browser = "flatpak run app.zen_browser.zen"
programs.lock = "swaylock"
programs.bar = "wayle panel start"

return programs
