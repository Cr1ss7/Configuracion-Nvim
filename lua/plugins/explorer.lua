-- ============================================================================
--  Explorador de archivos: nvim-tree (reemplaza a NERDTree, mismos atajos)
-- ============================================================================
return {
  {
    "nvim-tree/nvim-tree.lua",
    lazy = false, -- asi "nvim ." abre directamente el explorador
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>n", "<cmd>NvimTreeFocus<CR>", desc = "Explorador: enfocar" },
      { "<C-n>", "<cmd>NvimTreeOpen<CR>", desc = "Explorador: abrir" },
      { "<C-t>", "<cmd>NvimTreeToggle<CR>", desc = "Explorador: mostrar/ocultar" },
      { "<C-f>", "<cmd>NvimTreeFindFile<CR>", desc = "Explorador: ubicar archivo actual" },
    },
    init = function()
      -- nvim-tree recomienda desactivar netrw (el explorador por defecto)
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1
    end,
    opts = {
      view = { width = 32 },
      renderer = {
        group_empty = true, -- carpetas vacias anidadas en una sola linea
        highlight_git = "name", -- colorea nombres segun estado de git
        icons = { git_placement = "after" },
        indent_markers = { enable = true },
      },
      filters = { dotfiles = false, custom = { "^.git$" } },
      git = { enable = true, ignore = false },
      diagnostics = { enable = true, show_on_dirs = true },
      update_focused_file = { enable = true },
      actions = { open_file = { quit_on_open = false } },
    },
  },
}
