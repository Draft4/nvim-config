-- Additional autocmds beyond LazyVim defaults

-- 设置 C / C++ 等语言缩进为 4 格空格
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("CCppIndent", { clear = true }),
  pattern = { "c", "cpp", "objc", "objcpp", "cuda" },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.expandtab = true
  end,
})
