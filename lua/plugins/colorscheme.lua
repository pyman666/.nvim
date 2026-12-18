return {
  {
    "pyman666/loong.nvim",
    -- dir = "~/Documents/Scripts/my-vim/loong.nvim",  -- 桩文件，本地开发调试时取消注释
    priority = 1000,
    lazy = false,
    config = function()
      -- loong.setup 会自动把配色应用成 loong（含变体），不用再 vim.cmd.colorscheme。
      require("loong").setup({})

      -- 一律走 :Loong 命令，主题自己负责重载和状态联动。
      local function cmd(...)
        for _, c in ipairs({ ... }) do
          vim.cmd("Loong " .. c)
        end
      end

      local function reset()
        require("loong.config").reset()
        require("loong").load({ variant = "default" })
        vim.notify("loong: 已恢復預設", vim.log.levels.INFO)
      end

      -- 边框是组合方案：盒线样式 + 框四角。选回框时若框被关过，顺手恢复闪现。
      local function frame(border, corner)
        cmd("border " .. border, "frame_corner " .. corner)
        if require("loong").opts().pane_frame_mode == "off" then
          cmd("pane_frame_mode flash")
        end
      end

      -- options 里的每一项：{ 键, 名称, :Loong 命令... }
      local menu = {
        { "r", "重載配色", run = function() cmd("reload") end },
        { "R", "恢復預設", run = reset },
        { "?", "當前配置", run = function() cmd("info") end },
        {
          "a",
          "配色",
          options = {
            { "s", "時辰", "accent shichen" },
            { "c", "朱砂", "accent cinnabar" },
          },
        },
        {
          "b",
          "邊框",
          options = {
            { "m", "回紋", function() frame("meander", "meander") end },
            { "r", "圓角矩形", function() frame("none", "round") end },
            { "s", "方角矩形", function() frame("none", "square") end },
            { "n", "不開啟", function() cmd("border none", "pane_frame_mode off") end },
          },
        },
        {
          "w",
          "邊線",
          options = {
            { "n", "無", "winborder none" },
            { "s", "單線", "winborder single" },
            { "d", "雙線", "winborder double" },
            { "r", "圓角", "winborder rounded" },
            { "o", "實心", "winborder solid" },
            { "h", "陰影", "winborder shadow" },
          },
        },
        {
          "m",
          "明暗",
          options = {
            { "d", "玄墨", "variant default" },
            { "b", "霜刃", "variant blade" },
            { "p", "宣紙", "variant paper" },
          },
        },
        {
          "f",
          "動畫",
          options = {
            { "f", "閃現", "pane_frame_mode flash" },
            { "a", "常駐", "pane_frame_mode always" },
            { "o", "關閉", "pane_frame_mode off" },
          },
        },
      }

      for _, item in ipairs(menu) do
        local prefix = "<leader>O" .. item[1]
        if item.run then
          vim.keymap.set("n", prefix, item.run, { desc = item[2] })
        else
          for _, opt in ipairs(item.options) do
            local action = opt[3]
            if type(action) ~= "function" then
              action = function() cmd(unpack(opt, 3)) end
            end
            vim.keymap.set("n", prefix .. opt[1], action, { desc = opt[2] })
          end
        end
      end

      local wk_ok, wk = pcall(require, "which-key")
      if wk_ok then
        local spec = { { "<leader>O", group = "龍紋" } }
        for _, item in ipairs(menu) do
          if item.options then
            spec[#spec + 1] = { "<leader>O" .. item[1], group = item[2] }
          end
        end
        wk.add(spec)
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
