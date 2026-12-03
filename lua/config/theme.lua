-- 配色主题的公共逻辑：统一的 UI 微调 + 按需切换主题。
-- 放在 config/ 下不会被自动加载，只由 lua/plugins/colorschemes.lua 显式 require，
-- 这样每个主题不必各写一遍相同的高亮补丁。
local M = {}

-- 可用的 colorscheme 名 -> lazy.nvim 插件名；lazy 的主题要先加载才能 :colorscheme
M.plugins = {
  ["gruvbox-material"] = "gruvbox-material",
  ["ghostty-default-style-dark"] = "ghostty-default-style-dark.nvim",
  ["catppuccin"] = "catppuccin",
  ["catppuccin-mocha"] = "catppuccin",
  ["kanagawa"] = "kanagawa.nvim",
  ["kanagawa-dragon"] = "kanagawa.nvim",
  ["kanagawa-lotus"] = "kanagawa.nvim",
  ["gruvbox"] = "gruvbox.nvim",
  ["rose-pine"] = "rose-pine",
  ["rose-pine-dawn"] = "rose-pine",
  ["rose-pine-moon"] = "rose-pine",
  ["nightfox"] = "nightfox.nvim",
  ["carbonfox"] = "nightfox.nvim",
  ["duskfox"] = "nightfox.nvim",
  ["nordfox"] = "nightfox.nvim",
  ["nord"] = "nord.nvim",
}

-- 只调透明度、不碰颜色的组。
-- 注意：nvim_set_hl 未给出的属性会被清掉，所以这几个必须和主题已有的定义合并后再 set。
M.blend_only = { "CursorLine", "Visual" }

---@class ThemePalette 主题调色板，字段名与具体主题无关，由调用方从各自调色板取出
---@field fg string 正文前景
---@field bg string 正文背景（Neovide 半透明透出来的就是它）
---@field select string 浮起一层的背景：弹出菜单、选中行
---@field dim string 更暗的一层：markdown 代码块
---@field accent string 强调色：当前行号、Telescope 光标
---@field orange string Flash 当前位置
---@field red string Flash 其它匹配
---@field aqua string Flash 标签
---@field blue string 浮窗边框
---@field grey string 浮窗标题

---所有主题共用的高亮补丁
---@param c ThemePalette
---@return table<string, table>
function M.highlights(c)
  return {
    CursorLineNr = { fg = c.accent },
    TelescopeSelection = { bg = c.select },
    TelescopeSelectionCaret = { fg = c.accent, bg = c.select },
    TelescopePromptPrefix = { fg = c.accent },
    FlashCurrent = { bg = c.orange, fg = c.bg },
    FlashMatch = { bg = c.red, fg = c.bg },
    FlashLabel = { bg = c.aqua, fg = c.bg },
    RenderMarkdownCode = { bg = c.dim },
    Pmenu = { bg = c.select, fg = c.fg },
    -- Neovide：explorer 浮窗透出后面的模糊桌面，见 plugins/ui.lua 里 explorer 的 on_show
    NeovideExplorerNormal = { fg = c.fg, bg = c.bg, blend = 100 },
    NeovideExplorerBorder = { fg = c.blue, bg = c.bg, blend = 100 },
    NeovideExplorerTitle = { fg = c.grey, bg = c.bg, blend = 100 },
  }
end

---在 ColorScheme autocmd 里直接应用（此时主题色已经生效）
---@param c ThemePalette
function M.apply(c)
  for name, hl in pairs(M.highlights(c)) do
    vim.api.nvim_set_hl(0, name, hl)
  end
  for _, name in ipairs(M.blend_only) do
    local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
    hl.blend = 0
    vim.api.nvim_set_hl(0, name, hl)
  end
end

---在主题的 on_highlights_里应用（合并进主题的 highlight 表）
---@param highlights table<string, table> 插件传进来的高亮表
---@param c ThemePalette
function M.merge(highlights, c)
  for name, hl in pairs(M.highlights(c)) do
    highlights[name] = hl
  end
  for _, name in ipairs(M.blend_only) do
    highlights[name] = vim.tbl_extend("keep", { blend = 0 }, highlights[name] or {})
  end
end

---@param name string colorscheme 名
function M.set(name)
  local plugin = M.plugins[name]
  if plugin then
    -- lazy 的公开入口：将 plugin 加入 rtp 并跑它的 config（已加载时是 no-op）
    require("lazy").load({ plugins = { plugin } })
  end
  local ok, err = pcall(vim.cmd.colorscheme, name)
  if not ok then
    vim.notify(("无法加载配色 %s: %s"):format(name, err), vim.log.levels.WARN)
  end
end

---@param arg string
---@return string[]
function M.complete(arg)
  local seen, names = {}, {}
  for _, n in ipairs(vim.fn.getcompletion("", "color")) do
    seen[n] = true
    names[#names + 1] = n
  end
  for n in pairs(M.plugins) do
    if not seen[n] then
      names[#names + 1] = n
    end
  end
  table.sort(names)
  return vim.tbl_filter(function(n)
    return vim.startswith(n, arg)
  end, names)
end

---注册 :Colorscheme（绑定到 <leader>ut）
function M.register()
  vim.api.nvim_create_user_command("Colorscheme", function(opts)
    M.set(opts.args)
  end, {
    nargs = 1,
    desc = "切换配色主题（未加载的主题会先按需加载）",
    complete = M.complete,
  })
end

return M
