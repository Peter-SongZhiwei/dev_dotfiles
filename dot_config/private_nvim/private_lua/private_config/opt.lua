vim.g.mapleader = " "
vim.g.maplocalleader = ","
local opt = vim.opt

-- Use Tree-sitter folds, but leave them open when a buffer is first displayed.
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevelstart = 99

-- search
opt.ignorecase = true
opt.smartcase = true

-- show number
opt.number = true
opt.relativenumber = true
opt.cursorline = true

-- tab config
-- > < operator shiftwidth
opt.shiftwidth = 4
-- tab key behavior
opt.softtabstop = 4
-- expand tab to spaces
opt.expandtab = true

-- force using true color
opt.termguicolors = true

-- mouse selection in all modes
opt.mouse = "a"
vim.opt.wrap = false

vim.keymap.set({ "n", "x", "i" }, "<S-ScrollWheelUp>", "<ScrollWheelLeft>")
vim.keymap.set({ "n", "x", "i" }, "<S-ScrollWheelDown>", "<ScrollWheelRight>")

vim.opt.mousescroll = "ver:6,hor:12"

-- terminal features
local termfeatures = vim.g.termfeatures or {}
termfeatures.osc52 = true
vim.g.termfeatures = termfeatures
-- vim.opt.clipboard = "unnamedplus" +寄存器也设置为默认寄存器 yank->"+ reg -> osc52 -> <tmux> -> terminal -> windows clipboard

-- Don't show mode since we have a status line
opt.showmode = false

-- list chars
opt.list = true
opt.listchars = "tab:➜ ,trail:·,extends:❯,precedes:❮"

-- no word wrap
opt.wrap = false
opt.showcmdloc = "statusline"
opt.cmdheight = 0

-- scroll config
opt.smoothscroll = false

-- confirm to save changes when leave
opt.confirm = true

-- don't show some messages
opt.shortmess:append({ I = true, c = true, C = true })

-- window border
opt.winborder = "rounded"

-- set vim grep using ripgrep
if vim.fn.executable("rg") then
    opt.grepformat = "%f:%l:%c:%m"
    opt.grepprg = "rg --vimgrep --smart-case"
end
