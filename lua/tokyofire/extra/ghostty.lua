local util = require("tokyofire.util")

local M = {}

--- @param colors ColorScheme
function M.generate(colors)
  colors = vim.deepcopy(colors)
  colors.cursor_color = colors.teal_accent or colors.fg
  local theme = util.template(
    [[
palette = 0=${terminal.black}
palette = 1=${terminal.red}
palette = 2=${terminal.green}
palette = 3=${terminal.yellow}
palette = 4=${terminal.blue}
palette = 5=${terminal.magenta}
palette = 6=${terminal.cyan}
palette = 7=${terminal.white}
palette = 8=${terminal.black_bright}
palette = 9=${terminal.red_bright}
palette = 10=${terminal.green_bright}
palette = 11=${terminal.yellow_bright}
palette = 12=${terminal.blue_bright}
palette = 13=${terminal.magenta_bright}
palette = 14=${terminal.cyan_bright}
palette = 15=${terminal.white_bright}

background = ${bg}
foreground = ${fg}
cursor-color = ${cursor_color}
selection-background = ${bg_visual}
selection-foreground = ${fg}
]],
    colors
  )
  return theme
end

return M
