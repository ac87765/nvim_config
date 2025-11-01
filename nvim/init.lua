
require("config.keymap")
vim.lsp.enable('clangd')
require("config.lazy")

vim.diagnostic.config({
  virtual_text = { prefix = "●", source = "if_many" }, -- 行内小圆点 + 来源
  signs = true,                   -- 左侧 gutter 图标
  underline = true,               -- 波浪/下划线
  update_in_insert = false,       -- 插入态不刷，避免闪
  severity_sort = true,
  float = { border = "rounded", source = "always" }, -- 悬浮窗样式
})
