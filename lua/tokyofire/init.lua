local config = require("tokyofire.config")

local M = {}

---@param opts? tokyofire.Config
function M.load(opts)
  opts = require("tokyofire.config").extend(opts)
  return require("tokyofire.theme").setup(opts)
end

M.setup = config.setup

return M
