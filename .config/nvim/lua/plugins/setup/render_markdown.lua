-- Render Markdown configuration
require("render-markdown").setup({
  enabled = true,
  render_modes = { "n", "c", "t" },
  heading = {
    enabled = true,
    sign = true,
  },
  code = {
    enabled = true,
    sign = true,
    style = "full",
    border = "thin",
    language = true,
    language_icon = true,
    language_name = true,
    inline = true,
    inline_left = "",
    inline_right = "",
    inline_pad = 0,
    highlight_inline = "TokyonightCustomInlineCode",
    highlight_inline_left = "TokyonightCustomInlineCodeEdge",
    highlight_inline_right = "TokyonightCustomInlineCodeEdge",
  },
  bullet = {
    enabled = true,
  },
  checkbox = {
    enabled = true,
  },
  quote = {
    enabled = true,
  },
  link = {
    enabled = true,
  },
  pipe_table = {
    enabled = true,
  },
})
