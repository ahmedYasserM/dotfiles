-- Autocommands for various features

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Treesitter highlighting
vim.api.nvim_create_autocmd("FileType", {
  desc = "Enable native treesitter highlighting and indentation",
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

-- Markdown-specific autocommands
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.keymap.set("i", "*", function()
      return "**<Left>"
    end, {
      buffer = true,
      expr = true,
      desc = "Insert Markdown bold markers",
    })
  end,
})

-- LSP inlay hints background color (after colorscheme loads)
vim.api.nvim_create_autocmd("ColorScheme", {
  desc = "Use the configured background for inlay hints",
  callback = function()
    for _, group in ipairs({ "LspInlayHint" }) do
      local highlights = vim.api.nvim_get_hl(0, { name = group, link = false })
      highlights.bg = "#0F1117"
      vim.api.nvim_set_hl(0, group, highlights)
    end
  end,
})

-- Render markdown highlights setup (runs on colorscheme change)
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "tokyonight*",
  callback = function()
    local red = vim.api.nvim_get_hl(0, { name = "DiagnosticError" }) or {}
    local green = vim.api.nvim_get_hl(0, { name = "DiagnosticOk" }) or {}
    local blue = vim.api.nvim_get_hl(0, { name = "DiagnosticInfo" }) or {}

    -- Bold, Italic Text -> Green
    vim.api.nvim_set_hl(0, "@markup.strong", { fg = "#7aa2f7", bold = true })
    vim.api.nvim_set_hl(0, "@markup.italic", { fg = "#7aa2f7", italic = true, bold = true })

    -- Inline Code Center -> Blue text with a sleek dark theme capsule background
    vim.api.nvim_set_hl(0, "TokyonightCustomInlineCode", {
      bg = "#0F1117",
      fg = blue.fg or "#7dcfff"
    })
    -- Inline Code Edges -> Seamlessly masks the container background layer
    vim.api.nvim_set_hl(0, "TokyonightCustomInlineCodeEdge", {
      fg = "#0F1117",
      bg = "#0F1117"
    })
  end
})
