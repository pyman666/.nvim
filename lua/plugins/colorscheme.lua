return {
  {
    "pyman666/loong.nvim",
    dir = "~/Documents/Scripts/my-vim/loong.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      -- loong.setup 会自动把配色应用成 loong（含变体），不用再 vim.cmd.colorscheme。
      require("loong").setup({})
    end,
  },
  -- 想换回 everforest：注释掉上面的 loong 块，取消下面注释
  -- {
  --   "sainnhe/everforest",
  --   priority = 1000,
  --   lazy = false,
  --   init = function()
  --     vim.g.everforest_background = "medium"
  --     vim.g.everforest_better_diffs = 1
  --     vim.g.everforest_transparent_background = 0
  --   end,
  --   config = function()
  --     vim.cmd.colorscheme("everforest")
  --   end,
  -- },
}
