local Colors = require("tokyofire.colors")
local Util = require("tokyofire.util")

describe("Silver Sovereign", function()
  it("uses the original Starship palette", function()
    local source = Util.read("extras/starship/startship-silver.toml"):lower()
    local function check(value)
      if type(value) == "table" then
        for _, item in pairs(value) do
          check(item)
        end
      else
        assert.is_not_nil(source:find(value:lower(), 1, true))
      end
    end
    check(require("tokyofire.colors.silver"))
  end)

  it("keeps bright terminal colors softly saturated", function()
    local colors = Colors.setup({ style = "silver" })
    assert.same(Util.brighten(colors.green, nil, 0), colors.terminal.green_bright)
    assert.same("#e32649", colors.error)
    assert.same("#c19a9c", colors.warning)
  end)

  it("supports transparency without changing the palette", function()
    local colors, groups = require("tokyofire.theme").setup({
      style = "silver",
      transparent = true,
      cache = false,
      styles = { floats = "transparent", sidebars = "transparent" },
    })
    assert.same("#101010", colors.bg)
    assert.same("NONE", groups.Normal.bg)
    assert.same("NONE", groups.NormalFloat.bg)
    assert.same("NONE", groups.NormalSB.bg)
  end)

  it("provides a matching Lualine theme", function()
    local theme = require("lualine.themes.tokyofire-silver")
    assert.same("#e7e8e6", theme.normal.a.bg)
    assert.same("#e32649", theme.replace.a.bg)
  end)

  it("generates the matching Ghostty theme", function()
    local colors = Colors.setup({ style = "silver" })
    local theme = require("tokyofire.extra.ghostty").generate(colors)
    assert.same(Util.read("extras/ghostty/tokyofire_silver"), theme)
    assert.is_not_nil(theme:find("background = #101010", 1, true))
    assert.is_not_nil(theme:find("foreground = #e7e8e6", 1, true))
    assert.is_not_nil(theme:find("palette = 1=#e32649", 1, true))
  end)

  for name in vim.fs.dir("lua/tokyofire/extra") do
    local extra = name:match("(.+)%.lua$")
    if extra and extra ~= "init" then
      it("generates the " .. extra .. " extra", function()
        local colors, groups, opts =
          require("tokyofire.theme").setup({ style = "silver", cache = false, plugins = { all = true } })
        colors._style = "silver"
        colors._name = "tokyofire_silver"
        colors._style_name = "Tokyo Fire Silver Sovereign"
        colors._upstream_url = "https://github.com/mrl00/tokyofire.nvim"
        local theme = require("tokyofire.extra." .. extra).generate(colors, groups, opts)
        assert.same("string", type(theme))
        assert.is_nil(theme:find("${", 1, true))
        if extra == "ish" or extra == "windows_terminal" then
          local json = theme:match("{.*}")
          assert.same("table", type(vim.json.decode(json)))
        end
        if extra == "sublime" then
          assert.is_nil(theme:lower():find("#ffa300", 1, true))
          assert.is_nil(theme:lower():find("#9aa5ce", 1, true))
          assert.is_not_nil(theme:find("#e32649", 1, true))
        end
      end)
    end
  end
end)
