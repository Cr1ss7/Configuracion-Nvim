-- ============================================================================
--  Atajos generales (los de cada plugin estan en su archivo de lua/plugins)
-- ============================================================================
local map = function(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { silent = true, desc = desc })
end

-- Salir del modo terminal con <Esc> (igual que en tu init.vim)
map("t", "<Esc>", [[<C-\><C-n>]], "Terminal: modo normal")

-- Limpiar el resaltado de la busqueda
map("n", "<Esc>", "<cmd>nohlsearch<CR>", "Quitar resaltado de busqueda")

-- Guardar / salir
map("n", "<leader>w", "<cmd>write<CR>", "Guardar archivo")
map("n", "<leader>q", "<cmd>quit<CR>", "Cerrar ventana")

-- Moverse entre ventanas (splits) con Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", "Ventana izquierda")
map("n", "<C-j>", "<C-w>j", "Ventana inferior")
map("n", "<C-k>", "<C-w>k", "Ventana superior")
map("n", "<C-l>", "<C-w>l", "Ventana derecha")

-- Cambiar el tamano de las ventanas con Ctrl + flechas
map("n", "<C-Up>", "<cmd>resize +2<CR>", "Aumentar alto")
map("n", "<C-Down>", "<cmd>resize -2<CR>", "Reducir alto")
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", "Reducir ancho")
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", "Aumentar ancho")

-- Buffers (las "pestanas" que muestra bufferline)
map("n", "<S-l>", "<cmd>BufferLineCycleNext<CR>", "Buffer siguiente")
map("n", "<S-h>", "<cmd>BufferLineCyclePrev<CR>", "Buffer anterior")
map("n", "<leader>x", "<cmd>bp|bd #<CR>", "Cerrar buffer actual")

-- Mover lineas seleccionadas arriba/abajo con Alt + j/k
map("n", "<A-j>", "<cmd>m .+1<CR>==", "Mover linea abajo")
map("n", "<A-k>", "<cmd>m .-2<CR>==", "Mover linea arriba")
map("v", "<A-j>", ":m '>+1<CR>gv=gv", "Mover seleccion abajo")
map("v", "<A-k>", ":m '<-2<CR>gv=gv", "Mover seleccion arriba")

-- Mantener la seleccion al indentar en modo visual
map("v", "<", "<gv", "Indentar a la izquierda")
map("v", ">", ">gv", "Indentar a la derecha")

-- Pegar sobre una seleccion sin perder lo copiado
map("x", "p", [["_dP]], "Pegar sin sobrescribir el registro")

-- Diagnosticos (errores/advertencias del LSP)
map("n", "[g", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Diagnostico anterior")
map("n", "]g", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Diagnostico siguiente")
map("n", "<leader>d", vim.diagnostic.open_float, "Ver diagnostico de la linea")
