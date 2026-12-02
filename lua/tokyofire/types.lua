---@class tokyofire.Highlight: vim.api.keyset.highlight
---@field style? vim.api.keyset.highlight

---@alias tokyofire.Highlights table<string,tokyofire.Highlight|string>

---@alias tokyofire.HighlightsFn fun(colors: ColorScheme, opts:tokyofire.Config):tokyofire.Highlights

---@class tokyofire.Cache
---@field groups tokyofire.Highlights
---@field inputs table
