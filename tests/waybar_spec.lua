local Colors = require("tokyofire.colors")
local Util = require("tokyofire.util")
local Waybar = require("tokyofire.extra.waybar")

describe("Waybar extra", function()
  for _, style in ipairs({ "fire", "whitefire", "hell", "mono", "silver" }) do
    it("generates the " .. style .. " theme without mutating the palette", function()
      local colors = Colors.setup({ style = style })
      local name = ({ whitefire = "White Fire", silver = "Silver Sovereign" })[style] or style:gsub("^%l", string.upper)
      colors._style_name = "Tokyo Fire " .. name
      colors._upstream_url = "https://github.com/mrl00/tokyofire.nvim/raw/main/extras/waybar/tokyofire_"
        .. style
        .. ".css"
      local original = vim.deepcopy(colors)
      local theme = Waybar.generate(colors)
      local accent = style == "hell" and "#2FE2A6" or colors.blue1
      assert.same(original, colors)
      assert.is_nil(theme:find("${", 1, true))
      assert.is_not_nil(theme:find("@define-color accent " .. accent .. ";", 1, true))
      assert.is_not_nil(theme:find("@define-color background " .. colors.bg .. ";", 1, true))
      assert.is_not_nil(theme:find("@define-color foreground " .. colors.fg .. ";", 1, true))
      for i = 0, 15 do
        assert.is_not_nil(theme:find("@define-color color" .. i .. " ", 1, true))
      end
      assert.same(Util.read("extras/waybar/tokyofire_" .. style .. ".css"), theme)
    end)
  end
end)
