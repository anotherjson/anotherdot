local parsers = {
	-- Essential
	"vim",
	"vimdoc",
	"lua",
	"query",

	-- Actively used languages
	"python",
	"go",
	"javascript",
	"typescript",
	"tsx",
	"sql",
	"bash",
	"c",
	"rust",
	"svelte",

	-- Markup/Config
	"markdown",
	"markdown_inline",
	"json",
	"yaml",
	"toml",
	"html",
	"css",

	-- Git
	"git_config",
	"git_rebase",
	"gitcommit",
	"gitignore",
	"gitattributes",

	-- Data/DevOps
	"csv",
	"dockerfile",
	"terraform",
	"just",

	-- Other
	"diff",
	"regex",
}

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		ts.install(parsers, { max_jobs = 4 })

		-- Enable treesitter highlighting, and indentation where the language has indent queries
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("another-nvim.treesitter", { clear = true }),
			callback = function(ev)
				local lang = vim.treesitter.language.get_lang(ev.match)
				if not (lang and vim.treesitter.language.add(lang)) then
					return
				end
				vim.treesitter.start(ev.buf, lang)
				if vim.treesitter.query.get(lang, "indents") then
					vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
