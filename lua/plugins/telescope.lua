-- ============================================================================
--  Telescope: buscador difuso de archivos, texto, buffers, ayuda...
-- ============================================================================
local function builtin(name, opts)
  return function() require("telescope.builtin")[name](opts or {}) end
end

return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      -- ordenamiento nativo en C: busquedas mucho mas rapidas
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
      -- Atajos de tu configuracion original
      { "<leader>t", builtin("find_files"), desc = "Buscar archivos" },
      { "<leader>g", builtin("live_grep"), desc = "Buscar texto en el proyecto" },
      { "<leader>b", builtin("buffers"), desc = "Buffers abiertos" },
      { "<leader>h", builtin("help_tags"), desc = "Buscar en la ayuda" },
      -- Nuevos
      { "<leader>o", builtin("oldfiles"), desc = "Archivos recientes" },
      { "<leader>/", builtin("current_buffer_fuzzy_find"), desc = "Buscar en el archivo actual" },
      { "<leader>*", builtin("grep_string"), desc = "Buscar palabra bajo el cursor" },
      { "<leader>k", builtin("keymaps"), desc = "Listar atajos" },
      -- Listas tipo CocList (prefijo <espacio>)
      { "<space>a", builtin("diagnostics"), desc = "Diagnosticos" },
      { "<space>c", builtin("commands"), desc = "Comandos" },
      { "<space>o", builtin("lsp_document_symbols"), desc = "Simbolos del archivo" },
      { "<space>s", builtin("lsp_dynamic_workspace_symbols"), desc = "Simbolos del proyecto" },
      { "<space>p", builtin("resume"), desc = "Reanudar ultima busqueda" },
    },
    config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")
      telescope.setup({
        defaults = {
          prompt_prefix = " \u{f002}  ",
          selection_caret = "\u{f054} ",
          path_display = { "truncate" },
          sorting_strategy = "ascending",
          layout_config = { prompt_position = "top" },
          file_ignore_patterns = { "node_modules/", "%.git/", "vendor/" },
          mappings = {
            i = {
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
            },
          },
        },
        pickers = {
          find_files = { hidden = true }, -- incluye archivos ocultos (.env, .config...)
          buffers = { sort_mru = true, ignore_current_buffer = true },
        },
      })
      pcall(telescope.load_extension, "fzf")
    end,
  },
}
