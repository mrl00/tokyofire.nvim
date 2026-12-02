local util = require("tokyofire.util")

local M = {}

---@param colors ColorScheme
function M.generate(colors)
  colors = vim.deepcopy(colors)
  colors.accent = colors.teal_accent or colors.blue1
  return util.template(
    [[
/* ${_style_name} for Waybar
 * ${_upstream_url}
 * Import this file at the top of ~/.config/waybar/style.css.
 */

@define-color background ${bg};
@define-color foreground ${fg};
@define-color surface ${bg_dark};
@define-color selection ${bg_highlight};
@define-color muted ${comment};
@define-color accent ${accent};
@define-color urgent ${error};
@define-color warning ${warning};
@define-color success ${green1};
@define-color on_accent ${black};

@define-color color0 ${terminal.black};
@define-color color1 ${terminal.red};
@define-color color2 ${terminal.green};
@define-color color3 ${terminal.yellow};
@define-color color4 ${terminal.blue};
@define-color color5 ${terminal.magenta};
@define-color color6 ${terminal.cyan};
@define-color color7 ${terminal.white};
@define-color color8 ${terminal.black_bright};
@define-color color9 ${terminal.red_bright};
@define-color color10 ${terminal.green_bright};
@define-color color11 ${terminal.yellow_bright};
@define-color color12 ${terminal.blue_bright};
@define-color color13 ${terminal.magenta_bright};
@define-color color14 ${terminal.cyan_bright};
@define-color color15 ${terminal.white_bright};

window#waybar {
  background-color: @background;
  color: @foreground;
}

tooltip {
  background-color: @surface;
  color: @foreground;
  border: 1px solid @accent;
}

tooltip label {
  color: @foreground;
}

#workspaces button,
#tags button {
  background-color: transparent;
  color: @muted;
  border: none;
  box-shadow: none;
}

#workspaces button:hover,
#tags button:hover {
  background-color: @selection;
  color: @foreground;
}

#workspaces button.focused,
#workspaces button.active,
#tags button.focused {
  background-color: @selection;
  color: @accent;
  box-shadow: inset 0 -2px @accent;
}

#workspaces button.urgent,
#tags button.urgent,
#battery.critical:not(.charging) {
  background-color: @urgent;
  color: @on_accent;
}

#mode,
#submap {
  background-color: @selection;
  color: @accent;
}

#battery.warning:not(.charging) {
  color: @warning;
}

#battery.charging,
#battery.plugged {
  color: @success;
}

#network.disconnected,
#pulseaudio.muted,
#wireplumber.muted,
#idle_inhibitor.deactivated {
  color: @muted;
}
]],
    colors
  )
end

return M
