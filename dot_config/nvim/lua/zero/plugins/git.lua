local gitsigns = require("gitsigns")

gitsigns.setup({
	signs = {
		add = { text = "▎" },
		change = { text = "▎" },
		delete = { text = "" },
		topdelete = { text = "" },
		changedelete = { text = "▎" },
		untracked = { text = "▎" },
	},
	signs_staged = {
		add = { text = "▎" },
		change = { text = "▎" },
		delete = { text = "" },
		topdelete = { text = "" },
		changedelete = { text = "▎" },
	},
	on_attach = function(buffer)
		local function map(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = buffer, desc = desc, silent = true })
		end

		map("n", "]h", function()
			if vim.wo.diff then
				vim.cmd.normal({ "]c", bang = true })
			else
				gitsigns.nav_hunk("next")
			end
		end, "Next Hunk")
		map("n", "[h", function()
			if vim.wo.diff then
				vim.cmd.normal({ "[c", bang = true })
			else
				gitsigns.nav_hunk("prev")
			end
		end, "Prev Hunk")
		map("n", "]H", function() gitsigns.nav_hunk("last") end, "Last Hunk")
		map("n", "[H", function() gitsigns.nav_hunk("first") end, "First Hunk")
		map({ "n", "x" }, "<leader>ghs", ":Gitsigns stage_hunk<CR>", "Stage Hunk")
		map({ "n", "x" }, "<leader>ghr", ":Gitsigns reset_hunk<CR>", "Reset Hunk")
		map("n", "<leader>ghS", gitsigns.stage_buffer, "Stage Buffer")
		map("n", "<leader>ghu", gitsigns.undo_stage_hunk, "Undo Stage Hunk")
		map("n", "<leader>ghR", gitsigns.reset_buffer, "Reset Buffer")
		map("n", "<leader>ghp", gitsigns.preview_hunk_inline, "Preview Hunk Inline")
		map("n", "<leader>ghb", function() gitsigns.blame_line({ full = true }) end, "Blame Line")
		map("n", "<leader>ghB", gitsigns.blame, "Blame Buffer")
		map("n", "<leader>ghd", gitsigns.diffthis, "Diff This")
		map("n", "<leader>ghD", function() gitsigns.diffthis("~") end, "Diff This ~")
		map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Select Hunk")
	end,
})

Snacks.toggle({
	name = "Git Signs",
	get = function() return require("gitsigns.config").config.signcolumn end,
	set = function(state) gitsigns.toggle_signs(state) end,
}):map("<leader>uG")
