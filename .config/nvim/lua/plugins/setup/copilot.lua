-- GitHub Copilot configuration
require("copilot").setup({
  suggestion = {
    enabled = true,
    auto_trigger = false,
    debounce = 75,
    keymap = {
      accept = false,  -- We'll use custom keymap
      accept_word = false,
      accept_line = false,
      next = "<M-]>",
      prev = "<M-[>",
      dismiss = "<C-]>",
    },
  },
  panel = {
    enabled = true,
    auto_refresh = false,
    keymap = {
      jump_prev = "[[",
      jump_next = "]]",
      accept = "<CR>",
      refresh = "gr",
      open = "<C-CR>",
    },
  },
  filetypes = {
    yaml = false,
    markdown = true,
    hcl = false,
    properties = false,
    gitcommit = false,
    gitrebase = false,
  },
})
