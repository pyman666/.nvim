# oh-my-Neovim

<div align="center">
  <img src="https://github.com/user-attachments/assets/9aab0196-776d-4005-ae45-28e74f3d70ae" alt="loong 主题效果图" width="800" />
  <br /><br />
  <img src="https://github.com/user-attachments/assets/090abbce-0e4a-4c87-a3ca-0ba4f9717200" alt="agent-buffer 效果图" width="800" />
</div>

<div align="center">
  <img src="https://img.shields.io/badge/Neovim-0.13%2B-57A143?logo=neovim&logoColor=white" alt="Neovim" />
  <img src="https://img.shields.io/badge/LazyVim-%E2%9C%93-2C7BE5?logo=lua&logoColor=white" alt="LazyVim" />
  <img src="https://img.shields.io/badge/Lua-5.1-2C7BE5?logo=lua&logoColor=white" alt="Lua" />
</div>

Vim 相应配置：[.vimrc](https://github.com/pyman666/.config/blob/main/vim/.vimrc)

## 环境

- Neovim 0.13+
- LazyVim + lazy.nvim

## 自写插件

- AI Agent 插件：[pyman666/agent-buffer.nvim](https://github.com/pyman666/agent-buffer.nvim)
- 国风主题插件：[pyman666/loong.nvim](https://github.com/pyman666/loong.nvim)
- 自制文字追逐游戏：[pyman666/word-prey.nvim](https://github.com/pyman666/word-prey.nvim)
- 中文输入法自动切换：[pyman666/im-switch.nvim](https://github.com/pyman666/im-switch.nvim)

## 本机配置：`machine.lua`

`lua/config/machine.example.lua` 是模板，`machine.lua` 是本机值`。换机器后改 `machine.lua` 即可；删掉它重启会从模板重新生成。

模板里按 OS 分支提供本机值：

| 平台 | Python | winget | 输入法 |
| --- | --- | --- | --- |
| Windows | Anaconda python.exe 绝对路径 | winget 安装根目录 | `en` / `zh`（locale id） |
| macOS | 不用 | 不用 | `im-select` 路径 + ABC / 简体拼音 ID |

这些只是"值"，不分叉插件来源；插件代码本身是一套，运行时自己选后端。

## 从原 vimrc 迁移的功能

LazyVim 已自带的（lualine / gitsigns / ts-comments / nvim-lspconfig 等）不再重复安装。另外补了：

- `vim-sleuth`、`vim-easy-align`、`vim-bookmarks`、`vim-table-mode`（`<leader>ta`）
- `mini.surround` 替代 surround，原生 `gc` 替代 commentary
- 原 `<leader>tr`（NERDTree）改为 LazyVim 文件树 `<leader>fe`
- 关闭拼写检查（中文文档不再满屏红波浪线）
- 打开真实文件自动 `cd` 到 git 仓库根目录

