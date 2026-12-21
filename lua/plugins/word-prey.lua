-- word-prey.nvim：文档里的追字游戏。
return {
  {
    "pyman666/word-prey.nvim",
    dir = "~/Documents/Scripts/my-vim/word-prey.nvim",  -- 桩文件，本地开发调试时取消注释
    lazy = false,
    config = function()
      require("word-prey").setup({})

      -- 桩文件专用快捷键，不进插件本体。
      vim.keymap.set("n", "<leader>Ps", "<Plug>(prey-start)", { remap = true, desc = "prey: start" })
      vim.keymap.set("n", "<leader>Ph", "<Plug>(prey-hide)", { remap = true, desc = "prey: hide" })
      vim.keymap.set("n", "<leader>Pt", "<Plug>(prey-stop)", { remap = true, desc = "prey: stop" })

      local ok, wk = pcall(require, "which-key")
      if ok then
        wk.add({ { "<leader>P", group = "prey" } })
      end
    end,
  },
}
