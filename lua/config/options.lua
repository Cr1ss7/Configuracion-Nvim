-- ============================================================================
--  Opciones generales del editor
-- ============================================================================
local opt = vim.opt

-- Numeracion: absoluta en la linea actual y relativa en el resto
opt.number = true
opt.relativenumber = true

-- Indentacion: 4 espacios (como en tu init.vim original)
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true -- convierte <Tab> en espacios
opt.autoindent = true
opt.smartindent = true

-- Interfaz
opt.termguicolors = true -- colores de 24 bits
opt.cursorline = true -- resalta la linea del cursor
opt.signcolumn = "yes" -- columna de signos fija (no "salta" con diagnosticos)
opt.cmdheight = 1
opt.showmode = false -- lualine ya muestra el modo
opt.laststatus = 3 -- una sola barra de estado global
opt.scrolloff = 8 -- deja 8 lineas de margen al desplazarse
opt.sidescrolloff = 8
opt.wrap = false
opt.splitright = true -- splits verticales a la derecha
opt.splitbelow = true -- splits horizontales abajo
opt.fillchars:append({ vert = "│", eob = " " })
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.mouse = "a"
opt.pumheight = 12 -- altura maxima del menu de autocompletado
opt.confirm = true -- pregunta antes de cerrar con cambios sin guardar
opt.winborder = "rounded" -- bordes redondeados en ventanas flotantes (hover, etc.)

-- Busqueda
opt.ignorecase = true
opt.smartcase = true -- distingue mayusculas solo si escribes alguna
opt.hlsearch = true
opt.incsearch = true
opt.inccommand = "split" -- vista previa en vivo de :s/reemplazos/

-- Archivos
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"
opt.backup = false -- (recomendado por los servidores LSP)
opt.writebackup = false
opt.swapfile = false
opt.undofile = true -- historial de deshacer persistente entre sesiones
opt.updatetime = 250 -- respuesta rapida (diagnosticos, resaltado, gitsigns)
opt.timeoutlen = 400 -- tiempo de espera para combinaciones de teclas

-- Portapapeles global: lo copiado en Neovim queda en el portapapeles de Windows
opt.clipboard = "unnamedplus"

-- En WSL se usa win32yank.exe (lo instala install.sh) para compartir el
-- portapapeles con Windows de forma rapida y sin problemas de saltos de linea.
if vim.fn.has("wsl") == 1 and vim.fn.executable("win32yank.exe") == 1 then
  vim.g.clipboard = {
    name = "win32yank-wsl",
    copy = {
      ["+"] = "win32yank.exe -i --crlf",
      ["*"] = "win32yank.exe -i --crlf",
    },
    paste = {
      ["+"] = "win32yank.exe -o --lf",
      ["*"] = "win32yank.exe -o --lf",
    },
    cache_enabled = 0,
  }
end

-- Plegado de codigo usando Tree-sitter (abre todo por defecto; zc/zo/za para plegar)
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Desactiva proveedores que no se usan (arranque mas rapido, sin avisos en :checkhealth)
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
