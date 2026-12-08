-- ============================================================================
-- File: lua/core/options.lua
-- Description: Core Neovim options optimized for 0.11+
-- ============================================================================

local is_ssh = vim.fn.exists("$SSH_CLIENT") == 1 or vim.fn.exists("$SSH_TTY") == 1

vim.env.LC_ALL = "C.UTF-8"
vim.env.LANGUAGE = "C"

-- Appearance & UI
vim.opt.breakindent = true
vim.opt.breakindentopt = "shift:2,min:40,sbr"
vim.opt.colorcolumn = "100"
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.opt.laststatus = 3
vim.opt.linebreak = true
vim.opt.number = true
vim.opt.numberwidth = 4
vim.opt.relativenumber = true
vim.opt.scrolloff = 5
vim.opt.showmode = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true

-- Behavior & Logic
vim.opt.autowrite = true
vim.opt.confirm = true
vim.opt.hidden = true
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.mouse = "a"
vim.opt.mousemoveevent = true
vim.opt.smartcase = true
vim.opt.updatetime = 100

local function paste()
	return {
		vim.split(vim.fn.getreg(""), "\n"),
		vim.fn.getregtype(""),
	}
end

if is_ssh then
	vim.g.clipboard = {
		name = "OSC 52",
		copy = {
			["+"] = require("vim.ui.clipboard.osc52").copy("+"),
			["*"] = require("vim.ui.clipboard.osc52").copy("*"),
		},
		paste = {
			["+"] = paste,
			["*"] = paste,
		},
	}
end
vim.opt.clipboard = "unnamedplus"
-- Indentation
vim.g.python_recommended_style = 0
vim.opt.expandtab = false
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4

-- File & Session Management
vim.opt.undofile = true
vim.opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"
vim.opt.shortmess:append("sIW")

-- Folding (Native 0.11+ Treesitter folding)
vim.opt.foldenable = true
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldopen = "jump,block,hor,mark,percent,quickfix,search,tag,undo"

-- Custom Filetypes
vim.filetype.add({
	extension = { nsp = "json", sh = "sh", zsh = "sh" },
	filename = { [".zshenv"] = "sh", [".zshrc"] = "sh" },
})

-- Diagnostics Icons (Neovim 0.10+ Native API)
vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.INFO] = " ",
			[vim.diagnostic.severity.HINT] = "󰠠 ",
		},
	},
	virtual_text = true,
	update_in_insert = false,
	underline = true,
})
