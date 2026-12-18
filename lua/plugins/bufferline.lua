return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VeryLazy",
  opts = {
    options = {
      mode = "buffers",
      diagnostics = "coc", -- shows COC error/warning counts on tabs
      always_show_bufferline = false,
      show_close_icon = false,
      separator_style = "thin",
      offsets = { { filetype = "snacks_layout_box" } }, -- keep tabs clear of the explorer
    },
  },
  keys = {
    { "<S-l>",      "<cmd>BufferLineCycleNext<cr>",   desc = "Next buffer" },
    { "<S-h>",      "<cmd>BufferLineCyclePrev<cr>",   desc = "Prev buffer" },
    { "<leader>bp", "<cmd>BufferLinePick<cr>",        desc = "Pick buffer" },
    { "<leader>bc", "<cmd>BufferLinePickClose<cr>",   desc = "Pick buffer to close" },
    { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
    { "<leader>bP", "<cmd>BufferLineTogglePin<cr>",   desc = "Pin buffer" },
    { "<leader>bd", function() Snacks.bufdelete() end, desc = "Close buffer" },
    { "<A-,>",      "<cmd>BufferLineMovePrev<cr>",    desc = "Move buffer left" },
    { "<A-.>",      "<cmd>BufferLineMoveNext<cr>",    desc = "Move buffer right" },
  },
}
