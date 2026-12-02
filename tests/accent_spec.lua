local Colors = require("tokyofire.colors")
local Ghostty = require("tokyofire.extra.ghostty")
local Treesitter = require("tokyofire.groups.treesitter")
local Util = require("tokyofire.util")

describe("hell accent isolation", function()
  for _, style in ipairs({ "fire", "whitefire", "hell" }) do
    it("preserves the intended TreeSitter colors for " .. style, function()
      local colors, opts = Colors.setup({ style = style, cache = false })
      local groups = Treesitter.get(colors, opts)
      if style == "hell" then
        assert.same("#2FE2A6", colors.teal_accent)
        for _, group in ipairs({
          "@module.builtin",
          "@variable.builtin",
          "@markup.link",
          "@variable.parameter",
          "@tag.attribute",
        }) do
          assert.same({ fg = "#2FE2A6" }, groups[group])
        end
      else
        assert.is_nil(colors.teal_accent)
        assert.same({ fg = colors.red }, groups["@module.builtin"])
        assert.same({ fg = colors.red }, groups["@variable.builtin"])
        assert.same({ fg = colors.teal }, groups["@markup.link"])
        assert.same({ fg = colors.yellow }, groups["@variable.parameter"])
        assert.same("@property", groups["@tag.attribute"])
      end
    end)

    it("generates the intended Ghostty cursor for " .. style, function()
      local colors = Colors.setup({ style = style })
      local original = vim.deepcopy(colors)
      local theme = Ghostty.generate(colors)
      local cursor = style == "hell" and "#2FE2A6" or colors.fg
      assert.is_not_nil(theme:find("cursor-color = " .. cursor, 1, true))
      assert.is_nil(theme:find("${", 1, true))
      assert.same(original, colors)
      assert.same(Util.read("extras/ghostty/tokyofire_" .. style), theme)
    end)
  end
end)
