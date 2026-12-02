local function setup()
	Tab.build = function(self)
		local chunks, inner, borders = self._chunks, {}, {}
		for i, area in ipairs(chunks) do
			inner[i] = area:pad(ui.Pad(1, 1, 1, 1))
			if area.w >= 2 and area.h >= 2 then
				borders[#borders + 1] = ui.Border(ui.Edge.ALL)
					:area(area)
					:type(ui.Border.PLAIN)
					:style(th.mgr.border_style)
			end
		end

		self._base = ya.list_merge(self._base or {}, borders)
		self._children = {
			-- Leave one cell inside each file pane for selection/copy markers.
			Sidebar:new(inner[1], self._tab),
			Current:new(inner[2]:pad(ui.Pad(0, 0, 0, 1)), self._tab),
			Preview:new(inner[3], self._tab),
			Markers:new({ inner[1] { w = 0 }, inner[2], inner[3] }, self._tab),
		}
	end
end

return { setup = setup }
