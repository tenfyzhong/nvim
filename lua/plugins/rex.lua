-- Seamless navigation between Neovim and rex panes.

return {
  "tenfyzhong/rex.nvim",
  cond = function()
    return ((vim.env.REX_SESSION and vim.env.REX_SESSION ~= "") or vim.env.TERM_PROGRAM == "rex")
  end,
  config = function()
    require("rex").setup({
      executable = vim.fn.executable("rex") == 1 and "rex"
        or "/Applications/Rex Beta.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex",
    })
  end,
  keys = {
    {
      "<C-h>",
      function()
        require("rex").move_left()
      end,
      mode = { "n", "t" },
      remap = false,
      silent = true,
      desc = "rex: go to left window",
    },
    {
      "<C-j>",
      function()
        require("rex").move_bottom()
      end,
      mode = { "n", "t" },
      remap = false,
      silent = true,
      desc = "rex: go to window below",
    },
    {
      "<C-k>",
      function()
        require("rex").move_top()
      end,
      mode = { "n", "t" },
      remap = false,
      silent = true,
      desc = "rex: go to window above",
    },
    {
      "<C-l>",
      function()
        require("rex").move_right()
      end,
      mode = { "n", "t" },
      remap = false,
      silent = true,
      desc = "rex: go to right window",
    },
  },
}
