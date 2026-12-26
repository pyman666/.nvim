return {
  {
    "pyman666/loong.nvim",
    dir = "~/Documents/Scripts/my-vim/loong.nvim",  -- 桩文件，本地开发调试时取消注释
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
        vim.cmd.colorscheme("loong")
        vim.notify("loong: 已恢復預設", vim.log.levels.INFO)
      end

      -- options 里的每一项：{ 键, 名称, :Loong 命令... }
      -- 两件事互不联动，各占一组：
      --   w 邊線 = pane 之间的分割线（loong 的 border，走 fillchars 盒线）
      --   b 邊框 = 聚焦 pane 外那圈框的四角（frame_corner）
      -- 浮窗边框（winborder）不占键位：常看的 which-key / :Lazy 都写死了自己的
      -- border，不跟全局选项；需要时用 :Loong winborder <style>。
      local menu = {
        { "r", "重載配色", run = function() cmd("reload") end },
        { "R", "恢復預設", run = reset },
        { "?", "當前配置", run = function() cmd("info") end },
        {
          "o",
          "模式",
          options = {
            { "t", "整體", "mode theme" },
            { "c", "純配色", "mode colorscheme" },
            { "p", "純組件", "mode components" },
          },
        },
        {
          "c",
          "組件",
          options = {
            { "s", "印章", "seal" },
            { "c", "時辰", "clock" },
            { "l", "盤龍", "logo" },
          },
        },
        {
          "a",
          "配色",
          options = {
            { "s", "時辰", "accent shichen" },
            { "c", "朱砂", "accent cinnabar" },
          },
        },
        {
          "w",
          "邊線",
          options = {
            { "m", "回紋", "border meander" },
            { "l", "格柵", "border lattice" },
            { "i", "冰裂", "border ice" },
            { "g", "留白", "border gap" },
            { "n", "無", "border none" },
          },
        },
        {
          "b",
          "邊框",
          options = {
            { "m", "回紋角", "frame_corner meander" },
            { "r", "圓角", "frame_corner round" },
            { "s", "方角", "frame_corner square" },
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
