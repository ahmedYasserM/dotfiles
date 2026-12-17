-- Rex pane navigation
-- This module provides seamless navigation between Neovim windows and Rex panes

local M = {}

local rex_directions = {
  h = "left",
  j = "down",
  k = "up",
  l = "right",
}

local rex_worker_script = vim.fn.stdpath("config") .. "/lua/keymaps/rex_worker.lua"
local rex_worker_job
local rex_worker_ready = false
local pending_rex_directions = {}

local function report_rex_error(message)
  vim.schedule(function()
    vim.notify(message, vim.log.levels.ERROR)
  end)
end

local function run_rex_focus(direction)
  local ok, err = pcall(vim.system, { "rex", "focus", direction }, { text = true }, function(result)
    if result.code ~= 0 then
      report_rex_error(result.stderr ~= "" and result.stderr or "Could not focus the Rex pane")
    end
  end)
  if not ok then
    report_rex_error(tostring(err))
  end
end

local function flush_rex_directions()
  while rex_worker_ready and #pending_rex_directions > 0 do
    local direction = table.remove(pending_rex_directions, 1)
    if vim.fn.chansend(rex_worker_job, direction .. "\n") <= 0 then
      run_rex_focus(direction)
    end
  end
end

function M.start_worker()
  if rex_worker_job and vim.fn.jobwait({ rex_worker_job }, 0)[1] == -1 then
    return
  end

  rex_worker_ready = false
  local job = vim.fn.jobstart({ "rex", "do", rex_worker_script }, {
    stdin = "pipe",
    on_stdout = function(_, data)
      for _, line in ipairs(data) do
        if line == "READY" then
          rex_worker_ready = true
          flush_rex_directions()
        end
      end
    end,
    on_stderr = function(_, data)
      local message = table.concat(data, "\n"):gsub("%s+$", "")
      if message ~= "" then
        report_rex_error(message)
      end
    end,
    on_exit = function()
      rex_worker_ready = false
      rex_worker_job = nil
      local pending = pending_rex_directions
      pending_rex_directions = {}
      for _, direction in ipairs(pending) do
        run_rex_focus(direction)
      end
    end,
  })

  if job <= 0 then
    report_rex_error("Could not start the Rex focus helper")
    return
  end
  rex_worker_job = job
end

local function focus_rex_pane(direction)
  if not rex_worker_job then
    M.start_worker()
  end

  if not rex_worker_job then
    run_rex_focus(direction)
    return
  end

  if rex_worker_job and rex_worker_ready
    and vim.fn.chansend(rex_worker_job, direction .. "\n") > 0 then
    return
  end

  pending_rex_directions[#pending_rex_directions + 1] = direction
end

-- Setup keymaps for Rex navigation
for key, direction in pairs(rex_directions) do
  local pane_key, pane_direction = key, direction
  vim.keymap.set("n", "<A-" .. pane_key .. ">", function()
    if vim.fn.winnr(pane_key) ~= vim.fn.winnr() then
      vim.cmd("wincmd " .. pane_key)
      return
    end

    focus_rex_pane(pane_direction)
  end, {
    silent = true,
    desc = "Navigate Neovim or Rex pane " .. pane_direction,
  })
end

return M
