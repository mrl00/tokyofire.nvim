local hovered = ya.sync(function()
	local file = cx.active.current.hovered
	if file and not file.cha.is_dir and file.url.parent then
		return tostring(file.url), tostring(file.url.parent)
	end
end)

local function notify(message, level)
	ya.notify { title = "Scripts de imagens", content = message, level = level or "info", timeout = 6 }
end

local function execute(name, args)
	local output, err = Command(name):arg(args):output()
	if not output then
		notify(name .. ": " .. tostring(err), "error")
	elseif not output.status.success then
		notify(name .. ": " .. (output.stderr ~= "" and output.stderr or "falha na execução"), "error")
	else
		return output.stdout
	end
end

local function video_without_audio(source, directory)
	local filename = tostring(Url(source).name)
	local stem, extension = filename:match("^(.*)%.([^%.]+)$")
	local output_name = stem and stem ~= "" and (stem .. "-noaudio." .. extension) or (filename .. "-noaudio.mkv")
	local destination = tostring(Url(directory):join(output_name))
	local existing, stat_err = fs.cha(Url(destination))
	if existing then return notify("O arquivo já existe: " .. destination, "warn") end
	if stat_err and stat_err.kind ~= "NotFound" then
		return notify("Não foi possível verificar o destino: " .. tostring(stat_err), "error")
	end

	local result, err = Command("ffmpeg"):arg({
		"-hide_banner", "-loglevel", "error", "-nostdin", "-n",
		"-i", source, "-map", "0", "-map", "-0:a", "-c", "copy", destination,
	}):output()
	if not result or not result.status.success then
		return notify("FFmpeg: " .. tostring(err or (result and result.stderr)), "error")
	end
	notify("Vídeo criado: " .. destination)
end

return {
	entry = function()
		local source, directory = hovered()
		if not source then return notify("Posicione o cursor sobre uma imagem ou vídeo.", "warn") end
		local mime = execute("file", { "--brief", "--mime-type", "--dereference", "--", source })
		if not mime then return end
		if mime:match("^video/") then
			local choice = ya.which { cands = {
				{ on = "a", desc = "Remover áudio: criar cópia -noaudio" },
			} }
			if choice == 1 then video_without_audio(source, directory) end
			return
		end
		if not mime:match("^image/") then
			return notify("Nenhum script disponível para este tipo de arquivo.")
		end
		local choice = ya.which { cands = {
			{ on = "f", desc = "Fastfetch: gerar PNG (220x500^)" },
		} }
		if not choice then return end

		local uuid = execute("uuidgen", {})
		if not uuid then return end
		local name = uuid:match("%-([%x]+)%s*$")
		if not name then return notify("Não foi possível gerar o nome da imagem.", "error") end

		local destination = tostring(Url(directory):join(name .. "-resized.png"))
		if execute("magick", {
			source, "-background", "none", "-resize", "220x500^", "-gravity", "Center", destination,
		}) == nil then return end
		notify("Imagem criada: " .. destination)
	end,
}
