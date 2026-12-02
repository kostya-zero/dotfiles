local function gh(repo)
	return "https://github.com/" .. repo
end

vim.pack.add({
	{
		src = gh("oxidescheme/nvim"),
		name = "oxide",
	},
	gh("nvim-mini/mini.icons"),
	gh("j-hui/fidget.nvim"),
	gh("kostya-zero/lualine.nvim"),
	gh("MunifTanjim/nui.nvim"),
	gh("nvim-lua/plenary.nvim"),
	gh("nvim-mini/mini.pairs"),
	gh("saghen/blink.lib"),
	{ src = gh("saghen/blink.cmp"), version = "main" },
	gh("folke/snacks.nvim"),
	gh("lewis6991/gitsigns.nvim"),
	gh("neovim/nvim-lspconfig"),
	gh("nvim-treesitter/nvim-treesitter"),
	gh("mason-org/mason.nvim"),
	gh("WhoIsSethDaniel/mason-tool-installer.nvim"),
	gh("nvim-neo-tree/neo-tree.nvim"),
	gh("stevearc/conform.nvim"),
})

require("zero.plugins.ui")
require("zero.plugins.editor")
require("zero.plugins.git")
require("zero.plugins.formatting")
require("zero.plugins.treesitter")
require("zero.plugins.lsp")
