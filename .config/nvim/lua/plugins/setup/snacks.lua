-- Snacks.nvim configuration
local snacks = require("snacks")
snacks.setup({
  image = {
    enabled = true,
    doc = {
      enabled = true,
      inline = true,
      max_width = 60,
      max_height = 20,
    },
  },
})
