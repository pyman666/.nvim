-- 启动页 header：用 loong 的默认盘龙 logo（require("loong.logo")），
-- 不再在配置里硬编码图案。配色由 SnacksDashboardHeader 负责。
-- 想要主题的金色 header，删掉下面 colorize_header 这一段即可。
local function colorize_header()
  vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { fg = "#ff5555", bold = true })
end
colorize_header()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("user_dashboard_header_color", { clear = true }),
  callback = colorize_header,
})

return {
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = require("loong.logo").snacks(),
        },
      },
    },
  },
}
