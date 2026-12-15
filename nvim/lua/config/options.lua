-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Disable autoformat globally on save
vim.g.autoformat = false

-- Display legacy GBK encoding for Chinese characters
vim.opt.fileencodings = {
  "utf-8",
  "gbk",
}
