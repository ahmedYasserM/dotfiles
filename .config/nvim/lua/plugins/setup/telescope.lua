-- Telescope configuration
local has_telescope, telescope = pcall(require, "telescope")
if not has_telescope then return end

local actions = require("telescope.actions")

telescope.setup({
  defaults = {
    prompt_prefix = "   ",
    selection_caret = " ",
    entry_prefix = " ",
    sorting_strategy = "ascending",
    layout_config = {
      horizontal = {
        prompt_position = "top",
        preview_width = 0.55,
      },
      width = 0.87,
      height = 0.80,
    },
    mappings = {
      -- Normal mode mappings
      n = {
        ["q"] = actions.close,
        ["<M-j>"] = actions.move_selection_next,
        ["<M-k>"] = actions.move_selection_previous,
      },
      -- Insert mode mappings
      i = {
        ["<M-j>"] = actions.move_selection_next,
        ["<M-k>"] = actions.move_selection_previous,
      },
    },
  },
  pickers = {
    buffers = {
      mappings = {
        n = {
          ["dd"] = actions.delete_buffer,
        },
      },
    },
  },
})
