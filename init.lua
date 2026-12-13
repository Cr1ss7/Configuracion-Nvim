-- ============================================================================
--  Configuracion de Neovim  (punto de entrada)
--  Orden de carga:
--    1. config.options   -> opciones del editor (numeros, tabs, portapapeles...)
--    2. config.keymaps   -> atajos generales (no dependen de plugins)
--    3. config.autocmds  -> comandos automaticos
--    4. config.lazy      -> gestor de plugins lazy.nvim + carpeta lua/plugins
-- ============================================================================

-- La tecla <leader> se define ANTES de cargar plugins para que sus atajos la usen.
-- Se mantiene "\" (la que venia por defecto en tu init.vim) y "," como local.
vim.g.mapleader = "\\"
vim.g.maplocalleader = ","

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
