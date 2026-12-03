-- 配色主题的公共高亮补丁。
-- 放在 config/ 下不会被自动加载，只由 lua/plugins/colorschemes.lua 显式 require，
-- 这样每个主题不必各写一遍相同的高亮微调。
local M = {}

-- 只调透明度、不碰颜色的组。
-- 注意：nvim_set_hl 未给出的属性会被清掉，所以这几个必须和主题已有的定义合并后再 set。
M.blend_only = { "CursorLine", "Visual" }

---@class ThemePalette 主题调色板，字段名与具体主题无关，由调用方从各自调色板取出
---@field fg string 正文前景
---@field bg string 正文背景（Neovide 半透明透出来的就是它）
---@field select string 浮起一层的背景：弹出菜单、选中行
---@field accent string 强调色：当前行号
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
    FlashCurrent = { bg = c.orange, fg = c.bg },
    FlashMatch = { bg = c.red, fg = c.bg },
    FlashLabel = { bg = c.aqua, fg = c.bg },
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

---在主题的 on_highlights 里应用（合并进主题的 highlight 表）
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

return M
