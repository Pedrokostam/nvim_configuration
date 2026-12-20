return {
   'mrcjkb/rustaceanvim',
   version = '^7', -- Recommended
   lazy = false,   -- This plugin is already lazy
   dependencies = {
      "nvim-lua/plenary.nvim",
   },
   opts = {
      dap = {
         configuration = {
            name = "Debug",
            type = "codelldb",
            request = "launch",
            program = function()
               return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/target/debug/', 'file')
            end,
            cwd = '${workspaceFolder}',
            stopOnEntry = false,
            initCommands = {
               'command script import "' ..
               vim.fn.stdpath("data") .. '/resources/rust_prettifier_for_lldb.py"',
            },
         },
      },
      server = {
         on_attach = function(_, bufnr)
            vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
         end,
         default_settings = {
            ["rust-analyzer"] = {
               cargo = {
                  features = "all",
               },
               cachePriming = { enable = false },
            },
         },
      },
   },
   config = function(_, opts)
      vim.g.rustaceanvim = opts
   end,
}
