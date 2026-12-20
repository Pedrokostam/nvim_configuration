local function stop_clients(clients)
  for _, c in ipairs(clients) do c:stop(true) end
  vim.wait(5000, function()
    return vim.iter(clients):all(function(c) return c:is_stopped() end)
  end, 50)
end

local function attach(bufnr, ft)
  if ft == "rust" then
    require("rustaceanvim.lsp").start(bufnr)
  else
    vim.api.nvim_buf_call(bufnr, function() vim.cmd("doautocmd FileType") end)
  end
end

local function toggle_hints()
  local bufnr = vim.api.nvim_get_current_buf()
  local on = not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
  vim.lsp.inlay_hint.enable(on, { bufnr = bufnr })
  vim.notify("Inlay hints " .. (on and "on" or "off") .. " (buffer)", vim.log.levels.INFO)
end

local function restart_lsp()
  local bufnr = vim.api.nvim_get_current_buf()
  local ft = vim.bo[bufnr].filetype
  local clients = vim.lsp.get_clients({ bufnr = bufnr })
  if #clients == 0 then
    vim.notify("No LSP client attached to this buffer", vim.log.levels.ERROR)
    return
  end
  -- rustaceanvim owns its client; its own restart waits for exit and reattaches
  if vim.iter(clients):any(function(c) return c.name == "rust-analyzer" end) then
    vim.cmd("RustAnalyzer restart")
    return
  end
  stop_clients(clients)
  attach(bufnr, ft)
  vim.notify("LSP restarted.", vim.log.levels.INFO)
end

local group = vim.api.nvim_create_augroup("LspHintsToggle", { clear = true })
vim.api.nvim_create_autocmd("LspAttach", {
  group = group,
  callback = function(args)
    vim.keymap.set('n', '<leader>lt', toggle_hints,
      { buffer = args.buf, silent = true, desc = "Toggle inlay hints" })
  end,
})
vim.api.nvim_create_autocmd("LspDetach", {
  group = group,
  callback = function(args)
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(args.buf) and #vim.lsp.get_clients({ bufnr = args.buf }) == 0 then
        pcall(vim.keymap.del, 'n', '<leader>lt', { buffer = args.buf })
      end
    end)
  end,
})
vim.keymap.set('n', '<leader>lR', restart_lsp, { silent = true, desc = "Restart LSP for buffer" })
