-- Vim options and settings
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.netrw_banner = 0

-- Line numbers and display
vim.opt.nu = true
vim.opt.laststatus = 3
vim.opt.cursorline = false
-- WARNING: cmdheight=0 can hide critical error messages and LSP notifications
-- If you see messages disappearing, set this to 1
vim.o.cmdheight = 0

-- Indentation (2 spaces)
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Line wrapping and display
vim.opt.wrap = true
-- Performance note: linespace + cursorline + list can slow rendering on large files
-- If you experience lag, disable any of these options
vim.opt.linespace = 3

-- Visual aids
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␠" }
vim.opt.fillchars:append({ eob = " " })
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8

-- Search and replace
vim.opt.inccommand = "split"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true

-- Window splitting
vim.opt.splitbelow = true
vim.opt.splitright = true

-- File and undo management
-- CRITICAL: Backups protect against data loss in crashes
vim.opt.swapfile = true                                 -- Keep swap files for crash recovery
vim.opt.backup = true                                   -- Create backup before overwriting
vim.opt.backupdir = vim.fn.stdpath("data") .. "/backup" -- Store backups in data dir
vim.opt.undofile = true                                 -- Keep undo history between sessions
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"

-- Create backup directory if it doesn't exist
if vim.fn.isdirectory(vim.fn.stdpath("data") .. "/backup") == 0 then
  vim.fn.mkdir(vim.fn.stdpath("data") .. "/backup", "p")
end

-- Clipboard
vim.opt.clipboard:append("unnamedplus")

-- Input timing
-- Note: 10ms is very aggressive and can cause issues with terminal emulators and SSH
-- Increased to 50ms for better reliability; adjust if keys feel slow
vim.opt.ttimeoutlen = 50

-- Completion menu
vim.opt.completeopt = "menuone,noselect,fuzzy,nosort"
vim.opt.shortmess:append({ "c", "I" })
vim.opt.pumblend = 0

-- Terminal
vim.opt.termguicolors = true
vim.o.winborder = "rounded"

-- Status line
vim.o.laststatus = 0 -- Disable status line for a cleaner look; can be enabled if desired
