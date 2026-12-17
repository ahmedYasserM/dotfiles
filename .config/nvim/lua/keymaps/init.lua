-- Keymaps loader
-- Sets leader key and loads all keymap modules
vim.g.mapleader = " "

require("keymaps.general")
require("keymaps.telescope")
require("keymaps.explorer")
require("keymaps.format")
require("keymaps.utilities")
require("keymaps.images")
require("keymaps.copilot")
-- LSP keymaps are loaded in lsp/init.lua when LSP is configured
