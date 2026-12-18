return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = function()
    -- Replacement for Snacks.util.color: grab a highlight group's fg
    local function hl_fg(name)
      local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
      return hl.fg and string.format("#%06x", hl.fg) or nil
    end

    local icons = {
      diagnostics = { Error = " ", Warn = " ", Info = " ", Hint = " " },
      git = { added = " ", modified = " ", removed = " " },
    }

    return {
      options = {
        theme = "auto",
        globalstatus = true, -- one statusline for all splits; set false for per-window bars
        disabled_filetypes = { statusline = { "dashboard", "alpha" } },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch" },

        lualine_c = {
          {
            "diagnostics",
            sources = { "coc" }, -- read diagnostics from COC
            symbols = {
              error = icons.diagnostics.Error,
              warn = icons.diagnostics.Warn,
              info = icons.diagnostics.Info,
              hint = icons.diagnostics.Hint,
            },
          },
          { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
          {
            "filename",
            path = 1,
            fmt = function(s)
              if vim.bo.filetype:find("^snacks_picker") then return "Explorer" end
              return s
            end,
          }, -- path relative to cwd
        },

        lualine_x = {
          -- COC status (server loading, etc.)
          {
            function() return vim.g.coc_status or "" end,
            cond = function() return (vim.g.coc_status or "") ~= "" end,
            color = function() return { fg = hl_fg("Special") } end,
          },
          -- Pending plugin updates from lazy.nvim
          {
            require("lazy.status").updates,
            cond = require("lazy.status").has_updates,
            color = function() return { fg = hl_fg("Special") } end,
          },
          -- Noice command/mode indicators (only if you install noice)
          {
            function() return require("noice").api.status.command.get() end,
            cond = function()
              return package.loaded["noice"] and require("noice").api.status.command.has()
            end,
            color = function() return { fg = hl_fg("Statement") } end,
          },
          {
            function() return require("noice").api.status.mode.get() end,
            cond = function()
              return package.loaded["noice"] and require("noice").api.status.mode.has()
            end,
            color = function() return { fg = hl_fg("Constant") } end,
          },
          {
            "diff",
            symbols = {
              added = icons.git.added,
              modified = icons.git.modified,
              removed = icons.git.removed,
            },
          },
        },

        lualine_y = {
          { "progress", separator = " ",                  padding = { left = 1, right = 0 } },
          { "location", padding = { left = 0, right = 1 } },
        },
        lualine_z = {
          function() return " " .. os.date("%R") end,
        },
      },
      extensions = { "lazy" },
    }
  end,
}
