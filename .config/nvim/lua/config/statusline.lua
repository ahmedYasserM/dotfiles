-- Winbar: colored filetype icon + file name, top right
_G.winbar_file = function()
  local winid = vim.g.statusline_winid
  if not winid or not vim.api.nvim_win_is_valid(winid) then
    winid = vim.api.nvim_get_current_win()
  end
  local bufnr = vim.api.nvim_win_get_buf(winid)
  local path = vim.api.nvim_buf_get_name(bufnr)
  if path == "" or vim.bo[bufnr].buftype ~= "" then
    return ""
  end
  local name = vim.fn.fnamemodify(path, ":t"):gsub("%%", "%%%%")
  local mod = vim.bo[bufnr].modified and " %#StatusLineModified#●%*" or ""
  local ok, icons = pcall(require, "mini.icons")
  if not ok then
    return "%=" .. name .. mod .. " "
  end
  local icon, hl = icons.get("file", path)
  return "%=%#" .. hl .. "#" .. icon .. " " .. name .. "%*" .. mod .. " "
end

-- Minimal statusline configuration
local modes = {
  n = { "NORMAL", "Normal" },
  i = { "INSERT", "Insert" },
  R = { "REPLACE", "Replace" },
  c = { "COMMAND", "Command" },
  v = { "VISUAL", "Visual" },
  V = { "V-LINE", "Visual" },
  ["\22"] = { "V-BLOCK", "Visual" },
  s = { "SELECT", "Visual" },
  S = { "S-LINE", "Visual" },
  ["\19"] = { "S-BLOCK", "Visual" },
  t = { "TERMINAL", "Other" },
}

_G.minimal_statusline = function()
  local winid = vim.g.statusline_winid
  if not winid or winid == 0 or not vim.api.nvim_win_is_valid(winid) then
    winid = vim.api.nvim_get_current_win()
  end
  local bufnr = vim.api.nvim_win_get_buf(winid)
  local mode = vim.api.nvim_get_mode().mode
  local mode_info = modes[mode]
    or (mode:sub(1, 1) == "i" and modes.i)
    or (mode:sub(1, 1) == "v" and modes.v)
    or (mode:sub(1, 1) == "R" and modes.R)
    or (mode:sub(1, 1) == "c" and modes.c)
    or { "NORMAL", "Normal" }

  local filename = vim.api.nvim_buf_get_name(bufnr)
  filename = filename == "" and "[No Name]" or vim.fn.fnamemodify(filename, ":~:.")
  filename = filename:gsub("%%", "%%%%")

  local left = "%#StatusLineMode" .. mode_info[2] .. "# " .. mode_info[1]
    .. " %#StatusLineFile# " .. filename
  if vim.bo[bufnr].modified then
    left = left .. "%#StatusLineModified# +"
  end
  left = left .. " "

  local errors, warnings = 0, 0
  for _, diagnostic in ipairs(vim.diagnostic.get(bufnr)) do
    if diagnostic.severity == vim.diagnostic.severity.ERROR then
      errors = errors + 1
    elseif diagnostic.severity == vim.diagnostic.severity.WARN then
      warnings = warnings + 1
    end
  end

  local right = {}
  if errors > 0 then
    right[#right + 1] = "%#StatusLineError# 󰅚 " .. errors .. " "
  end
  if warnings > 0 then
    right[#right + 1] = "%#StatusLineWarning# 󰀪 " .. warnings .. " "
  end
  if vim.bo[bufnr].filetype ~= "" then
    right[#right + 1] = "%#StatusLineFiletype# " .. vim.bo[bufnr].filetype .. " "
  end

  local cursor = vim.api.nvim_win_get_cursor(winid)
  local row = math.max(cursor[1], 1)
  right[#right + 1] = "%#StatusLineLocation# " .. row .. ":" .. (cursor[2] + 1) .. " "
  right[#right + 1] = "%#StatusLinePercent# "
    .. math.floor(row * 100 / math.max(vim.api.nvim_buf_line_count(bufnr), 1)) .. "%% "

  return left .. "%=" .. table.concat(right, "  ")
end

vim.o.winbar = "%!v:lua.winbar_file()"
vim.o.statusline = "%!v:lua.minimal_statusline()"
