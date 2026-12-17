-- Formatting keymaps
vim.keymap.set({ "n", "v" }, "<leader>lf", function()
  require("conform").format({
    lsp_fallback = true,
    async = false,
    timeout_ms = 2000,
  })
end, { desc = "Format" })
