-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- enable soft line wrap
vim.opt.wrap = true

-- spell check language
vim.opt.spelllang = {}

local function configure_neovide()
  if not vim.g.neovide then
    return
  end

  vim.o.background = "dark"
  vim.o.guifont = "Maple Mono Normal NF CN:h15"

  vim.g.neovide_cursor_animation_length = 0.32
  vim.g.neovide_cursor_trail_size = 0.9
  vim.g.neovide_cursor_antialiasing = true
  vim.g.neovide_cursor_animation_in_insert_mode = true

  vim.g.neovide_padding_top = 0
  vim.g.neovide_padding_bottom = 0
  vim.g.neovide_padding_left = 0
  vim.g.neovide_padding_right = 12

  vim.g.neovide_opacity = 0.85
  -- 保留窗口不透明度，浮窗才能按自己的 blend 透出背景
  vim.g.neovide_normal_opacity = 0.9
  vim.g.neovide_window_blurred = true
  vim.g.neovide_floating_blur = true

  vim.g.neovide_hide_mouse_when_typing = true
  vim.g.neovide_confirm_quit = true
  vim.g.neovide_remember_window_size = true
  vim.g.neovide_highlight_matching_pair = true
  vim.g.neovide_proxy_icon = true
end

-- 本地启动时 g:neovide 已经就绪；远程 headless nvim 是 Neovide 后 attach，补一次
configure_neovide()
vim.api.nvim_create_autocmd("UIEnter", {
  group = vim.api.nvim_create_augroup("NeovideOptions", { clear = true }),
  callback = function()
    vim.schedule(configure_neovide)
  end,
})
