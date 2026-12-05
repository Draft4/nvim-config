return {
  {
    "folke/sidekick.nvim",
    opts = {
      nes = { enabled = false },
      cli = {
        tools = {
          antigravity = { cmd = { "agy" } },
        },
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Mason can auto-enable Copilot if it was installed before NES was disabled.
        copilot = { enabled = false },
      },
    },
  },
}
