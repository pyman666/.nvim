-- LazyVim 自带 blink.cmp，这里只调整按键链，不重复安装。
-- 默认 preset="enter"：Enter 接受补全，Tab 只做 snippet / AI / fallback。
-- Tab 采用 snippet 优先：snippet 占位符激活时先跳占位符（保持旧行为）；
-- 只有 snippet 不活动且补全菜单可见时才接受补全。Enter 保持原样。
-- 菜单不可见时仍按原链走 snippet 跳转、AI 接受、最后 fallback（插入 Tab/缩进）。
return {
  "blink.cmp",
  opts = {
    keymap = {
      ["<Tab>"] = {
        function(cmp)
          -- snippet 还活着时返回 nil，交给下一条命令跳占位符。
          if cmp.snippet_active() then
            return
          end
          return cmp.select_and_accept()
        end,
        function()
          return LazyVim.cmp.map({ "snippet_forward", "ai_nes", "ai_accept" })()
        end,
        "fallback",
      },
    },
  },
}
