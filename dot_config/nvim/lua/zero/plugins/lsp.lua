vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("ZeroLspKeymaps", { clear = true }),
	callback = function(event)
		local function map(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = event.buf, desc = desc })
		end

		map("gd", vim.lsp.buf.definition, "Go to definition")
		map("<leader>ld", vim.diagnostic.open_float, "Show diagnostic details")
		map("<leader>lf", function()
			vim.lsp.buf.format({ bufnr = event.buf, async = true })
		end, "Format buffer")
	end,
})

vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
				path = { "lua/?.lua", "lua/?/init.lua" },
			},
			workspace = {
				checkThirdParty = false,
				library = { vim.env.VIMRUNTIME },
			},
		},
	},
})

vim.lsp.enable({
	"lua_ls",
	"rust_analyzer",
	"cssls",
	"tailwindcss",
	"html",
	"tsc",
	"taplo",
	"jsonls",
})

-- Mason
require("mason").setup()
require("mason-tool-installer").setup({
	ensure_installed = {
		"lua-language-server",
		"stylua",
		"tsc",
		"oxfmt",
		"oxlint",
		"taplo",
		"json-lsp",
		"html-lsp",
		"css-lsp",
		"tree-sitter-cli",
		"tailwindcss-language-server",
	},
})
