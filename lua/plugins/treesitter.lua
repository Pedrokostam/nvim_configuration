-- Syntax parsing and colorizing
-- https://github.com/nvim-treesitter/nvim-treesitter
return {
   {
   "nvim-treesitter/nvim-treesitter",
   version = false,
   lazy = false,
   -- event = "BufRead",
   branch = "main",
   build = ":TSUpdate",
   ---@class TSConfig
   opts = {
      ensure_installed = {
         "bash",
         "c",
         "cpp",
         "diff",
         "c_sharp",
         "css",
         "go",
         "html",
         "javascript",
         "typescript",
         "tsx",
         "java",
         "sql",
         "dockerfile",
         "json",
         "lua",
         "luadoc",
         "luap",
         "vim",
         "markdown",
         "markdown_inline",
         "vimdoc",
         "toml",
         "python",
         "rust",
         "query",
         "regex",
         "powershell",
         "xml",
         "yaml"
      },
   },
   config = function(_, opts)
      local ts = require("nvim-treesitter")
      local wanted = {}
      for _, p in ipairs(opts.ensure_installed) do
         wanted[p] = true
      end

      local function start(buf, lang)
         if vim.api.nvim_buf_is_valid(buf) and vim.treesitter.language.add(lang) then
            vim.treesitter.start(buf, lang)
         end
      end

      local function start_loaded(lang)
         for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            if vim.api.nvim_buf_is_loaded(buf) and vim.treesitter.language.get_lang(vim.bo[buf].filetype) == lang then
               start(buf, lang)
            end
         end
      end

      local installed = {}
      for _, p in ipairs(require("nvim-treesitter.config").get_installed("parsers")) do
         installed[p] = true
      end
      local missing = vim.tbl_filter(function(p) return not installed[p] end, opts.ensure_installed)
      if #missing > 0 then
         ts.install(missing):await(function()
            vim.schedule(function()
               for _, lang in ipairs(missing) do
                  start_loaded(lang)
               end
            end)
         end)
      end

      vim.api.nvim_create_autocmd("FileType", {
         callback = function(event)
            local lang = vim.treesitter.language.get_lang(event.match)
            if not lang or not require("nvim-treesitter.parsers")[lang] then
               return
            end
            if vim.treesitter.language.add(lang) then
               vim.treesitter.start(event.buf, lang)
            elseif not wanted[lang] then
               ts.install({ lang }):await(function()
                  vim.schedule(function() start(event.buf, lang) end)
               end)
            end
         end,
      })
   end,
   },
   {
      "nvim-treesitter/nvim-treesitter-context",
      event = "BufRead",
      dependencies = { "nvim-treesitter/nvim-treesitter" },
      opts = {
         multiwindow = true,
      },
   },
   {
      "nvim-treesitter/nvim-treesitter-textobjects",
      branch = "main",
      keys = {
         {
            "af",
            function()
               require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
            end,
            desc = "Select outer function",
            mode = { "x", "o" },
         },
         {
            "if",
            function()
               require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
            end,
            desc = "Select inner function",
            mode = { "x", "o" },
         },
         {
            "ac",
            function()
               require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
            end,
            desc = "Select outer class",
            mode = { "x", "o" },
         },
         {
            "ic",
            function()
               require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
            end,
            desc = "Select inner class",
            mode = { "x", "o" },
         },
         {
            "as",
            function()
               require("nvim-treesitter-textobjects.select").select_textobject("@local.scope", "locals")
            end,
            desc = "Select local scope",
            mode = { "x", "o" },
         },
      },
      ---@module "nvim-treesitter-textobjects"
      opts = { multiwindow = true },
   }
}
