-- C / C++：统一用 clang-format，没有 .clang-format 时兜底 Microsoft 风格（Allman 换行 + 4 格缩进）
local fallback = "--fallback-style=Microsoft"

return {
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "clang-format" } },
  },

  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
      },
      formatters = {
        ["clang-format"] = { prepend_args = { fallback } },
      },
    },
  },

  -- LazyVim 的 lang.clangd extra 已经给了 cmd（里面是 --fallback-style=llvm），这里改掉那一个参数
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      local cmd = opts.servers and opts.servers.clangd and opts.servers.clangd.cmd
      if type(cmd) ~= "table" then
        return
      end
      for i, arg in ipairs(cmd) do
        if arg:find("^%-%-fallback%-style=") then
          cmd[i] = fallback
          return
        end
      end
      table.insert(cmd, fallback)
    end,
  },
}
