-- ============================================================================
--  Integracion con Claude Code (coder/claudecode.nvim)
--  Usa el mismo protocolo que la extension oficial de VS Code / JetBrains:
--    - Claude ve el archivo abierto y el texto que seleccionas
--    - Claude puede abrir archivos y ver los diagnosticos del LSP
--    - Los cambios que propone se muestran como un diff:  :w acepta, :q rechaza
--  Requiere el CLI "claude" en el PATH (https://docs.claude.com/claude-code).
--  Todos los atajos usan el prefijo <leader>C  (\C...)
-- ============================================================================
return {
  -- snacks.nvim: terminal flotante/lateral usado por claudecode y por lazygit
  {
    "folke/snacks.nvim",
    lazy = false,
    priority = 900,
    opts = {
      -- solo se usan los modulos terminal, lazygit y gitbrowse; el resto queda apagado
      lazygit = { configure = true }, -- lazygit usa los colores de tu tema
      terminal = {},
    },
  },

  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    cmd = {
      "ClaudeCode", "ClaudeCodeFocus", "ClaudeCodeSelectModel", "ClaudeCodeAdd", "ClaudeCodeSend",
      "ClaudeCodeSendText", "ClaudeCodeTreeAdd", "ClaudeCodeStatus", "ClaudeCodeStart", "ClaudeCodeStop",
      "ClaudeCodeOpen", "ClaudeCodeClose", "ClaudeCodeDiffAccept", "ClaudeCodeDiffDeny", "ClaudeCodeCloseAllDiffs",
    },
    keys = {
      { "<leader>Cc", "<cmd>ClaudeCode<CR>", desc = "Claude: abrir/cerrar" },
      { "<leader>Cf", "<cmd>ClaudeCodeFocus<CR>", desc = "Claude: enfocar" },
      { "<leader>Cr", "<cmd>ClaudeCode --resume<CR>", desc = "Claude: retomar una conversacion" },
      { "<leader>CC", "<cmd>ClaudeCode --continue<CR>", desc = "Claude: continuar la ultima conversacion" },
      { "<leader>Cm", "<cmd>ClaudeCodeSelectModel<CR>", desc = "Claude: elegir modelo" },
      { "<leader>Cb", "<cmd>ClaudeCodeAdd %<CR>", desc = "Claude: agregar archivo actual al contexto" },
      { "<leader>Cs", "<cmd>ClaudeCodeSend<CR>", mode = "v", desc = "Claude: enviar seleccion" },
      { "<leader>Cs", "<cmd>ClaudeCodeTreeAdd<CR>", desc = "Claude: agregar archivo del explorador", ft = { "NvimTree" } },
      -- Diffs propuestos por Claude
      { "<leader>Ca", "<cmd>ClaudeCodeDiffAccept<CR>", desc = "Claude: aceptar cambio" },
      { "<leader>Cd", "<cmd>ClaudeCodeDiffDeny<CR>", desc = "Claude: rechazar cambio" },
      { "<leader>CD", "<cmd>ClaudeCodeCloseAllDiffs<CR>", desc = "Claude: cerrar todos los diffs" },
    },
    opts = {
      terminal = {
        split_side = "right", -- Claude se abre en un panel a la derecha
        split_width_percentage = 0.35,
        provider = "snacks",
      },
      diff_opts = { layout = "vertical", open_in_new_tab = false },
    },
  },
}
