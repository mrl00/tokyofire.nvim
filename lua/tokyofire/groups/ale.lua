local M = {}

M.url = "https://github.com/dense-analysis/ale"

---@type tokyofire.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    ALEErrorSign   = { fg = c.error },
    ALEWarningSign = { fg = c.warning },
  }
end

return M
