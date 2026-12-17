-- Status line
-- https://github.com/nvim-lualine/lualine.nvim
return {
   {
      'nvim-lualine/lualine.nvim',
      lazy = false,
      dependencies = { 'nvim-tree/nvim-web-devicons' },
      config = function(_, opts)
         require('lualine').setup {
            options = {
               icons_enabled = true,
               theme = 'jellybeans',
               component_separators = { left = '|', right = '|' },
               section_separators = { '' },
               disabled_filetypes = {
                  statusline = {},
                  winbar = {},
               },
               ignore_focus = {},
               always_divide_middle = true,
               always_show_tabline = false,
               globalstatus = false,
               refresh = {
                  statusline = 1000,
                  tabline = 1000,
                  winbar = 1000,
                  refresh_time = 50,
                  events = {
                     'WinEnter',
                     'BufEnter',
                     'BufWritePost',
                     'SessionLoadPost',
                     'FileChangedShellPost',
                     'VimResized',
                     'Filetype',
                     'CursorMoved',
                     'CursorMovedI',
                     'ModeChanged',
                  },
               }
            },
            sections = {
               lualine_a = { 'mode' },
               lualine_b = { 'branch',  },
               lualine_c = {
                  'filename',
                  {
                     require("lazy.status").updates,
                     cond = require("lazy.status").has_updates,
                     color = { fg = "#ff9e64" },
                  }
               },
               lualine_x = {
                  'searchcount',
                  'selectioncount',
                  {
                     function()
                        local names = {}
                        for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
                           names[#names + 1] = c.name
                        end
                        return #names > 0 and (" " .. table.concat(names, ",")) or "No LSP"
                     end,
                  },
                  {
                     function()
                        local buf = vim.api.nvim_get_current_buf()
                        if not vim.treesitter.highlighter.active[buf] then
                           return "No parser"
                        end
                        local ok, parser = pcall(vim.treesitter.get_parser, buf)
                        return ok and parser and ("󱏒 " .. parser:lang()) or "No parser"
                     end,
                  },
               },
               lualine_y = { { 'encoding', show_bomb = true }, 'fileformat', 'filetype' },
               lualine_z = { 'progress', 'location' }
            },
            inactive_sections = {
               lualine_a = {},
               lualine_b = {},
               lualine_c = { 'filename' },
               lualine_x = { 'location' },
               lualine_y = {},
               lualine_z = {}
            },
            tabline = {
               lualine_a = {
                  'tabs'
               },
            },
            winbar = {},
            inactive_winbar = {},
            extensions = {}
         }
      end,
   },


}
