-- LSP keymaps (set up on LspAttach)
-- These are defined here but applied in lsp/setup.lua during LspAttach

local lsp_keymaps = {
  { key = "gd", fn = vim.lsp.buf.definition, desc = "Go to definition" },
  { key = "gD", fn = vim.lsp.buf.declaration, desc = "Go to declaration" },
  { key = "gi", fn = vim.lsp.buf.implementation, desc = "Go to implementation" },
  { key = "gy", fn = vim.lsp.buf.type_definition, desc = "Go to type definition" },
  { key = "gr", fn = vim.lsp.buf.references, desc = "Find references" },
  { key = "<leader>rn", fn = vim.lsp.buf.rename, desc = "Rename symbol" },
  { key = "<leader>ca", fn = vim.lsp.buf.code_action, desc = "Code action" },
  {
    key = "[d",
    fn = function()
      vim.diagnostic.jump({ count = -1, float = true })
    end,
    desc = "Previous diagnostic"
  },
  {
    key = "]d",
    fn = function()
      vim.diagnostic.jump({ count = 1, float = true })
    end,
    desc = "Next diagnostic"
  },
  { key = "<leader>ds", fn = vim.diagnostic.setloclist, desc = "Diagnostic list" },
  {
    key = "<leader>ih",
    fn = function()
      local bufnr = vim.api.nvim_get_current_buf()
      local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
      vim.lsp.inlay_hint.enable(not enabled, { bufnr = bufnr })
    end,
    desc = "Toggle inlay hints"
  },
}

-- Store for use in LspAttach autocommand
_G.lsp_keymaps = lsp_keymaps

-- Setup keymaps on LSP attach
vim.api.nvim_create_autocmd("LspAttach", {
  desc = "Setup LSP keymaps",
  callback = function(args)
    local bufnr = args.buf
    for _, mapping in ipairs(lsp_keymaps) do
      vim.keymap.set("n", mapping.key, mapping.fn, { buffer = bufnr, desc = mapping.desc })
    end
  end,
})
