--[[return {
  "sainnhe/gruvbox-material",
  priority = 1000,
  config = function()
    vim.g.gruvbox_material_background = "hard" -- soft, medium, hard
    vim.cmd.colorscheme("gruvbox-material")
    vim.g.gruvbox_material_transparent_background = 2
    vim.g.gruvbox_material_diagnostic_line_highlight = 1
    vim.g.gruvbox_material_diagnostic_virtual_text = "colored"
    vim.g.gruvbox_material_enable_bold = 1
    vim.g.gruvbox_material_enable_italic = 1
  end,
}]]
return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,

    opts = {
      style = "night",
      transparent = false,
      terminal_colors = true,

      on_colors = function(colors)
        -- Retro '82 palette
        colors.bg = "#00172e"
        colors.bg_dark = "#00172e"
        colors.bg_float = "#00172e"
        colors.bg_popup = "#00172e"
        colors.bg_sidebar = "#00172e"
        colors.bg_statusline = "#1d405c"

        colors.fg = "#f6dcac"
        colors.fg_dark = "#8cbfb8"
        colors.fg_gutter = "#1d405c"

        colors.blue = "#8cbfb8"
        colors.cyan = "#028391"
        colors.green = "#8cbfb8"

        colors.yellow = "#faa968"
        colors.orange = "#faa968"

        colors.red = "#ea6962"
        colors.magenta = "#d3869b"

        colors.comment = "#5f8190"
      end,

      on_highlights = function(hl, colors)
        -- ═══════════════════════════════════════
        -- Editor
        -- ═══════════════════════════════════════

        hl.Normal = {
          fg = colors.fg,
          bg = colors.bg,
        }

        hl.NormalFloat = {
          fg = colors.fg,
          bg = colors.bg_dark,
        }

        hl.CursorLine = {
          bg = "#102d43",
        }

        hl.CursorLineNr = {
          fg = "#faa968",
          bold = true,
        }

        hl.LineNr = {
          fg = "#36566a",
        }

        hl.SignColumn = {
          bg = colors.bg,
        }

        -- ═══════════════════════════════════════
        -- Selection / Search
        -- ═══════════════════════════════════════

        hl.Visual = {
          fg = colors.bg,
          bg = "#faa968",
        }

        hl.Search = {
          fg = colors.bg,
          bg = "#faa968",
        }

        hl.IncSearch = {
          fg = colors.bg,
          bg = "#8cbfb8",
        }

        -- ═══════════════════════════════════════
        -- Windows
        -- ═══════════════════════════════════════

        hl.WinSeparator = {
          fg = "#1d405c",
        }

        hl.FloatBorder = {
          fg = "#faa968",
          bg = colors.bg,
        }

        -- ═══════════════════════════════════════
        -- Completion menu
        -- ═══════════════════════════════════════

        hl.Pmenu = {
          fg = colors.fg,
          bg = "#1d405c",
        }

        hl.PmenuSel = {
          fg = colors.bg,
          bg = "#faa968",
          bold = true,
        }

        -- ═══════════════════════════════════════
        -- Syntax
        -- ═══════════════════════════════════════

        hl.Comment = {
          fg = colors.comment,
          italic = true,
        }

        hl.Keyword = {
          fg = "#faa968",
          bold = true,
        }

        hl.Function = {
          fg = "#f6dcac",
          bold = true,
        }

        hl.String = {
          fg = "#8cbfb8",
        }

        hl.Number = {
          fg = "#faa968",
        }

        hl.Constant = {
          fg = "#ea6962",
        }

        hl.Type = {
          fg = "#028391",
          bold = true,
        }

        hl.Operator = {
          fg = "#f6dcac",
        }

        hl.Identifier = {
          fg = "#f6dcac",
        }

        -- ═══════════════════════════════════════
        -- Diagnostics
        -- ═══════════════════════════════════════

        hl.DiagnosticError = {
          fg = "#ea6962",
        }

        hl.DiagnosticWarn = {
          fg = "#faa968",
        }

        hl.DiagnosticInfo = {
          fg = "#8cbfb8",
        }

        hl.DiagnosticHint = {
          fg = "#028391",
        }

        -- ═══════════════════════════════════════
        -- Git
        -- ═══════════════════════════════════════

        hl.GitSignsAdd = {
          fg = "#8cbfb8",
        }

        hl.GitSignsChange = {
          fg = "#faa968",
        }

        hl.GitSignsDelete = {
          fg = "#ea6962",
        }
      end,
    },

    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd.colorscheme("tokyonight-night")
    end,
  },
}
