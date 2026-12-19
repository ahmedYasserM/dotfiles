-- Zig development: filetype options

-- conform.nvim handles formatting; disable zig.vim's own fmt-on-save
vim.g.zig_fmt_autosave = 0

vim.filetype.add({
  extension = { zon = "zig" },
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "zig",
  desc = "Zig buffer settings",
  callback = function(args)
    local buf = args.buf
    vim.bo[buf].expandtab = true
    vim.bo[buf].shiftwidth = 4
    vim.bo[buf].tabstop = 4
    vim.bo[buf].softtabstop = 4
    vim.bo[buf].commentstring = "// %s"

  end,
})
