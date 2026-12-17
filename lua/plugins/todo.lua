-- Marks Todo comments
-- https://github.com/folke/todo-comments.nvim
return {
   "folke/todo-comments.nvim",
   event = { "BufReadPost", "BufNewFile" },
   cmd = { "TodoQuickFix", "TodoLocList", "TodoFzfLua" },
   opts = {},
}
