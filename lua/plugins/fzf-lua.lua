return {
   "ibhagwan/fzf-lua",
   -- optional for icon support
   dependencies = { "nvim-tree/nvim-web-devicons" },
   lazy = false,
   -- or if using mini.icons/mini.nvim
   -- dependencies = { "nvim-mini/mini.icons" },
   opts = {
      fzf_opts = { ['--cycle'] = true, ['--exact'] = true },
      oldfiles = { include_current_session = true, },
      previewers = { syntax_limit_b = 1024 * 200, },
      debounce = 250,
      diagnostics = {
         multiline = true,
         winopts = {
            height = 0.95,
            width = 0.95,
            row = 0.5,
            col = 0.5,
            preview = { layout = "horizontal", horizontal = "left:60%" },
         },
      },
      grep = {
         -- skip files rg would otherwise open and scan one by one (slow under endpoint security); -j32 hides per-file latency
         -- one unquoted -g per extension: brace globs and quotes get mangled when fzf-lua runs rg via cmd.exe
         rg_opts = '--column --line-number --no-heading --color=always -j32 '
             .. '-g !*.png -g !*.jpg -g !*.jpeg -g !*.gif -g !*.ico -g !*.dll -g !*.exe -g !*.pdb '
             .. '--max-columns=4096 -e',
      },
   },
   keys = {
      {
         "<leader>,",
         "<cmd>FzfLua buffers sort_mru=true sort_lastused=true<cr>",
         desc = "Switch Buffer",
      },
      -- { "<leader>:",   "<cmd>FzfLua command_history<cr>",       desc = "Command History" },
      -- find
      {
         "<leader>fb",
         "<cmd>FzfLua buffers<cr>",
         desc = "Buffers",
      },
      { "<leader>fz",   "<cmd>FzfLua zoxide<cr>",                     desc = "Zoxide" },
      { "<leader>ff",   "<cmd>FzfLua files<cr>",                      desc = "Find Files (Root Dir)" },
      { "<leader>fr",   "<cmd>FzfLua oldfiles<cr>",                   desc = "Recent" },
      -- Grep
      { "<leader>fgr",  "<cmd>FzfLua grep resume=true<cr>",           desc = "Resumes previous grep" },
      { "<leader>fgG",  "<cmd>FzfLua grep_curbuf<cr>",                desc = "Grep current buffer" },
      { "<leader>fgg",  "<cmd>FzfLua live_grep<cr>",                  desc = "Grep files (live)" },
      { "<leader>fgx",  "<cmd>FzfLua grep no_esc=true<cr>",           desc = "Grep files (regex, prompt once)" },
      { "<leader>fgw",  "<cmd>FzfLua grep_cword<cr>",                desc = "Grep word under cursor" },
      { "<leader>fgW",  "<cmd>FzfLua grep_cWORD<cr>",                 desc = "Grep WORD under cursor" },
      { "<leader>fgv",  function() require("fzf-lua").grep_visual() end, mode = "x", desc = "Grep visual selection" },
      -- DAP
      { "<S-F4>b",      "<cmd>FzfLua dap_breakpoints<cr>",            desc = "DAP breakpoints" },
      { "<S-F4>c",      "<cmd>FzfLua dap_commands<cr>",               desc = "DAP commands" },
      { "<S-F4>g",      "<cmd>FzfLua dap_configurations<cr>",         desc = "DAP configurations" },
      { "<S-F4>v",      "<cmd>FzfLua dap_variables<cr>",              desc = "DAP variables" },
      -- git
      { "<leader>fvc",  "<cmd>FzfLua git_commits<CR>",                desc = "Commits" },
      { "<leader>fvs",  "<cmd>FzfLua git_status<CR>",                 desc = "Status" },
      { "<leader>fvf",  "<cmd>FzfLua git_files<CR>",                  desc = "Files" },
      -- search
      { '<leader>f"',   "<cmd>FzfLua registers<cr>",                  desc = "Registers" },
      { "<leader>fa",   "<cmd>FzfLua autocommands<cr>",               desc = "Auto Commands" },
      { "<leader>fc",   "<cmd>FzfLua command_history<cr>",            desc = "Command History" },
      { "<leader>fC",   "<cmd>FzfLua commands<cr>",                   desc = "Commands" },
      -- { "<leader>fh", "<cmd>FzfLua help_tags<cr>",                 desc = "Help Pages" },
      { "<leader>ft",   "<cmd>FzfLua tabs<cr>",                       desc = "Tabs" },
      { "<leader>fj",   "<cmd>FzfLua jumplist<cr>",                   desc = "Jumplist" },
      { "<leader>fl",   "<cmd>FzfLua loclist<cr>",                    desc = "Location List" },
      { "<leader>fm",   "<cmd>FzfLua marks<cr>",                      desc = "Jump to Mark" },
      { "<leader>fR",   "<cmd>FzfLua resume<cr>",                     desc = "Reopen last FzfLua window" },
      { "<leader>fq",   "<cmd>FzfLua quickfix<cr>",                   desc = "Quickfix List" },
      { "<leader>fhh",  "<cmd>FzfLua highlights<cr>",                 desc = "Search Highlight Groups" },
      { "<leader>fhk",  "<cmd>FzfLua keymaps<cr>",                    desc = "Key Maps" },
      { "<leader>fdg",  "<cmd>FzfLua lsp_document_diagnostics<cr>",   desc = "Document diagnostics" },
      { "<leader>fdG",  "<cmd>FzfLua lsp_workspace_diagnostics<cr>",  desc = "Workspace diagnostics" },
      { "<leader>fds",  "<cmd>FzfLua lsp_document_symbols<cr>",       desc = "Document symbols" },
      { "<leader>fdS",  "<cmd>FzfLua lsp_live_workspace_symbols<cr>", desc = "Workspace symbols" },
      { "<leader>fdr",  "<cmd>FzfLua lsp_references<cr>",             desc = "References" },
      { "<leader>fda",  "<cmd>FzfLua lsp_code_actions<cr>",           desc = "Code actions" },
      { "<leader>fdd",  "<cmd>FzfLua lsp_definitions<cr>",            desc = "Definitions" },
      { "<leader>fdD",  "<cmd>FzfLua lsp_declarations<cr>",           desc = "Declarations" },
   }
}
