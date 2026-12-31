vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_keepdir = 1

local opt = vim.opt

opt.autoread = true
opt.backup = false
opt.clipboard = "unnamedplus"
opt.completeopt = { "menu", "menuone", "noselect", "popup" }
opt.cursorline = true
opt.expandtab = true
opt.fileencoding = "utf-8"
opt.hidden = true
opt.ignorecase = true
opt.inccommand = "split"
opt.incsearch = true
opt.laststatus = 3
opt.linebreak = true
opt.mouse = "a"
opt.number = true
opt.pumheight = 8
opt.relativenumber = true
opt.path:append("**")
opt.scrolloff = 6
opt.shiftwidth = 4
opt.showmode = false
opt.sidescrolloff = 8
opt.signcolumn = "yes"
opt.smartcase = true
opt.smartindent = true
opt.softtabstop = 4
opt.splitbelow = true
opt.splitright = true
opt.swapfile = false
opt.tabstop = 4
opt.termguicolors = true
opt.winborder = "rounded"
opt.undofile = true
opt.updatetime = 250
opt.wildignore:append({ "*/.git/*", "*/node_modules/*", "*/dist/*", "*/build/*", "*/target/*" })
opt.wildmenu = true
opt.wrap = false

vim.cmd.filetype("plugin", "indent", "on")
vim.cmd.syntax("enable")
