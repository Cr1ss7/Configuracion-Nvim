-- ============================================================================
--  Utilidades de edicion: pares automaticos, emmet, alineado, terminal
-- ============================================================================
return {
  -- Cierra automaticamente (), [], {}, "", '' (reemplaza a delimitMate)
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = { check_ts = true }, -- usa tree-sitter para no cerrar dentro de strings
  },

  -- Emmet: expande abreviaturas HTML/CSS con <C-y>,   (ej: div.card>ul>li*3)
  {
    "mattn/emmet-vim",
    ft = { "html", "css", "scss", "javascriptreact", "typescriptreact", "vue", "php", "blade" },
  },

  -- Tabular: alinea texto por un caracter   (ej: :Tabularize /=)
  { "godlygeek/tabular", cmd = "Tabularize" },

  -- Terminal flotante: <C-\> para abrir/cerrar
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = { { [[<C-\>]], desc = "Terminal flotante" } },
    cmd = "ToggleTerm",
    opts = {
      open_mapping = [[<C-\>]],
      direction = "float",
      float_opts = { border = "rounded" },
    },
  },
}
