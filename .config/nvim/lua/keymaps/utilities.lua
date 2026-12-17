-- Utility keymaps

-- LSP Hover
vim.keymap.set("n", "K", function()
  local width = vim.api.nvim_win_get_width(0)
  local height = vim.api.nvim_win_get_height(0)
  vim.lsp.buf.hover({
    border = "rounded",
    max_width = math.max(1, math.floor(width * 0.65) - 2),
    max_height = math.max(1, math.floor(height * 0.5) - 2),
  })
end, { desc = "LSP hover" })

-- Show Diagnostics
vim.keymap.set("n", "<leader>ld", function()
  vim.diagnostic.open_float({
    scope = "cursor",
    border = "rounded",
    focus = false,
  })
end, { desc = "Show Diagnostics" })

-- Toggle Copilot suggestions
vim.keymap.set("n", "<leader>ct", function()
  vim.cmd("Copilot suggestion toggle_auto_trigger")
end, { desc = "Toggle Copilot suggestions in this buffer" })

-- Toggle Undotree
vim.keymap.set("n", "<leader>u", function()
  vim.cmd.packadd("nvim.undotree")
  require("undotree").open()
end, { desc = "Toggle Builtin Undotree" })

-- Setup diagnostic configuration
vim.diagnostic.config({
  underline = true,
  update_in_insert = true,
  virtual_text = false,
  float = {
    border = "rounded",
    source = "if_many",
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "󰅚 ",
      [vim.diagnostic.severity.WARN] = "󰀪 ",
      [vim.diagnostic.severity.INFO] = "󰋽 ",
      [vim.diagnostic.severity.HINT] = "󰌶 ",
    },
  },
})
