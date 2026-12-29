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
		ts.setup({})
		ts.install(parsers)

		-- Enable treesitter highlighting and indentation per buffer
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("another-nvim.treesitter", { clear = true }),
			callback = function(ev)
				local lang = vim.treesitter.language.get_lang(ev.match)
				if lang and vim.treesitter.language.add(lang) then
					vim.treesitter.start(ev.buf, lang)
					vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
