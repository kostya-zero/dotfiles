local opt = vim.opt

opt.title = true
opt.termguicolors = true

-- Keymaps and responsiveness
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
opt.mouse = ""
opt.timeoutlen = vim.g.vscode and 1000 or 300
opt.updatetime = 200

-- Saving, undo, and sessions
opt.autowrite = true
opt.confirm = true
opt.undofile = true
opt.undolevels = 10000
opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }

-- Editing, indentation, and formatting
opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.shiftround = true
opt.smartindent = true
opt.virtualedit = "block"
opt.formatoptions = "jcroqlnt"
opt.spelllang = { "en" }
vim.g.markdown_recommended_style = 0

-- Search and substitution
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "nosplit"
opt.grepprg = "rg --vimgrep"
opt.grepformat = "%f:%l:%c:%m"

-- Command line and messages
opt.cmdheight = 0
require("vim._core.ui2").enable({
  msg = {
    targets = "msg",
    msg = { height = 0.25, timeout = 3000 },
  },
})

-- Completion
opt.completeopt = "menu,menuone,noselect"
opt.pumblend = 10
opt.pumheight = 10
opt.wildmode = "longest:full,full"
opt.shortmess:append({ W = true, I = true, c = true, C = true })

-- Display and status lines
opt.termguicolors = true
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.laststatus = 3
opt.ruler = false
opt.showmode = false
opt.conceallevel = 2
opt.list = true
opt.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " ",
}

-- Wrapping, scrolling, and jumps
opt.wrap = false
opt.linebreak = true
opt.scrolloff = 4
opt.sidescrolloff = 8
opt.smoothscroll = true
opt.jumpoptions = "view"

-- Folds and split windows
opt.foldlevel = 99
opt.foldmethod = "indent"
opt.foldtext = ""
opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"
opt.winminwidth = 5
