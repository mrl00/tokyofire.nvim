local Colors = require("tokyofire.colors")
local Util = require("tokyofire.util")
local Yazi = require("tokyofire.extra.yazi")

describe("Yazi filetype rules", function()
  for _, style in ipairs({ "fire", "whitefire", "hell", "mono", "silver" }) do
    it("uses supported url selectors for " .. style, function()
      local colors = Colors.setup({ style = style })
      local theme = Yazi.generate(colors)
      assert.is_nil(theme:find("{ name =", 1, true))
      assert.is_not_nil(theme:find('{ url = "*", is = "orphan"', 1, true))
      assert.is_not_nil(theme:find('{ url = "*", is = "exec"', 1, true))
      assert.is_not_nil(theme:find('{ url = "*/"', 1, true))
      assert.is_not_nil(theme:find('{ url = "*", fg =', 1, true))
      assert.same(Util.read("extras/yazi/tokyofire_" .. style .. ".toml"), theme)
    end)
  end
end)
