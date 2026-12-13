-- ============================================================================
--  Git: todos los atajos usan el prefijo <leader>G  (\G...)
--    gitsigns  -> cambios en la columna lateral, stage/reset por bloque, blame
--    lazygit   -> interfaz completa de git en una ventana flotante (via snacks)
--    fugitive  -> comando :Git (status, commit, push, blame...) dentro de Neovim
--    diffview  -> ver diffs, historial de archivos y resolver conflictos de merge
-- ============================================================================
return {
  -- Indicadores de cambios en la columna lateral + acciones sobre cada bloque ("hunk")
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = false,
      current_line_blame_opts = { delay = 300 },
      on_attach = function(buf)
        local gs = require("gitsigns")
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
        end
        map("n", "]h", function() gs.nav_hunk("next") end, "Git: siguiente cambio")
        map("n", "[h", function() gs.nav_hunk("prev") end, "Git: cambio anterior")
        map("n", "<leader>Gp", gs.preview_hunk, "Git: ver cambio")
        map("n", "<leader>Gs", gs.stage_hunk, "Git: preparar (stage) cambio")
        map("v", "<leader>Gs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end,
          "Git: preparar lineas seleccionadas")
        map("n", "<leader>GS", gs.stage_buffer, "Git: preparar archivo completo")
        map("n", "<leader>Gr", gs.reset_hunk, "Git: descartar cambio")
        map("v", "<leader>Gr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end,
          "Git: descartar lineas seleccionadas")
        map("n", "<leader>GR", gs.reset_buffer, "Git: descartar cambios del archivo")
        map("n", "<leader>Gb", function() gs.blame_line({ full = true }) end, "Git: blame de la linea")
        map("n", "<leader>GB", gs.toggle_current_line_blame, "Git: alternar blame en linea")
        map("n", "<leader>Gd", gs.diffthis, "Git: diff del archivo")
        -- objeto de texto: "ih" selecciona el bloque cambiado (ej: vih, dih)
        map({ "o", "x" }, "ih", gs.select_hunk, "Git: bloque cambiado")
      end,
    },
  },

  -- lazygit: interfaz de git en terminal (requiere el binario lazygit; lo instala install.sh)
  -- Se abre en una ventana flotante con snacks.nvim (ver lua/plugins/claude.lua)
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>Gg", function() Snacks.lazygit() end, desc = "Git: lazygit" },
      { "<leader>Gl", function() Snacks.lazygit.log() end, desc = "Git: log (lazygit)" },
      { "<leader>Gf", function() Snacks.lazygit.log_file() end, desc = "Git: historial del archivo (lazygit)" },
      { "<leader>Gw", function() Snacks.gitbrowse() end, mode = { "n", "x" }, desc = "Git: abrir en GitHub" },
    },
  },

  -- fugitive: el clasico ":Git" (:Git, :Git commit, :Git push, :Git blame, :Gdiffsplit...)
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gread", "Gwrite", "Gedit", "GBrowse" },
    keys = {
      { "<leader>GG", "<cmd>Git<CR>", desc = "Git: estado (fugitive)" },
      { "<leader>Gc", "<cmd>Git commit<CR>", desc = "Git: commit" },
      { "<leader>GP", "<cmd>Git push<CR>", desc = "Git: push" },
      { "<leader>Gu", "<cmd>Git pull<CR>", desc = "Git: pull" },
    },
  },

  -- diffview: diffs lado a lado, historial y resolucion de conflictos de merge
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles" },
    keys = {
      { "<leader>Gv", "<cmd>DiffviewOpen<CR>", desc = "Git: ver todos los cambios (diffview)" },
      { "<leader>Gh", "<cmd>DiffviewFileHistory %<CR>", desc = "Git: historial del archivo (diffview)" },
      { "<leader>GH", "<cmd>DiffviewFileHistory<CR>", desc = "Git: historial de la rama (diffview)" },
      { "<leader>Gq", "<cmd>DiffviewClose<CR>", desc = "Git: cerrar diffview" },
    },
    opts = {
      enhanced_diff_hl = true,
      view = { merge_tool = { layout = "diff3_mixed" } }, -- conflictos: ours | resultado | theirs
    },
  },

  -- Busquedas de git con Telescope
  {
    "nvim-telescope/telescope.nvim",
    keys = {
      { "<leader>Gt", function() require("telescope.builtin").git_status() end, desc = "Git: archivos modificados" },
      { "<leader>Go", function() require("telescope.builtin").git_branches() end, desc = "Git: cambiar de rama" },
      { "<leader>GL", function() require("telescope.builtin").git_commits() end, desc = "Git: lista de commits" },
    },
  },
}
