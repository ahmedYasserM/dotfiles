-- Mini.nvim modules configuration

-- Mini Icons
require("mini.icons").setup()

-- Mini Pairs (auto-closing brackets)
require("mini.pairs").setup()

-- Mini AI (text objects)
local mini_ai = require("mini.ai")
mini_ai.setup({
  custom_textobjects = {
    f = mini_ai.gen_spec.treesitter({
      a = "@function.outer",
      i = "@function.inner",
    }),
  },
})
