--[[local color_h = {
  gruvBlue = "#83a598",
  gruvGreen = "#8ec07c",
  gruvPink = "#d3869b",
  gruvYellow = "#d8a657",
  gruvRed = "#FF4A4A",
  gruvWhite = "#fff4d2",
  gruvBlack = "#1d1d1d",
  gruvGray = "#393939",
  gruvDark = "#292929",
}

local gruv_material_h = {
  normal = {
    a = { bg = color_h.gruvDark, fg = color_h.gruvWhite, gui = "bold" },
    b = { bg = color_h.gruvGray, fg = color_h.gruvWhite, gui = "bold" },
    c = { bg = color_h.gruvBlue, fg = color_h.gruvBlack, gui = "bold" },
  },
  insert = {
    a = { bg = color_h.gruvBlue, fg = color_h.gruvBlack, gui = "bold" },
    c = { bg = color_h.gruvPink, fg = color_h.gruvBlack, gui = "bold" },
  },
  -- ...
}

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = { "VeryLazy" },
  opts = {
    options = {
      theme = gruv_material_h,
      component_separators = { left = "|", right = "|" },
      section_separators = { left = "", right = "" },
      disabled_filetypes = { "snacks_dashboard" },
    },
  },
  config = function(_, opts)
    require("lualine").setup(opts)
    vim.opt.laststatus = 3
  end,
}]]

return {
  "nvim-lualine/lualine.nvim",

  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },

  event = "VeryLazy",

  opts = {
    options = {
      theme = {
        normal = {
          a = {
            fg = "#00172e",
            bg = "#faa968",
            gui = "bold",
          },
          b = {
            fg = "#f6dcac",
            bg = "#1d405c",
          },
          c = {
            fg = "#f6dcac",
            bg = "#00172e",
          },
        },

        insert = {
          a = {
            fg = "#00172e",
            bg = "#8cbfb8",
            gui = "bold",
          },
          b = {
            fg = "#f6dcac",
            bg = "#1d405c",
          },
          c = {
            fg = "#f6dcac",
            bg = "#00172e",
          },
        },

        visual = {
          a = {
            fg = "#00172e",
            bg = "#028391",
            gui = "bold",
          },
          b = {
            fg = "#f6dcac",
            bg = "#1d405c",
          },
          c = {
            fg = "#f6dcac",
            bg = "#00172e",
          },
        },

        replace = {
          a = {
            fg = "#00172e",
            bg = "#ea6962",
            gui = "bold",
          },
          b = {
            fg = "#f6dcac",
            bg = "#1d405c",
          },
          c = {
            fg = "#f6dcac",
            bg = "#00172e",
          },
        },

        command = {
          a = {
            fg = "#00172e",
            bg = "#faa968",
            gui = "bold",
          },
          b = {
            fg = "#f6dcac",
            bg = "#1d405c",
          },
          c = {
            fg = "#f6dcac",
            bg = "#00172e",
          },
        },

        inactive = {
          a = {
            fg = "#5f8190",
            bg = "#00172e",
          },
          b = {
            fg = "#5f8190",
            bg = "#00172e",
          },
          c = {
            fg = "#5f8190",
            bg = "#00172e",
          },
        },
      },

      component_separators = {
        left = "│",
        right = "│",
      },

      section_separators = {
        left = "",
        right = "",
      },

      disabled_filetypes = {
        "snacks_dashboard",
      },

      globalstatus = true,
    },

    sections = {
      lualine_a = {
        {
          "mode",
          icon = "󰰀",
        },
      },

      lualine_b = {
        {
          "branch",
          icon = "",
          color = {
            fg = "#8cbfb8",
            gui = "bold",
          },
        },

        {
          "diff",
          symbols = {
            added = " ",
            modified = " ",
            removed = " ",
          },
        },
      },

      lualine_c = {
        {
          "filename",
          path = 1,
          symbols = {
            modified = " ●",
            readonly = " ",
            unnamed = "[No Name]",
          },
        },
      },

      lualine_x = {
        {
          "diagnostics",
          symbols = {
            error = " ",
            warn = " ",
            info = " ",
            hint = "󰌵 ",
          },
        },

        {
          "filetype",
          icon_only = true,
        },
      },

      lualine_y = {
        {
          "progress",
        },
      },

      lualine_z = {
        {
          "location",
        },
      },
    },

    extensions = {
      "lazy",
      "mason",
      "nvim-tree",
      "trouble",
    },
  },

  config = function(_, opts)
    require("lualine").setup(opts)
    vim.opt.laststatus = 3
  end,
}
