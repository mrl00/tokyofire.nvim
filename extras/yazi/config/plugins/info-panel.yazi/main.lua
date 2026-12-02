local publish_disk = ya.sync(function(_, path, data)
	InfoPanel.disk = { path = path, data = data, updated = ya.time() }
	InfoPanel.loading = false
	ui.render()
end)

local function size(value) return ya.readable_size(value or 0) end

local function metadata(tab)
	local files = {}
	for _, file in pairs(tab.selected) do files[#files + 1] = file end
	if #files == 0 and tab.current.hovered then files[1] = tab.current.hovered end
	if #files == 0 then return { "Nenhum arquivo" } end
	if #files == 1 then
		local file, cha = files[1], files[1].cha
		return {
			tostring(file.url.name),
			(cha.is_dir and "Pasta" or "Arquivo") .. (cha.is_link and " (link)" or ""),
			cha.is_dir and "Tamanho: — (pasta)" or "Tamanho: " .. size(cha.len),
			"Permissões: " .. (cha:perm() or "—"),
			"Mod.: " .. (cha.mtime and os.date("%d/%m/%Y %H:%M", math.floor(cha.mtime)) or "—"),
		}
	end
	local bytes, dirs = 0, 0
	for _, file in ipairs(files) do
		if file.cha.is_dir then dirs = dirs + 1 else bytes = bytes + file.cha.len end
	end
	return {
		#files .. " itens selecionados",
		(#files - dirs) .. " arquivos / " .. dirs .. " pastas",
		"Arquivos: " .. size(bytes),
		dirs > 0 and "Conteúdo das pastas não somado" or "",
	}
end

local function clipboard(height)
	local count = #cx.yanked
	if count == 0 then return { "Vazio", "y: copiar   x: recortar", "p: colar" } end
	local lines = { (cx.yanked.is_cut and "RECORTAR" or "COPIAR") .. " · " .. count .. " itens" }
	local names = {}
	for _, file in pairs(cx.yanked) do names[#names + 1] = tostring(file.url.name) end
	table.sort(names)
	local available = math.max(0, height - 1)
	local shown = #names > available and math.max(0, available - 1) or #names
	for i = 1, shown do lines[#lines + 1] = "• " .. names[i] end
	if shown < #names and available > 0 then lines[#lines + 1] = "+ " .. (#names - shown) .. " itens" end
	return lines
end

local function setup()
	InfoPanel = { _id = "info-panel", loading = false }
	function InfoPanel:new(area, tab)
		return setmetatable({ _area = area, _tab = tab }, { __index = self })
	end
	function InfoPanel:reflow() return {} end

	function InfoPanel:disk_lines(width)
		local path = tostring(self._tab.current.cwd)
		local disk = self.disk
		if not self.loading and (not disk or disk.path ~= path or ya.time() - disk.updated > 10) then
			InfoPanel.loading = true
			ya.emit("plugin", { "info-panel", path })
		end
		if not disk or disk.path ~= path then return { "Carregando..." } end
		local data = disk.data
		if not data then return { "Uso do disco indisponível" } end
		local length = math.max(1, math.min(24, width - 8))
		local filled = math.floor(length * math.min(100, data.percent) / 100)
		return {
			data.device .. " → " .. data.mount,
			string.rep("█", filled) .. string.rep("░", length - filled) .. " " .. data.percent .. "%",
			"Usado: " .. size(data.used),
			"Livre: " .. size(data.free),
			"Total: " .. size(data.total),
		}
	end

	function InfoPanel:redraw()
		if self._area.h < 3 then return {} end
		local areas = ui.Layout():direction(ui.Layout.HORIZONTAL):constraints({
			ui.Constraint.Ratio(1, 3), ui.Constraint.Ratio(1, 3), ui.Constraint.Ratio(1, 3),
		}):split(self._area)
		local contents = {
			self:disk_lines(math.max(0, areas[1].w - 4)),
			metadata(self._tab),
			clipboard(math.max(0, self._area.h - 3)),
		}
		local titles, elements = { "  DISCO", "  METADADOS", "  CLIPBOARD" }, {}
		for i, area in ipairs(areas) do
			local inner = area:pad(ui.Pad(1, 1, 1, 1))
			local lines = { ui.Line(" " .. titles[i]):style(th.mgr.cwd) }
			for j = 1, math.min(#contents[i], math.max(0, inner.h - 1)) do
				local line = ui.Line(" " .. ui.printable(contents[i][j]))
				if i == 1 and j == 2 then line:style(th.mgr.cwd) end
				line:truncate { max = inner.w, ellipsis = "…" }
				lines[#lines + 1] = line
			end
			elements[#elements + 1] = ui.Border(ui.Edge.ALL):area(area):type(ui.Border.PLAIN):style(th.mgr.border_style)
			elements[#elements + 1] = ui.List(lines):area(inner)
		end
		return elements
	end

	Root.layout = function(self)
		local height = math.min(8, math.max(0, self._area.h - 12))
		if height < 5 then height = 0 end
		self._chunks = ui.Layout():direction(ui.Layout.VERTICAL):constraints({
			ui.Constraint.Length(1), ui.Constraint.Length(Tabs.height()),
			ui.Constraint.Fill(1), ui.Constraint.Length(height), ui.Constraint.Length(1),
		}):split(self._area)
	end
	Root.build = function(self)
		local c = self._chunks
		self._children = {
			Backdrop:new(self._area), Header:new(c[1], cx.active), Tabs:new(c[2]),
			Tab:new(c[3], cx.active), InfoPanel:new(c[4], cx.active),
			Status:new(c[5], cx.active), Modal:new(self._area),
		}
	end
end

return {
	setup = setup,
	entry = function(_, job)
		local path = job.args[1]
		if not path then return end
		local output = Command("df"):arg({ "-B1", "--output=source,size,used,avail,pcent,target", "--", path })
			:env("LC_ALL", "C"):output()
		local data
		if output and output.status.success then
			local device, total, used, free, percent, mount = output.stdout:match(
				"\n%s*(%S+)%s+(%d+)%s+(%d+)%s+(%d+)%s+(%d+)%%%s+([^\n]+)"
			)
			if device then
				data = { device = device, total = tonumber(total), used = tonumber(used),
					free = tonumber(free), percent = tonumber(percent), mount = mount }
			end
		end
		publish_disk(path, data)
	end,
}
