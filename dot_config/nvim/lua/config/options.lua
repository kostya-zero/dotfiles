-- Enable title
vim.opt.title = true

-- Shell
if vim.uv.os_uname().sysname == "Windows_NT" then
    vim.opt.shell = "pwsh"
else
    vim.opt.shell = "fish"
end

-- Tabs
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.breakindent = true

-- Disable providers for plugins
vim.g.loaded_python3_provider = 0
vim.g.loaded_python_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0

-- No wrap lines
vim.opt.wrap = false

-- Swap and backup
vim.opt.swapfile = false
vim.opt.backup = false

-- Disable conceallevel
vim.opt.conceallevel = 0

-- Disable mouse
vim.opt.mouse = ""

-- Ignore paths
vim.opt.wildignore:append({ "*/node_modules/*", "*/target/*" })

-- Filetypes
vim.filetype.add({
    extension = {
        mdx = "mdx",
        ccf = "kdl",
    },
})

-- LazyVim specific options
vim.g.lazyvim_blink_main = false
vim.g.lazyvim_ts_lsp = "tsc"
vim.g.snacks_animate = false
