local Colors = require("tokyofire.colors")
local Groups = require("tokyofire.groups")
local Util = require("tokyofire.util")

local function assert_gray(value)
  if type(value) == "table" then
    for _, item in pairs(value) do
      assert_gray(item)
    end
  elseif type(value) == "string" then
    for r, g, b in value:gmatch("#(%x%x)(%x%x)(%x%x)") do
      assert.same(r:lower(), g:lower())
      assert.same(g:lower(), b:lower())
    end
  end
end

describe("mono style", function()
  it("has a black background, white foreground and no colored highlights", function()
    local colors, opts = Colors.setup({ style = "mono", cache = false, plugins = { all = true } })
    assert.same("#000000", colors.bg)
    assert.same("#ffffff", colors.fg)
    assert_gray(colors)
    assert_gray(Groups.setup(colors, opts))
    assert_gray(require("lualine.themes.tokyofire-mono"))
  end)

  it("keeps bright ANSI colors achromatic", function()
    for _, color in ipairs({ "#000000", "#606060", "#c8c8c8", "#ffffff" }) do
      assert_gray(Util.brighten(color))
    end
  end)

  it("generates the expected Ghostty theme", function()
    local colors = Colors.setup({ style = "mono" })
    local theme = require("tokyofire.extra.ghostty").generate(colors)
    assert.same(Util.read("extras/ghostty/tokyofire_mono"), theme)
    assert.is_not_nil(theme:find("background = #000000", 1, true))
    assert.is_not_nil(theme:find("foreground = #ffffff", 1, true))
    assert.is_not_nil(theme:find("cursor-color = #ffffff", 1, true))
  end)

  for name in vim.fs.dir("lua/tokyofire/extra") do
    local extra = name:match("(.+)%.lua$")
    if extra and extra ~= "init" then
      it("generates an achromatic " .. extra .. " extra", function()
        local colors, groups, opts =
          require("tokyofire.theme").setup({ style = "mono", cache = false, plugins = { all = true } })
        colors._style = "mono"
        colors._name = "tokyofire_mono"
        colors._style_name = "Tokyo Fire Mono"
        colors._upstream_url = "https://github.com/mrl00/tokyofire.nvim"
        local theme = require("tokyofire.extra." .. extra).generate(colors, groups, opts)
        assert.same("string", type(theme))
        assert.is_nil(theme:find("${", 1, true))
        assert_gray(theme)
      end)
    end
  end
end)
