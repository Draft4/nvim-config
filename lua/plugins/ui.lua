return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox-material",
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = [[
          ██████╗ ██████╗  █████╗ ███████╗████████╗          
▄ ██╗▄    ██╔══██╗██╔══██╗██╔══██╗██╔════╝╚══██╔══╝    ▄ ██╗▄
 ████╗    ██║  ██║██████╔╝███████║█████╗     ██║        ████╗
▀╚██╔▀    ██║  ██║██╔══██╗██╔══██║██╔══╝     ██║       ▀╚██╔▀
  ╚═╝     ██████╔╝██║  ██║██║  ██║██║        ██║         ╚═╝ 
          ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝        ╚═╝             ]],
        },
      },
      indent = {
        enabled = false,
      },
      picker = {
        sources = {
          explorer = {
            -- Neovide 下让 explorer 浮窗透明（高亮组由各主题通过 config.theme 提供）
            on_show = function(picker)
              if not vim.g.neovide then
                return
              end
              local highlights = {
                NormalFloat = "NeovideExplorerNormal",
                FloatBorder = "NeovideExplorerBorder",
                FloatTitle = "NeovideExplorerTitle",
                FloatFooter = "NeovideExplorerTitle",
              }
              for _, win in ipairs({ picker.input.win, picker.list.win }) do
                win.opts.wo.winhighlight = Snacks.util.winhl(win.opts.wo.winhighlight, highlights)
                Snacks.util.wo(win.win, { winhighlight = win.opts.wo.winhighlight })
              end
            end,
          },
        },
      },
    },
  },
  {
    "folke/noice.nvim",
    opts = {
      lsp = {
        progress = {
          enabled = false,
        },
      },
    },
  },
}
