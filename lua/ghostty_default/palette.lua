local M = {
  name = "ghostty-default",
  none = "NONE",

  bg = "#292c33",
  bg_dark = "#1d1f21",
  bg_alt = "#363a43",
  fg = "#ffffff",
  fg_dim = "#c5c8c6",
  fg_muted = "#666666",

  black = "#1d1f21",
  red = "#bf6b69",
  green = "#b7bd73",
  yellow = "#e9c880",
  blue = "#88a1bb",
  magenta = "#ad95b8",
  cyan = "#95bdb7",
  white = "#c5c8c6",

  bright_black = "#666666",
  bright_red = "#c55757",
  bright_green = "#bcc95f",
  bright_yellow = "#e1c65e",
  bright_blue = "#83a5d6",
  bright_magenta = "#bc99d4",
  bright_cyan = "#83beb1",
  bright_white = "#eaeaea",

  cursor = "#ffffff",
  cursor_text = "#363a43",
  selection = "#ffffff",
  selected_text = "#292c33",
  link = "#255ab5",
  match = "#ffff00",
  badge = "#ed4124",
  guide = "#bfebfd",
}

M.ansi = {
  M.black,
  M.red,
  M.green,
  M.yellow,
  M.blue,
  M.magenta,
  M.cyan,
  M.white,
  M.bright_black,
  M.bright_red,
  M.bright_green,
  M.bright_yellow,
  M.bright_blue,
  M.bright_magenta,
  M.bright_cyan,
  M.bright_white,
}

return M
