-- Oxide
require("oxide").setup({})
vim.cmd("colorscheme oxide")

-- Mini Icons
require("mini.icons").setup({})
require("mini.icons").mock_nvim_web_devicons()

-- Fidget
require("fidget").setup({})

-- Lualine
local function project_root()
	local name = vim.api.nvim_buf_get_name(0)
	if name == "" or vim.bo.buftype ~= "" then
		return nil
	end
	for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
		if client.config.root_dir then
			return vim.fs.normalize(client.config.root_dir)
		end
	end
	return vim.fs.root(name, ".git")
end

local function root_name()
	local root = project_root()
	local cwd = vim.fs.normalize(vim.fn.getcwd())
	if not root or root:lower() == cwd:lower() then
		return ""
	end
	return "󱉭  " .. vim.fs.basename(root)
end

local function pretty_path()
	local path = vim.fn.expand("%:~:.")
	if path == "" then
		return ""
	end
	local parts = vim.split(path, "[/\\]")
	if #parts > 3 then
		parts = { parts[1], "…", parts[#parts - 1], parts[#parts] }
	end
	return table.concat(parts, package.config:sub(1, 1))
		.. (vim.bo.modified and " [+]" or "")
		.. (vim.bo.readonly and " 󰌾 " or "")
end

require("lualine").setup({
	options = {
		theme = "auto",
		globalstatus = vim.o.laststatus == 3,
		disabled_filetypes = { statusline = { "dashboard", "alpha", "ministarter", "snacks_dashboard" } },
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch" },
		lualine_c = {
			{
				root_name,
				color = function()
					return { fg = require("snacks").util.color("Special") }
				end,
			},
			{ "diagnostics", symbols = { error = " ", warn = " ", info = " ", hint = "󰌵 " } },
			{ "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
			{ pretty_path },
		},
		lualine_x = {
			{ "diff", symbols = { added = " ", modified = " ", removed = " " } },
		},
		lualine_y = {
			{ "progress", separator = " ", padding = { left = 1, right = 0 } },
			{ "location", padding = { left = 0, right = 1 } },
		},
		lualine_z = {
			function()
				return " " .. os.date("%R")
			end,
		},
	},
	extensions = { "neo-tree" },
})
