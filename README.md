# oh-my-Neovim

从 [.vimrc](https://github.com/pyman666/.config/blob/main/vim/.vimrc) 迁移过来的 LazyVim 配置。

## 环境

- Neovim 0.12+
- LazyVim + lazy.nvim

## 自写插件

- 中文输入法自动切换：[pyman666/im-switch.nvim](https://github.com/pyman666/im-switch.nvim)
- CLI Agent 插件：[pyman666/agent-buffer.nvim](https://github.com/pyman666/agent-buffer.nvim)

## 迁移

```sh
git clone https://github.com/pyman666/.nvim.git ~/.config/nvim
nvim
```

首次启动会：

1. 从 `lua/config/machine.example.lua` 生成 `lua/config/machine.lua`（不进 git）
2. 安装 lazy.nvim / LazyVim 及插件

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

## 目录

```text
~/.config/nvim/
├── init.lua                    # 入口：生成并加载 machine.lua
└── lua/
    ├── config/
    │   ├── lazy.lua            # lazy.nvim / LazyVim bootstrap
    │   ├── machine.example.lua # 本机配置模板（进 git）
    │   ├── machine.lua         # 本机值（不进 git）
    │   ├── options.lua         # 原 vimrc 选项 + winget PATH 探测
    │   ├── keymaps.lua         # 原 vimrc 键位
    │   └── autocmds.lua        # 关拼写、自动 cd 到 git root
    └── plugins/
        └── user.lua            # 迁移的插件 + 输入法插件（统一来源）
```
