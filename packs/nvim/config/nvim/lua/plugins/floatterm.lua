return {
  {
    "voldikss/vim-floaterm",
    lazy = true,
    cmd = { "FloatermNew", "FloatermToggle", "FloatermNext", "FloatermPrev" },
    keys = {
      { "<F11>", "<cmd>FloatermToggle<cr>", desc = "Toggle Floaterm" },
      { "<F9>", "<cmd>FloatermNew<cr>", desc = "New Floaterm" },
    },
    config = function()
      vim.g.floaterm_wintype = "float"
      vim.g.floaterm_height = 0.8
      vim.g.floaterm_width = 0.9
      vim.g.floaterm_autoclose = 1
      vim.g.floaterm_borderchars = "─│─│╭╮╯╰"
    end,
  },
}
