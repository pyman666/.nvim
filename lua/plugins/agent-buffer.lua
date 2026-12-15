-- agent-buffer.nvim：原生 Terminal Buffer 跑 CLI Agent（多 Agent profile + <leader>a 快捷键）。
-- 正式安装（GitHub pyman666/agent-buffer.nvim），不走本地 dir 桩文件；
-- 本地开发 repo 在 ~/Documents/Scripts/agent-buffer.nvim（与插件本身两回事）。
return {
  {
    "pyman666/agent-buffer.nvim",
    -- dir = "~/Documents/Scripts/my-vim/agent-buffer.nvim",  -- 桩文件，本地开发调试时取消注释
    lazy = false,
    config = function()
      -- 不覆盖 profiles：用插件内置 profile（默认开新会话，不带会话恢复 flag）。
      -- 之前为了「恢复上次会话」给 pi/claude/opencode 加了 -c、codex 加了 resume --last，
      -- 但恢复 flag 在「该目录从没跑过此 Agent」时会直接报 "no conversation found to
      -- continue" 并以非零码退出，只剩一个空 buffer（bug 根因）。要恢复历史会话，
      -- 在 Agent 内手动 /resume 即可，插件不解释 Agent 的会话参数。
      require("agent-buffer").setup({
        default_profile = "pi",
        auto_insert = true,      -- 打开即进入 Terminal Mode，光标落在 Agent 输入框
        close_on_exit = true,    -- Agent 正常退出（如 /q）后关闭 Buffer 与窗口
      })

      -- <leader>a 前缀：动作(v/s/t/f) + agent(p/c/o/x/g)，三键，无裸 2 键所以无 timeout 延迟。
      local agents = {
        p = { profile = "pi",       name = "pi" },
        c = { profile = "claude",   name = "claude" },
        o = { profile = "opencode", name = "opencode" },
        x = { profile = "codex",    name = "codex" },
        g = { profile = "copilot",  name = "copilot" },
      }

      -- :tab 开新 tab 不会带上 snacks explorer（tab-scoped 悬浮窗）。
      -- 只在「切走前树就开着」时才在新 tab 重新拉起；本来没开就不开。
      -- picker:show() 会抢焦点，show 完必须把光标还给 agent window。
      local function open_tab(profile)
        local was_open, cwd = false, nil
        pcall(function()
          local p = Snacks.picker.get({ source = "explorer" })[1]
          if p then
            was_open = true
            cwd = p:cwd()
          end
        end)
        vim.cmd("tab AgentBuffer " .. profile)
        local agent_win = vim.api.nvim_get_current_win()
        if was_open then
          vim.defer_fn(function()
            pcall(function()
              local picker = Snacks.explorer(cwd and { cwd = cwd } or nil)
              if picker and picker.show then picker:show() end
            end)
            pcall(vim.api.nvim_set_current_win, agent_win)
          end, 80)
        end
      end

      local actions = {
        v = { desc = "vertical split", open = function(prof) vim.cmd("vertical AgentBuffer " .. prof) end },
        s = { desc = "horizontal split", open = function(prof) vim.cmd("horizontal AgentBuffer " .. prof) end },
        t = { desc = "new tab", open = open_tab },
        f = { desc = "current file", open = function(prof)
          require("agent-buffer").open_current_file({ profile = prof })
        end },
      }

      for akey, action in pairs(actions) do
        for gkey, agent in pairs(agents) do
          vim.keymap.set("n", "<leader>a" .. akey .. gkey, function()
            action.open(agent.profile)
          end, { desc = agent.name })  -- 叶子只标 agent 名，动作由上层 group 标
        end
      end

      -- 给 which-key 注册分组名：`<leader>a` 和各动作层（否则动作层显示 "+4 keymap"）
      local wk_ok, wk = pcall(require, "which-key")
      if wk_ok then
        local spec = { { "<leader>a", group = "agent" } }
        for akey, action in pairs(actions) do
          table.insert(spec, { "<leader>a" .. akey, group = action.desc })
        end
        wk.add(spec)
      end
    end,
  },
}
