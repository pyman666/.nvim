return {
  {
    "pyman666/loong.nvim",
    -- dir = "~/Documents/Scripts/my-vim/loong.nvim",  -- 桩文件，本地开发调试时取消注释
    priority = 1000,
    lazy = false,
    config = function()
      -- loong.setup 会自动把配色应用成 loong（含变体），不用再 vim.cmd.colorscheme。
      require("loong").setup({})

      local function cycle(key, values)
        local cur = require("loong").opts()[key]
        local idx = 1
        for i, v in ipairs(values) do
          if v == cur then
            idx = i
            break
          end
        end
        local nextv = values[(idx % #values) + 1]
        vim.cmd(("Loong %s %s"):format(key, nextv))
      end

      local maps = {
        { "b", function() cycle("border", { "meander", "lattice", "gap", "none" }) end, "Toggle Loong Border" },
        { "f", function() cycle("frame_corner", { "meander", "round" }) end, "Toggle Loong Frame Corner" },
        { "w", function() cycle("winborder", { "double", "rounded", "single", "solid", "shadow", "none" }) end, "Toggle Loong Winborder" },
        { "a", function() cycle("accent", { "shichen", "cinnabar" }) end, "Toggle Loong Accent" },
        { "v", function() cycle("variant", { "default", "blade", "paper" }) end, "Toggle Loong Variant" },
        { "t", function() vim.cmd("Loong transparent") end, "Toggle Loong Transparent" },
        { "p", function() vim.cmd("Loong pane_frame") end, "Toggle Loong Pane Frame" },
        { "d", function() vim.cmd("Loong dim_inactive") end, "Toggle Loong Dim Inactive" },
        { "r", function() vim.cmd("Loong reload") end, "Reload Loong" },
        { "i", function() vim.cmd("Loong info") end, "Loong Info" },
      }

      for _, m in ipairs(maps) do
        vim.keymap.set("n", "<leader>uO" .. m[1], m[2], { desc = m[3] })
      end

      local wk_ok, wk = pcall(require, "which-key")
      if wk_ok then
        wk.add({ { "<leader>uO", group = "loong" } })
      end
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
