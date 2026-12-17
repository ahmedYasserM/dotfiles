-- LSP handlers and diagnostics configuration

-- Rust analyzer special handling for unresolved macros
local rust_diagnostics = {}
local handle_diagnostics = vim.lsp.handlers["textDocument/diagnostic"]
local handle_published_diagnostics = vim.lsp.handlers["textDocument/publishDiagnostics"]

vim.lsp.handlers["textDocument/publishDiagnostics"] = function(err, params, ctx, config)
  if not err and params and params.diagnostics and #params.diagnostics == 0 then
    local namespace = vim.lsp.diagnostic.get_namespace(ctx.client_id)
    vim.diagnostic.reset(namespace, vim.uri_to_bufnr(params.uri))
    return
  end
  return handle_published_diagnostics(err, params, ctx, config)
end

vim.lsp.handlers["textDocument/diagnostic"] = function(err, result, ctx, config)
  local client = ctx and vim.lsp.get_client_by_id(ctx.client_id)
  local uri = ctx and ctx.params and ctx.params.textDocument and ctx.params.textDocument.uri
  if err or not result or not uri or not client or client.name ~= "rust_analyzer" then
    return handle_diagnostics(err, result, ctx, config)
  end

  local key = tostring(ctx.client_id) .. ":" .. uri
  local state = rust_diagnostics[key]
  if err or not result or not state or state.ready then
    return handle_diagnostics(err, result, ctx, config)
  end

  if result.kind ~= "full" then
    return handle_diagnostics(err, result, ctx, config)
  end

  local has_unresolved_macro = vim.iter(result.items or {}):any(function(diagnostic)
    return diagnostic.code == "unresolved-macro-call"
  end)
  if not has_unresolved_macro then
    state.latest = nil
    return handle_diagnostics(err, result, ctx, config)
  end

  state.latest = { err = err, result = vim.deepcopy(result), ctx = ctx, config = config }
  local immediate = vim.deepcopy(result)
  immediate.resultId = nil
  immediate.items = vim.tbl_filter(function(diagnostic)
    return diagnostic.code ~= "unresolved-macro-call"
  end, immediate.items)
  return handle_diagnostics(err, immediate, ctx, config)
end

-- Clean up rust diagnostics on LSP detach
vim.api.nvim_create_autocmd("LspDetach", {
  callback = function(args)
    if not args.data or not args.data.client_id then
      return
    end
    local key = tostring(args.data.client_id) .. ":" .. vim.uri_from_bufnr(args.buf)
    local state = rust_diagnostics[key]
    if state then
      if state.timer then
        state.timer:stop()
        state.timer:close()
      end
      rust_diagnostics[key] = nil
    end
  end,
})

-- Setup LSP autocommands on attach
local signature_help_group = vim.api.nvim_create_augroup("LspSignatureHelp", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
  desc = "Configure LSP features for the attached buffer",
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    -- Rust analyzer special handling
    if client and client.name == "rust_analyzer" then
      local uri = vim.uri_from_bufnr(bufnr)
      local key = tostring(client.id) .. ":" .. uri
      local state = { ready = false }
      rust_diagnostics[key] = state
      state.timer = vim.uv.new_timer()
      -- Delay (in ms) before showing unresolved macro errors
      -- Lower = faster feedback but might show incomplete diagnostics
      -- Higher = slower feedback but macro resolution is more complete
      -- 1000ms is a good balance; adjust if you prefer speed vs accuracy
      state.timer:start(1000, 0, function()
        state.timer:close()
        state.timer = nil
        state.ready = true
        vim.schedule(function()
          local latest = state.latest
          if latest then
            handle_diagnostics(latest.err, latest.result, latest.ctx, latest.config)
          end
        end)
      end)

      local namespace = vim.lsp.diagnostic.get_namespace(client.id)
      vim.api.nvim_buf_attach(bufnr, false, {
        on_lines = function(_, changed_buf)
          vim.schedule(function()
            if vim.api.nvim_buf_is_valid(changed_buf) then
              vim.diagnostic.reset(namespace, changed_buf)
            end
          end)
        end,
      })
    end

    -- Inlay hints
    if client and client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
    end

    -- Signature help
    if client and client:supports_method("textDocument/signatureHelp") then
      vim.api.nvim_clear_autocmds({ group = signature_help_group, buffer = bufnr })
      vim.api.nvim_create_autocmd("TextChangedI", {
        group = signature_help_group,
        buffer = bufnr,
        desc = "Show function signature while typing arguments",
        callback = function()
          local cursor = vim.api.nvim_win_get_cursor(0)
          local line = vim.api.nvim_buf_get_lines(bufnr, cursor[1] - 1, cursor[1], false)[1] or ""
          local before_cursor = line:sub(1, cursor[2])
          if before_cursor:match("%(%s*$") or before_cursor:match(",%s+$") then
            vim.lsp.buf.signature_help({
              border = "rounded",
              focus = false,
              max_height = 7,
              silent = true,
            })
          end
        end,
      })
    end
  end,
})
