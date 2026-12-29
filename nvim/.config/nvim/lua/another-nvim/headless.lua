local function fail(msg)
	io.stderr:write(msg .. "\n")
	vim.cmd.cquit(1)
end

local function run(step)
	local ok, err = pcall(step)
	if not ok then
		fail(tostring(err))
	end
end

local function names(items)
	return table.concat(
		vim.tbl_map(function(item)
			return item.name
		end, items),
		", "
	)
end

local M = {}

function M.lazy()
	run(function()
		vim.cmd("Lazy! update")
	end)
	local failed = vim.tbl_filter(function(plugin)
		return vim.iter(plugin._.tasks or {}):any(function(task)
			return task:has_errors()
		end)
	end, vim.tbl_values(require("lazy.core.config").plugins))
	if #failed > 0 then
		fail("lazy: failed plugins: " .. names(failed))
	end
end

function M.treesitter()
	run(function()
		if not require("nvim-treesitter").update(nil, { summary = true }):wait(300000) then
			error("treesitter: parser update failed", 0)
		end
	end)
end

function M.mason()
	local failed = {}
	require("mason-registry"):on("package:install:failed", function(pkg)
		table.insert(failed, pkg)
	end)
	run(function()
		vim.cmd("MasonUpdate")
		vim.cmd("MasonToolsUpdateSync")
	end)
	if #failed > 0 then
		fail("mason: failed packages: " .. names(failed))
	end
end

function M.clean()
	run(function()
		vim.cmd("Lazy! clean")
		vim.cmd("MasonToolsClean")
	end)
	vim.wait(60000, function()
		return not vim.iter(require("mason-registry").get_installed_packages()):any(function(pkg)
			return pkg:is_uninstalling()
		end)
	end)
end

return M
