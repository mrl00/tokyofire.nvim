require("bookmarks"):setup({
	persist = "all",
	file_pick_mode = "parent",
	desc_format = "parent",
	show_keys = true,
})

require("sidebar"):setup()
require("panel-borders"):setup()
require("info-panel"):setup()
