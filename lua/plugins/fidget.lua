-- Show notifications and LSP progress messages
-- https://github.com/j-hui/fidget.nvim
-- TODO: replace with Neovim's built-in ui2 (require('vim._core.ui2').enable(), experimental in 0.13)
-- once it is stable; LSP progress then comes from nvim_echo(kind = "progress") messages.
return {
  "j-hui/fidget.nvim",
  event = "LspAttach",
  opts = {
    -- options
  },
}
