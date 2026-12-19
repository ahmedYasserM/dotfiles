-- GitHub Copilot keybindings
-- Accept suggestion with Alt-;
vim.keymap.set("i", "<M-;>", function()
  if require("copilot.suggestion").is_visible() then
    require("copilot.suggestion").accept()
  end
end, { desc = "Accept Copilot suggestion" })

-- Accept next word
vim.keymap.set("i", "<M-]>", function()
  if require("copilot.suggestion").is_visible() then
    require("copilot.suggestion").next()
  end
end, { desc = "Next Copilot suggestion" })

-- Accept previous suggestion
vim.keymap.set("i", "<M-[>", function()
  if require("copilot.suggestion").is_visible() then
    require("copilot.suggestion").prev()
  end
end, { desc = "Previous Copilot suggestion" })

-- Dismiss suggestion
vim.keymap.set("i", "<C-]>", function()
  if require("copilot.suggestion").is_visible() then
    require("copilot.suggestion").dismiss()
  end
end, { desc = "Dismiss Copilot suggestion" })

-- Toggle Copilot
vim.keymap.set("n", "<leader>cc", function()
  require("copilot.suggestion").toggle_auto_trigger()
end, { desc = "Toggle Copilot" })

-- Open Copilot panel
vim.keymap.set("n", "<leader>cp", "<cmd>Copilot panel<cr>", { desc = "Copilot panel" })

-- Copilot auth
vim.keymap.set("n", "<leader>ca", "<cmd>Copilot auth<cr>", { desc = "Copilot auth" })
