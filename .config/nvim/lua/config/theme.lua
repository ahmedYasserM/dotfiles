-- Theme and colorscheme configuration
local bg = "#0F1117"

-- Set colorscheme
vim.cmd.colorscheme("tokyonight-night")

-- Apply background to base groups
local base_groups = {
  "Normal",
  "NormalNC",
  "SignColumn",
  "FoldColumn",
  "CursorLineNr",
  "EndOfBuffer",
  "MsgArea",
  "MsgSeparator",
  "StatusLine",
  "StatusLineNC",
  "TabLine",
  "TabLineFill",
  "NormalFloat",
  "FloatBorder",
  "Pmenu",
  "PmenuExtra",
  "PmenuSbar",
}

for _, group in ipairs(base_groups) do
  vim.api.nvim_set_hl(0, group, { bg = bg })
end

-- Blink Completion highlights
vim.api.nvim_set_hl(0, "BlinkCmpMenu", { bg = bg })
vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder", { bg = bg, fg = "#303548" })
vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { bg = bg, fg = "#FFFFFF" })
vim.api.nvim_set_hl(0, "BlinkCmpLabel", { bg = bg })
vim.api.nvim_set_hl(0, "BlinkCmpLabelMatch", { bg = bg, fg = "#89B4FA", bold = true })
vim.api.nvim_set_hl(0, "BlinkCmpKind", { bg = bg, fg = "#7F849C" })
vim.api.nvim_set_hl(0, "BlinkCmpDoc", { bg = bg, fg = "#CDD6F4" })
vim.api.nvim_set_hl(0, "BlinkCmpDocBorder", { bg = bg, fg = "#303548" })

-- Float window highlights
vim.api.nvim_set_hl(0, "NormalFloat", { bg = bg, fg = "#CDD6F4" })
vim.api.nvim_set_hl(0, "FloatBorder", { bg = bg, fg = "#3B4054" })

-- Render Markdown highlights
vim.api.nvim_set_hl(0, "RenderMarkdownCode", { bg = bg })
vim.api.nvim_set_hl(0, "RenderMarkdownCodeInfo", { bg = bg, fg = "#7F849C" })
vim.api.nvim_set_hl(0, "RenderMarkdownH1Bg", { bg = bg })
vim.api.nvim_set_hl(0, "RenderMarkdownH2Bg", { bg = bg })
vim.api.nvim_set_hl(0, "RenderMarkdownH3Bg", { bg = bg })

-- Telescope highlights
local function setup_telescope_highlights()
  local telescope_bg = "#13161E"
  local prompt_bg = "#151923"
  local selection_bg = "#1A1E29"
  local red = "#B66A75"
  local green = "#819B76"
  local blue = "#8299C2"
  local text = "#B9C1D8"
  local normal_fg = vim.api.nvim_get_hl(0, { name = "Normal", link = false }).fg or text

  local function set_bg(group, color)
    local highlight = vim.api.nvim_get_hl(0, { name = group, link = false })
    highlight.bg = color
    vim.api.nvim_set_hl(0, group, highlight)
  end

  for _, group in ipairs({ "Visual", "VisualNOS", "PmenuSel", "PmenuMatchSel", "BlinkCmpMenuSelection" }) do
    set_bg(group, selection_bg)
  end

  vim.api.nvim_set_hl(0, "Search", { fg = "#1a1b26", bg = "#e0af68" })
  vim.api.nvim_set_hl(0, "IncSearch", { fg = "#ffffff", bg = "#f7768e", bold = true, underline = true })
  vim.api.nvim_set_hl(0, "CurSearch", { fg = "#ffffff", bg = "#f7768e", bold = true, underline = true })

  vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = telescope_bg })
  vim.api.nvim_set_hl(0, "TelescopeResultsNormal", { bg = telescope_bg })
  vim.api.nvim_set_hl(0, "TelescopePreviewNormal", { bg = telescope_bg })
  vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = telescope_bg, bg = telescope_bg })
  vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { fg = telescope_bg, bg = telescope_bg })
  vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { fg = telescope_bg, bg = telescope_bg })
  vim.api.nvim_set_hl(0, "TelescopePromptBorder", { fg = prompt_bg, bg = prompt_bg })
  vim.api.nvim_set_hl(0, "TelescopePromptNormal", { fg = text, bg = prompt_bg })
  vim.api.nvim_set_hl(0, "TelescopePromptPrefix", { fg = red, bg = prompt_bg })
  vim.api.nvim_set_hl(0, "TelescopePromptTitle", { fg = telescope_bg, bg = red, bold = true })
  vim.api.nvim_set_hl(0, "TelescopePreviewTitle", { fg = telescope_bg, bg = green, bold = true })
  vim.api.nvim_set_hl(0, "TelescopeResultsTitle", { fg = telescope_bg, bg = telescope_bg })
  vim.api.nvim_set_hl(0, "TelescopeSelection", { fg = text, bg = selection_bg })
  vim.api.nvim_set_hl(0, "TelescopeSelectionCaret", { fg = red, bg = selection_bg })
  vim.api.nvim_set_hl(0, "TelescopeMatching", { fg = blue, bg = prompt_bg })
  vim.api.nvim_set_hl(0, "TelescopeResultsDiffAdd", { fg = green })
  vim.api.nvim_set_hl(0, "TelescopeResultsDiffChange", { fg = "#B29A69" })
  vim.api.nvim_set_hl(0, "TelescopeResultsDiffDelete", { fg = red })
end

-- Status line highlights
local function setup_statusline_highlights()
  local status_bg = bg
  vim.api.nvim_set_hl(0, "StatusLine", { fg = "#c0caf5", bg = status_bg })
  vim.api.nvim_set_hl(0, "StatusLineNC", { fg = "#565f89", bg = bg })
  vim.api.nvim_set_hl(0, "StatusLineBorder", { fg = "#262b3a", bg = bg })
  vim.api.nvim_set_hl(0, "StatusLineFile", { fg = "#c0caf5", bg = status_bg })
  vim.api.nvim_set_hl(0, "StatusLineFiletype", { fg = "#7dcfff", bg = status_bg })
  vim.api.nvim_set_hl(0, "StatusLineLocation", { fg = "#a9b1d6", bg = status_bg })
  vim.api.nvim_set_hl(0, "StatusLinePercent", { fg = "#7f89a8", bg = status_bg })
  vim.api.nvim_set_hl(0, "StatusLineModified", { fg = "#e0af68", bg = status_bg, bold = true })
  vim.api.nvim_set_hl(0, "StatusLineError", { fg = "#f7768e", bg = status_bg })
  vim.api.nvim_set_hl(0, "StatusLineWarning", { fg = "#e0af68", bg = status_bg })
  vim.api.nvim_set_hl(0, "StatusLineModeNormal", { fg = bg, bg = "#7aa2f7", bold = true })
  vim.api.nvim_set_hl(0, "StatusLineModeInsert", { fg = bg, bg = "#9ece6a", bold = true })
  vim.api.nvim_set_hl(0, "StatusLineModeVisual", { fg = bg, bg = "#bb9af7", bold = true })
  vim.api.nvim_set_hl(0, "StatusLineModeReplace", { fg = bg, bg = "#f7768e", bold = true })
  vim.api.nvim_set_hl(0, "StatusLineModeCommand", { fg = bg, bg = "#e0af68", bold = true })
  vim.api.nvim_set_hl(0, "StatusLineModeOther", { fg = bg, bg = "#7dcfff", bold = true })
end

-- Apply all highlights when colorscheme changes
vim.api.nvim_create_autocmd("ColorScheme", {
  desc = "Use the configured background across highlight groups",
  callback = function()
    for group in pairs(vim.api.nvim_get_hl(0, {})) do
      local highlight = vim.api.nvim_get_hl(0, { name = group, link = false })
      if highlight.bg ~= nil then
        highlight.bg = bg
        vim.api.nvim_set_hl(0, group, highlight)
      end
    end

    for _, group in ipairs({ "Normal", "NormalNC", "NormalSB" }) do
      local highlight = vim.api.nvim_get_hl(0, { name = group, link = false })
      highlight.bg = bg
      vim.api.nvim_set_hl(0, group, highlight)
    end

    setup_telescope_highlights()
    setup_statusline_highlights()
  end,
})

-- Apply highlights immediately
setup_telescope_highlights()
setup_statusline_highlights()
