-- 配色主题：gruvbox-material 为默认主题，其余 lazy，用 LazyVim 自带 <leader>uC 切换。
-- 公共的高亮补丁集中在 lua/config/theme.lua。
local theme = require("config.theme")

return {
  {
    "sainnhe/gruvbox-material",
    lazy = false,
    priority = 1000,
    init = function()
      vim.o.background = "dark"
      vim.g.gruvbox_material_background = "medium"
      vim.g.gruvbox_material_foreground = "material"
      -- 默认是 bright（浮窗比正文亮），blend 让浮窗跟正文同色，配合 Neovide 透明度看得到后面
      vim.g.gruvbox_material_float_style = "blend"

      vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("GruvboxMaterialHighlights", { clear = true }),
        pattern = "gruvbox-material",
        callback = function()
          local p = vim.fn["gruvbox_material#get_palette"](
            vim.g.gruvbox_material_background,
            vim.g.gruvbox_material_foreground,
            vim.g.gruvbox_material_colors_override or vim.empty_dict()
          )
          theme.apply({
            fg = p.fg0[1],
            bg = p.bg0[1],
            select = p.bg2[1],
            accent = p.yellow[1],
            orange = p.orange[1],
            red = p.red[1],
            aqua = p.aqua[1],
            blue = p.blue[1],
            grey = p.grey2[1],
          })
          -- 终端 ANSI 对齐 Ghostty 的黑 / 亮黑 / 亮白
          vim.g.terminal_color_0 = p.bg0[1]
          vim.g.terminal_color_8 = p.grey0[1]
          vim.g.terminal_color_15 = p.fg1[1]
        end,
      })
    end,
  },
  {
    "nkxxll/ghostty-default-style-dark.nvim",
    main = "ghostty-default-style-dark",
    lazy = true,
    priority = 1000,
    opts = {
      transparent = false,
      terminal_colors = true,
      styles = {
        sidebars = "normal",
        floats = "normal",
      },
      on_colors = function(colors)
        colors.comment = "#8a9099"
      end,
      on_highlights = function(highlights, colors)
        theme.merge(highlights, {
          fg = colors.fg,
          bg = colors.bg,
          select = colors.bg_highlight,
          accent = colors.yellow,
          orange = colors.orange,
          red = colors.red,
          aqua = colors.teal,
          blue = colors.blue,
          grey = colors.fg_dark,
        })
      end,
    },
  },

  -- 备用配色，只有切过去时才加载
  { "catppuccin/nvim", name = "catppuccin", lazy = true, opts = { flavour = "mocha", term_colors = true } },
  { "rebelot/kanagawa.nvim", lazy = true },
  { "ellisonleao/gruvbox.nvim", lazy = true },
  { "rose-pine/neovim", name = "rose-pine", lazy = true },
  { "EdenEast/nightfox.nvim", lazy = true },
  { "shaunsingh/nord.nvim", lazy = true },
}
