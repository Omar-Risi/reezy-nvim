return {
  "ibhagwan/fzf-lua",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("fzf-lua").setup({
      winopts = {
        height = 0.85,
        width = 0.85,
        preview = {
          layout = "vertical",
          vertical = "down:45%",
        },
      },
    })

    vim.keymap.set("n", "<leader><leader>", "<cmd>FzfLua files<cr>", {
      desc = "Find files",
    })

    vim.keymap.set("n", "<leader>/", "<cmd>FzfLua live_grep<cr>", {
      desc = "Search text",
    })
  end,
}
