-- Entry point for Neovim configuration
require("vim._core.ui2").enable({})

-- Core configuration
require("config.options")
-- require("config.statusline")
require("config.autocommands")

-- Plugins (must load before theme to have colorscheme available)
require("plugins.specs")
require("plugins.setup.telescope")
require("plugins.setup.tree")
require("plugins.setup.mason")
require("plugins.setup.blink")
require("plugins.setup.conform")
require("plugins.setup.mini")
require("plugins.setup.snacks")
require("plugins.setup.img_clip")
require("plugins.setup.render_markdown")
require("plugins.setup.copilot")

-- Theme (after plugins load so colorscheme is available)
require("config.theme")

-- Keymaps
require("keymaps")

-- LSP
require("lsp")

-- Load Rex focus worker if available
if vim.env.REX_BLOCK then
  vim.schedule(function()
    require("keymaps.rex").start_worker()
  end)
end
