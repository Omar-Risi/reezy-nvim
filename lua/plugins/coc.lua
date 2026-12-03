return {
  "neoclide/coc.nvim",
  branch = "release",
  lazy = false,
  init = function()
    vim.g.coc_global_extensions = {
      "coc-clangd",         -- C++
      "coc-html",
      "coc-css",
      "coc-emmet",
      "coc-tsserver",       -- JS / TS / TSX
      "coc-tailwindcss",    -- remove if you don't use Tailwind
      "coc-phpls",          -- PHP
      "coc-prettier",       -- web formatting
      "coc-luals",    -- Lua
      "coc-json",
    }
    -- Only needed if Node is installed via nvm/fnm and COC can't find it:
    -- vim.g.coc_node_path = "/full/path/to/node"
  end,
  config = function()
    local map = vim.keymap.set
    local expr = { silent = true, noremap = true, expr = true, replace_keycodes = false }
    local n = { silent = true }

    -- Completion: Tab / S-Tab to cycle, Enter to confirm
    function _G.check_back_space()
      local col = vim.fn.col(".") - 1
      return col == 0 or vim.fn.getline("."):sub(col, col):match("%s") ~= nil
    end
    map("i", "<Tab>", [[coc#pum#visible() ? coc#pum#next(1) : v:lua.check_back_space() ? "\<Tab>" : coc#refresh()]], expr)
    map("i", "<S-Tab>", [[coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"]], expr)
    map("i", "<CR>", [[coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"]], expr)
    map("i", "<C-Space>", "coc#refresh()", { silent = true, expr = true })

    -- Navigation
    map("n", "gd", "<Plug>(coc-definition)", n)
    map("n", "gy", "<Plug>(coc-type-definition)", n)
    map("n", "gi", "<Plug>(coc-implementation)", n)
    map("n", "gr", "<Plug>(coc-references)", n)
    map("n", "[d", "<Plug>(coc-diagnostic-prev)", n)
    map("n", "]d", "<Plug>(coc-diagnostic-next)", n)

    -- Actions
    map("n", "<leader>rn", "<Plug>(coc-rename)", n)
    map("n", "<leader>ca", "<Plug>(coc-codeaction-cursor)", n)
    map("n", "<leader>cf", "<Plug>(coc-format)", n)
    map("x", "<leader>cf", "<Plug>(coc-format-selected)", n)
    map("n", "<leader>cd", "<cmd>CocList diagnostics<cr>", n)
    map("n", "<leader>ch", "<cmd>CocCommand clangd.switchSourceHeader<cr>", n)

    -- Hover docs
    map("n", "K", function()
      if vim.fn.CocAction("hasProvider", "hover") then
        vim.fn.CocActionAsync("doHover")
      else
        vim.api.nvim_feedkeys("K", "in", false)
      end
    end, n)

    -- Highlight symbol under cursor
    vim.api.nvim_create_autocmd("CursorHold", {
      command = "silent call CocActionAsync('highlight')",
    })

    -- PHP: format with Laravel Pint on save (only if the project has it)
    vim.api.nvim_create_autocmd("BufWritePost", {
      pattern = "*.php",
      callback = function()
        if vim.fn.executable("vendor/bin/pint") == 1 then
          vim.fn.system({ "vendor/bin/pint", vim.fn.expand("%:p") })
          vim.cmd("checktime")
        end
      end,
    })
  end,
}
