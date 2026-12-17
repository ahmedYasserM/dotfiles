-- Blink.cmp (completion engine) configuration
local cmp = require("blink.cmp")

cmp.build():pwait()

cmp.setup({
  keymap = {
    preset = "default",
    ["<A-k>"] = { "select_prev", "fallback" },
    ["<A-j>"] = { "select_next", "fallback" },
    ["<CR>"] = { "accept", "fallback" },
  },
  appearance = {
    nerd_font_variant = "mono",
  },
  completion = {
    menu = {
      border = "rounded",
      draw = {
        columns = {
          { "kind_icon" },
          { "label", gap = 1 },
          { "kind" },
        },
      },
    },
  },
  sources = {
    default = {
      "lsp",
      "path",
      "buffer",
    },
  },
})
