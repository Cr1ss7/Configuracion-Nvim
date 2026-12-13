-- ============================================================================
--  Apariencia: tema, barra de estado, pestanas de buffers, guias e iconos
-- ============================================================================
return {
  -- Tema de colores "minimalist" (el mismo de tu configuracion original)
  {
    "dikiaap/minimalist",
    lazy = false,
    priority = 1000, -- se carga antes que el resto para que todo use sus colores
    config = function()
      -- Completa el tema con colores para LSP, Tree-sitter y plugins modernos
      -- (ver lua/config/highlights.lua). Se reaplica si se recarga el tema.
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "minimalist",
        callback = function() require("config.highlights").apply() end,
      })
      vim.cmd.colorscheme("minimalist")
    end,
  },

  -- Iconos de archivos (requiere una Nerd Font en la terminal)
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- Barra de estado inferior
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "auto",
        globalstatus = true,
        component_separators = { left = "\u{e0b5}", right = "\u{e0b7}" },
        section_separators = { left = "\u{e0b4}", right = "\u{e0b6}" },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } }, -- ruta relativa del archivo
        lualine_x = {
          {
            -- servidores LSP activos en el buffer
            function()
              local names = vim.tbl_map(function(c) return c.name end, vim.lsp.get_clients({ bufnr = 0 }))
              return #names > 0 and ("\u{f085} " .. table.concat(names, ", ")) or ""
            end,
          },
          "encoding",
          "fileformat",
          "filetype",
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
      extensions = { "nvim-tree", "lazy", "toggleterm", "mason", "fugitive" },
    },
  },

  -- Buffers abiertos mostrados como pestanas en la parte superior
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        diagnostics = "nvim_lsp", -- muestra errores del LSP en cada pestana
        always_show_bufferline = true,
        offsets = {
          { filetype = "NvimTree", text = "Explorador", highlight = "Directory", separator = true },
        },
      },
    },
  },

  -- Guias verticales de indentacion
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      indent = { char = "│" },
      scope = { enabled = true, show_start = false, show_end = false },
      exclude = { filetypes = { "help", "lazy", "mason", "NvimTree", "toggleterm" } },
    },
  },

  -- Muestra un menu con los atajos disponibles al pulsar <leader>, g, [, ], etc.
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      spec = {
        { "<leader>G", group = "Git" },
        { "<leader>C", group = "Claude Code" },
        { "<space>", group = "Listas (LSP)" },
      },
    },
  },
}
