-- Conform (formatter) configuration
require("conform").setup({
  formatters_by_ft = {
    -- Python
    python = { "black" },
    
    -- JavaScript/TypeScript/React/Tailwind
    javascript = { "prettier" },
    typescript = { "prettier" },
    javascriptreact = { "prettier" },
    typescriptreact = { "prettier" },
    jsx = { "prettier" },
    tsx = { "prettier" },
    
    -- CSS/Tailwind
    css = { "prettier" },
    tailwindcss = { "prettier" },
    
    -- Other
    rust = { "rustfmt" },
    zig = { "zigfmt" },
    lua = { "stylua" },
    nu = { "nufmt" },
    yaml = { "yamlfix" },
    json = { "prettier" },
    markdown = { "prettier" },
  },
  format_on_save = {
    timeout_ms = 2000,
    lsp_fallback = true,
  },
})
