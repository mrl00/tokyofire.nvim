local home = os.getenv("HOME")
local trash = (os.getenv("XDG_DATA_HOME") or home .. "/.local/share") .. "/Trash/files"
--[[
local folder_icons = {
	Pictures = " ",
	Downloads = " ",
	Projects = " ",
	Documents = "",
	Music = " ",
	Videos = " ",
	Desktop = " ",
	Books = " ",
	Repositories = " ",
	Containers = " ",
}
]]

local folder_icons = {
	Pictures = "🖼️",
	Downloads = "📥",
	Projects = "💻",
	Documents = "📄",
	Music = "🎵",
	Videos = "🎬",
	Desktop = "🖥️",
	Books = "📚",
	Repositories = "📦",
	Containers = "🐳",
}

local update = ya.sync(function(_, items)
	Sidebar.items = items
	Sidebar.offset = 0
	ui.render()
end)

local focus_begin = ya.sync(function()
	if Sidebar.focused then
		return false
	end
	if (Sidebar.height or 0) < 1 or (Sidebar.width or 0) < 3 then
		ya.notify({
			title = "Barra lateral",
			content = "Restaure os painéis com T para navegar na lateral.",
			timeout = 4,
		})
		return false
	end
	local cwd, longest = tostring(cx.active.current.cwd), -1
	Sidebar.cursor = nil
	for i, item in ipairs(Sidebar.items) do
		local path = item.path
		if path then
			Sidebar.cursor = Sidebar.cursor or i
			if (cwd == path or (path ~= "/" and cwd:sub(1, #path + 1) == path .. "/")) and #path > longest then
				Sidebar.cursor, longest = i, #path
			end
		end
	end
	Sidebar.focused = Sidebar.cursor ~= nil
	ui.render()
	return Sidebar.focused
end)

local focus_move = ya.sync(function(_, step)
	local i = Sidebar.cursor + step
	while i >= 1 and i <= #Sidebar.items do
		if Sidebar.items[i].path then
			Sidebar.cursor = i
			break
		end
		i = i + step
	end
	ui.render()
end)

local focus_end = ya.sync(function(_, open)
	local item = Sidebar.items[Sidebar.cursor or 0]
	Sidebar.focused = false
	ui.render()
	if open and item then
		ya.emit("cd", { item.path })
	end
end)

local function focus()
	if not focus_begin() then
		return
	end
	while true do
		local key = ya.which({
			silent = true,
			cands = {
				{ on = "j" },
				{ on = "<Down>" },
				{ on = "k" },
				{ on = "<Up>" },
				{ on = "<Enter>" },
				{ on = "q" },
				{ on = "<Tab>" },
			},
		})
		if key == 1 or key == 2 then
			focus_move(1)
		elseif key == 3 or key == 4 then
			focus_move(-1)
		else
			focus_end(key == 5)
			return
		end
	end
end

local function collect()
	local items = {
		{ label = "LOCAIS" },
		{ label = "Home", icon = "🏠", path = home },
		{ label = "Lixeira", icon = "🗑️", path = trash },
		{ label = "" },
		{ label = "FAVORITOS" },
	}
	local files = fs.read_dir(Url(home), { resolve = true }) or {}
	local folders, by_name = {}, {}
	for _, file in ipairs(files) do
		local name = tostring(file.url.name)
		if file.cha.is_dir and name:sub(1, 1) ~= "." then
			local folder = { label = name, icon = folder_icons[name] or "📁", path = tostring(file.url) }
			folders[#folders + 1] = folder
			by_name[name] = folder
		end
	end
	table.sort(folders, function(a, b)
		return a.label:lower() < b.label:lower()
	end)
	local favorites = {}
	for _, name in ipairs({ "Pictures", "Downloads", "Projects" }) do
		if by_name[name] then
			items[#items + 1] = by_name[name]
			favorites[name] = true
		end
	end

	items[#items + 1] = { label = "" }
	items[#items + 1] = { label = "UNIDADES" }
	items[#items + 1] = { label = "Sistema", icon = "💽", path = "/" }
	local seen = { ["/"] = true, [home] = true }
	for _, partition in ipairs(fs.partitions()) do
		local path = tostring(partition.dist)
		local source = tostring(partition.src)
		local browsable = source:match("^/dev/")
			or path:match("^/media/")
			or path:match("^/mnt/")
			or path:match("^/run/media/")
		local internal = path:match("^/sys/") or path:match("^/proc/") or path:match("^/dev/") or path:match("^/tmp/")
		if browsable and not internal and path:sub(1, 1) == "/" and not seen[path] then
			seen[path] = true
			local label = partition.label and tostring(partition.label) or ""
			items[#items + 1] = {
				label = label ~= "" and label or path:match("([^/]+)/?$") or path,
				icon = partition.removable and "🔌" or "💽",
				path = path,
			}
		end
	end
	items[#items + 1] = { label = "" }
	items[#items + 1] = { label = "OUTRAS PASTAS" }
	for _, folder in ipairs(folders) do
		if not favorites[folder.label] then
			items[#items + 1] = folder
		end
	end
	return items
end

local function setup()
	Sidebar = { _id = "parent", items = {}, offset = 0 }

	function Sidebar:new(area, tab)
		return setmetatable({ _area = area, _tab = tab }, { __index = self })
	end

	function Sidebar:reflow()
		return { self }
	end

	function Sidebar:redraw()
		local lines = {}
		Sidebar.height, Sidebar.width = self._area.h, self._area.w
		if self.focused and self.cursor and self._area.h > 0 then
			Sidebar.offset = math.max(0, math.min(self.offset, self.cursor - 1))
			Sidebar.offset = math.max(Sidebar.offset, self.cursor - self._area.h)
		end
		local cwd = tostring(self._tab.current.cwd)
		local active, longest = nil, -1
		for i, item in ipairs(self.items) do
			local path = item.path
			if path and (cwd == path or (path ~= "/" and cwd:sub(1, #path + 1) == path .. "/")) then
				if #path > longest then
					active, longest = i, #path
				end
			end
		end
		for i = self.offset + 1, math.min(#self.items, self.offset + self._area.h) do
			local item = self.items[i]
			local text = " " .. item.label
			if item.path then
				local icon_width = ui.Line(item.icon):width()
				local padding = string.rep(" ", math.max(1, 4 - icon_width))
				text = " " .. item.icon .. padding .. item.label
			end
			if self.focused and i == self.cursor then
				text = "›" .. text:sub(2)
			elseif self.focused and item.label == "LOCAIS" then
				text = " LATERAL · j/k ↵ Esc"
			end
			text = ui.truncate(text, { max = self._area.w })
			local line = ui.Line(text)
			-- Fill the row so the current location has a continuous highlight.
			line = ui.Line(text .. string.rep(" ", math.max(0, self._area.w - line:width())))
			if not item.path then
				line:style(th.mgr.border_style)
			elseif (self.focused and i == self.cursor) or (not self.focused and i == active) then
				line:style(th.indicator.current)
			end
			lines[#lines + 1] = line
		end
		return { ui.List(lines):area(self._area) }
	end

	function Sidebar:click(event, up)
		if up or not event.is_left then
			return
		end
		local item = self.items[self.offset + event.y - self._area.y + 1]
		if item and item.path then
			ya.emit("cd", { item.path })
		end
	end

	function Sidebar:scroll(_, step)
		Sidebar.offset = math.max(0, math.min(#self.items - self._area.h, self.offset + step))
		ui.render()
	end

	function Sidebar:touch() end

	ya.emit("plugin", { "sidebar", "refresh" })
end

return {
	setup = setup,
	entry = function(_, job)
		local items = collect()
		update(items)
		if job.args[1] == "refresh" then
			return
		end
		if job.args[1] == "focus" then
			return focus()
		end

		local candidates, paths = {}, {}
		local keys = "123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
		for _, item in ipairs(items) do
			if item.path and #paths < #keys then
				paths[#paths + 1] = item.path
				candidates[#candidates + 1] = {
					on = keys:sub(#paths, #paths),
					desc = item.label .. " — " .. item.path,
				}
			end
		end
		local selected = ya.which({ cands = candidates })
		if selected then
			ya.emit("cd", { paths[selected] })
		end
	end,
}
