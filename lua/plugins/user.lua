-- 从 ~/.vimrc 迁移的插件；LazyVim 已自带 lualine/gitsigns/ts-comments/nvim-lspconfig 等，
-- 不再重复装 airline/gitgutter/commentary/lsp。
-- surround / 注释也已改用 LazyVim 官方方案（mini.surround / 原生 gc），见 lazy.lua。
--
-- 输入法切换：Windows / macOS 一套配置，后端选择全在插件内部。
--   Windows -> Lua FFI 直接调 PostMessageW（进程内瞬发，免 Python）
--   macOS   -> im-select + TISSelectInputSource
-- 由 lazy.nvim 按标准方式安装；machine.lua 里的本机值透传给 setup。
-- en/zh 注意：这里传的是「实际输入法标识」，不是别名——
--   Windows 填 locale id（1033=US Keyboard / 2052=微软拼音），
--   macOS 填 input source id（com.apple.keylayout.ABC / ...ITABC）。
--   不传则用插件内置默认值（Windows 1033/2052，macOS ABC/ITABC）。
local im_switch = {
  "pyman666/im-switch.nvim",
  lazy = false,
  config = function()
    local opts = {}
    if vim.g.machine_im_select and vim.g.machine_im_select ~= "" then
      opts.im_select = vim.g.machine_im_select
    end
    if vim.g.machine_im_en and vim.g.machine_im_en ~= "" then
      opts.en = vim.g.machine_im_en
    end
    if vim.g.machine_im_zh and vim.g.machine_im_zh ~= "" then
      opts.zh = vim.g.machine_im_zh
    end
    require("im-switch").setup(opts)
  end,
}

return {
  im_switch,
  {
    "tpope/vim-sleuth",
    event = "VeryLazy",
    desc = "打开文件自动检测缩进",
  },
  {
    "junegunn/vim-easy-align",
    keys = {
      { "ga", "<Plug>(EasyAlign)", mode = { "n", "x" }, remap = true, desc = "EasyAlign" },
    },
  },
  {
    "MattesGroeger/vim-bookmarks",
    event = "VeryLazy",
    desc = "书签（插件默认键）",
  },
  {
    -- 关掉 flash 对 f/F/t/T/;/, 的增强，恢复原生 df/t 语义。
    -- 否则 `fv` 后按 `df` 会被 flash 当成“重复 f 跳到下一个 v”，
    -- 直接把 df- 想删的字符删过头。
    "folke/flash.nvim",
    opts = {
      modes = {
        char = { enabled = false },
      },
    },
  },
}
