-- 桩文件：为 agent-buffer.nvim 集成测试临时接入（AGENTS.md 约定，测试完成后可移除）。
-- 本地加载本仓库插件，提供多 Agent profile 与 <leader>a 快捷键。
return {
  {
    dir = "C:/Users/hen5szh/Documents/Scripts/agent-buffer.nvim",
    name = "agent-buffer",
    lazy = false,
    config = function()
      require("agent-buffer").setup({
        profiles = {
          -- Windows：npm CLI 的 sh 脚本不能直接 jobstart（E903），用 .cmd 变体
          -- 恢复会话是各 Agent 自身参数，插件不解释：
          --   pi/claude/opencode 用 -c；codex 用 resume --last（子命令，不是 flag）
          pi      = { cmd = { "pi.cmd", "-c" } },
          claude  = { cmd = { "claude.cmd", "-c" } },
          opencode = { cmd = { "opencode.cmd", "-c" } },
          codex   = { cmd = { "codex.cmd", "resume", "--last" } },
        },
        default_profile = "pi",
        auto_insert = true,      -- 打开即进入 Terminal Mode，光标落在 Agent 输入框
        close_on_exit = true,    -- Agent 正常退出（如 /q）后关闭 Buffer 与窗口
      })

      -- <leader>a 前缀：动作(v/s/t/f) + agent(p/c/o/x)，三键，无裸 2 键所以无 timeout 延迟。
      local agents = {
        p = { profile = "pi",       name = "pi" },
        c = { profile = "claude",   name = "claude" },
        o = { profile = "opencode", name = "opencode" },
        x = { profile = "codex",    name = "codex" },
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
