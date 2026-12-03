return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = {
    "MunifTanjim/nui.nvim",
    "rcarriga/nvim-notify", -- optional: nicer notification popups
  },
  opts = {
    -- COC handles hover/signature itself, so keep noice away from LSP UI
    lsp = {
      hover = { enabled = false },
      signature = { enabled = false },
      progress = { enabled = false },
      message = { enabled = false },
    },
    presets = {
      command_palette = true,       -- centered cmdline with the popup menu under it
      long_message_to_split = true, -- long output goes to a split instead of a popup
    },
  },
}
