local project_files = {
	"Cargo.toml",
	"go.mod",
	"go.work",
	"pom.xml",
	"build.gradle",
	"build.gradle.kts",
	"settings.gradle",
	"settings.gradle.kts",
	"build.xml",
	"package.json",
	"deno.json",
	"deno.jsonc",
	"pyproject.toml",
	"setup.py",
	"requirements.txt",
	"composer.json",
	"Gemfile",
	"mix.exs",
	"pubspec.yaml",
	"CMakeLists.txt",
	"meson.build",
	"build.zig",
	"Package.swift",
	"*.csproj",
	"*.fsproj",
	"*.sln",
	"*.slnx",
}

local hovered = ya.sync(function()
	local file = cx.active.current.hovered
	if file then
		return file.url, file.cha.is_dir
	end
end)

return {
	entry = function()
		local url, is_dir = hovered()
		if not url then
			return
		elseif not is_dir then
			return ya.emit("open", {})
		end

		local files, err = fs.read_dir(url, {
			glob = "**/{" .. table.concat(project_files, ",") .. "}",
			resolve = true,
		})
		if not files then
			ya.notify {
				title = "Project detection",
				content = tostring(err),
				level = "warn",
				timeout = 5,
			}
			return ya.emit("enter", {})
		end

		for _, file in ipairs(files) do
			if not file.cha.is_dir then
				return ya.emit("shell", {
					"cd -- " .. ya.quote(tostring(url)) .. " && nvim .",
					block = true,
				})
			end
		end

		ya.emit("enter", {})
	end,
}
