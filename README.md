# 💻 Configuracion_Nvim

Configuración personal de [Neovim](https://neovim.io/) escrita en **Lua**, pensada para desarrollo web (JavaScript/TypeScript, HTML/CSS, PHP/Laravel), Python, Bash y Lua.
Parte de la configuración original en `init.vim` (vim-plug + coc.nvim) y la moderniza: conserva el tema, los plugins visuales y **los mismos atajos de teclado**, pero usa el LSP nativo de Neovim, Tree-sitter y un gestor de plugins con carga diferida.

![Vista Nvim](https://github.com/user-attachments/assets/c254ba1a-16a0-4255-80f4-126bb9ef388a)

---

## 📑 Contenido

- [Requisitos](#-requisitos)
- [Instalación](#-instalación)
- [Estructura del proyecto](#-estructura-del-proyecto)
- [Opciones del editor](#️-opciones-del-editor)
- [Gestor de plugins](#-gestor-de-plugins)
- [Plugins instalados](#-plugins-instalados)
- [Integración con Claude Code](#-integración-con-claude-code)
- [Atajos de teclado](#️-atajos-de-teclado)
  - [Resumen rápido](#-resumen-rápido)
- [Comandos útiles](#-comandos-útiles)
- [Personalización](#-personalización)
- [Cambios respecto a la versión anterior (init.vim)](#-cambios-respecto-a-la-versión-anterior-initvim)
- [Solución de problemas](#-solución-de-problemas)

---

## 🚧 Requisitos

| Requisito | Para qué se usa |
|---|---|
| **Neovim ≥ 0.11** (probado con 0.13) | Editor. Lo instala `install.sh` |
| `git`, `curl`, `unzip`, `tar` | Descargar plugins y herramientas |
| `gcc` y `make` | Compilar parsers de Tree-sitter y `telescope-fzf-native` |
| **Node.js y npm** | Servidores LSP de JS/TS, HTML, CSS, JSON, Python (pyright), Bash, PHP y `prettier` |
| `python3` con `venv` | Instalar `black` (formateador de Python) desde Mason |
| `ripgrep` (`rg`) y `fd` | Búsquedas de Telescope. Los instala `install.sh` |
| `tree-sitter` CLI | Compilar parsers de sintaxis. Lo instala `install.sh` |
| `lazygit` | Interfaz de git en terminal. Lo instala `install.sh` |
| [Claude Code](https://docs.claude.com/en/docs/claude-code) (`claude`) | *Opcional*, para la integración con Claude. Instalación: `curl -fsSL https://claude.ai/install.sh \| bash` |
| `win32yank.exe` (solo WSL) | Portapapeles compartido con Windows. Lo instala `install.sh` |
| **JetBrainsMono Nerd Font Mono** (u otra [Nerd Font](https://www.nerdfonts.com/) `Mono`) | Iconos. Se instala en **Windows** con `install-font.ps1` y se selecciona en la terminal |

> En Ubuntu, si falta algo del sistema: `sudo apt install git curl unzip build-essential python3-venv`

## 📦 Instalación

```bash
git clone https://github.com/Cr1ss7/Configuracion-Nvim.git ~/Desktop/Configuracion-Nvim
cd ~/Desktop/Configuracion-Nvim
bash install.sh
```

`install.sh` **no necesita sudo**. Hace lo siguiente:

1. Descarga la última versión estable de Neovim en `~/.local/opt` y la enlaza en `~/.local/bin/nvim`.
2. Instala `rg`, `fd`, `tree-sitter`, `lazygit` y (en WSL) `win32yank.exe` en `~/.local/bin`.
3. Crea el enlace simbólico `~/.config/nvim → esta carpeta`. Si ya existía una configuración la respalda como `~/.config/nvim.bak.<fecha>`.
4. Descarga los plugins.
5. Instala con Mason los servidores LSP y los formateadores.

La **primera vez** que abras `nvim`, Tree-sitter compilará los parsers de sintaxis en segundo plano. Si falta algún servidor, Mason también lo instala solo; puedes ver el progreso con `:Mason`. Luego ejecuta `:checkhealth` para verificar que todo esté en orden.

### Fuente con iconos en Windows Terminal

Los iconos (archivos, carpetas, git, errores, separadores de la barra de estado) son caracteres especiales que solo trae una **Nerd Font**: una fuente para programar a la que se le añaden miles de iconos. La fuente se instala en **Windows**, no en Ubuntu, porque es la terminal de Windows la que dibuja el texto. Sin ella verás cuadros vacíos `□` o signos `?`.

Se usa **JetBrainsMono Nerd Font Mono**. La variante **Mono** hace que cada icono ocupe exactamente una celda, así no se enciman ni desalinean en el explorador, la barra de estado o el autocompletado.

**1. Instalar la fuente.** Desde PowerShell en Windows, en la carpeta del repositorio:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-font.ps1
```

El script descarga la última versión de [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts/releases) y la instala solo para tu usuario, sin permisos de administrador. Si prefieres hacerlo a mano: descarga `JetBrainsMono.zip` desde <https://www.nerdfonts.com/font-downloads>, descomprime, selecciona los archivos `JetBrainsMonoNerdFontMono-*.ttf` → clic derecho → **Instalar**.

**2. Seleccionarla en la terminal:**

- **Windows Terminal:** *Configuración → perfil **Ubuntu** → Apariencia → Tipo de fuente* → `JetBrainsMono Nerd Font Mono`. También puedes agregar esto al perfil en `settings.json`:
  ```json
  "font": { "face": "JetBrainsMono Nerd Font Mono", "size": 12 }
  ```
- **Terminal integrada de VS Code:** en `settings.json` de VS Code:
  ```json
  "terminal.integrated.fontFamily": "JetBrainsMono Nerd Font Mono"
  ```

**3. Cierra y vuelve a abrir la terminal** (todas sus ventanas) para que detecte la fuente nueva.

**Comprobar:** dentro de Neovim ejecuta `:lua print("\u{f07b} \u{e628} \u{f418} \u{f057}")`. Deberías ver una carpeta, el logo de TypeScript, una rama de git y un círculo con una X.

## 🗂 Estructura del proyecto

```
Configuracion-Nvim/
├── init.lua                 # Punto de entrada: define <leader> y carga los módulos
├── install.sh               # Instalador de Neovim + dependencias (Ubuntu/WSL)
├── install-font.ps1         # Instalador de la Nerd Font en Windows
├── lazy-lock.json           # Versiones exactas de cada plugin (reproducible)
├── .stylua.toml             # Estilo para formatear los archivos Lua
└── lua/
    ├── config/
    │   ├── options.lua      # Opciones del editor
    │   ├── keymaps.lua      # Atajos generales
    │   ├── autocmds.lua     # Comandos automáticos
    │   ├── highlights.lua   # Colores que completan el tema minimalist
    │   └── lazy.lua         # Arranque del gestor de plugins lazy.nvim
    └── plugins/             # Un archivo por área; cada uno devuelve sus plugins
        ├── ui.lua           # Tema, lualine, bufferline, guías, which-key
        ├── explorer.lua     # nvim-tree (explorador de archivos)
        ├── telescope.lua    # Buscador difuso
        ├── treesitter.lua   # Resaltado de sintaxis
        ├── lsp.lua          # LSP, Mason, diagnósticos y formateo
        ├── completion.lua   # Autocompletado y snippets
        ├── git.lua          # gitsigns, lazygit, fugitive, diffview
        ├── claude.lua       # Integración con Claude Code + snacks.nvim
        └── editor.lua       # Autopairs, emmet, tabular, terminal
```

## ⚙️ Opciones del editor

Definidas en [`lua/config/options.lua`](lua/config/options.lua):

| Opción | Valor | Efecto |
|---|---|---|
| `number` + `relativenumber` | activado | Número absoluto en la línea actual y relativo en las demás (útil para saltos tipo `5j`) |
| `tabstop` / `shiftwidth` | 4 (2 en JS/TS, HTML, CSS, JSON, YAML y Lua) | Ancho de la indentación |
| `expandtab` | activado | La tecla `Tab` inserta espacios |
| `clipboard` | `unnamedplus` | **Portapapeles global**: lo que copias con `y` se pega en Windows y viceversa (usa `win32yank` en WSL) |
| `termguicolors` | activado | Colores de 24 bits |
| `cursorline` | activado | Resalta la línea del cursor |
| `signcolumn` | `yes` | Columna lateral fija para errores y cambios de git |
| `ignorecase` + `smartcase` | activado | Búsquedas sin distinguir mayúsculas, salvo que escribas alguna |
| `inccommand` | `split` | Vista previa en vivo de `:%s/buscar/reemplazar/` |
| `undofile` | activado | El historial de deshacer se conserva al cerrar el archivo |
| `scrolloff` | 8 | Deja 8 líneas de margen al desplazarse |
| `splitright` / `splitbelow` | activado | Los nuevos splits se abren a la derecha / abajo |
| `foldmethod` | `expr` (Tree-sitter) | Plegado de código según la sintaxis (`za`, `zc`, `zo`, `zR`, `zM`) |
| `swapfile` / `backup` | desactivado | Sin archivos `.swp` ni backups |
| `mouse` | `a` | Ratón habilitado |
| `winborder` | `rounded` | Ventanas flotantes con bordes redondeados |

**Comandos automáticos** ([`lua/config/autocmds.lua`](lua/config/autocmds.lua)):

- Resalta brevemente el texto copiado.
- Al reabrir un archivo vuelve a la última posición del cursor.
- Elimina espacios sobrantes al final de las líneas al guardar (excepto Markdown).
- Usa indentación de 2 espacios en lenguajes web y Lua.
- Reajusta los splits al cambiar el tamaño de la terminal.

## 🏭 Gestor de plugins

Se usa **[lazy.nvim](https://github.com/folke/lazy.nvim)**, que reemplaza a vim-plug:

- Se instala solo la primera vez que abres Neovim.
- Carga diferida: cada plugin se carga cuando hace falta (al abrir un archivo, al pulsar su atajo o al ejecutar su comando), así el arranque es más rápido.
- `lazy-lock.json` guarda la versión exacta de cada plugin, así otra máquina instala exactamente las mismas versiones.
- Interfaz: `:Lazy` (actualizar con `U`, sincronizar con `S`, ver perfil de arranque con `P`).

## 🤓 Plugins instalados

### Apariencia — [`ui.lua`](lua/plugins/ui.lua)

| Plugin | Descripción |
|---|---|
| [minimalist](https://github.com/dikiaap/minimalist) | Tema de colores oscuro. Es el mismo de la configuración original. Como es de 2017, [`highlights.lua`](lua/config/highlights.lua) le añade, con su misma paleta, colores para ventanas flotantes, autocompletado, diagnósticos, Tree-sitter, diffs, Telescope, nvim-tree y guías de indentación |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Barra de estado: modo, rama de git, cambios, diagnósticos, ruta del archivo, servidores LSP activos, codificación, tipo de archivo y posición |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | Muestra los buffers abiertos como pestañas, con los errores LSP de cada una. Deja espacio para el explorador |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | Iconos por tipo de archivo (reemplaza a vim-devicons) |
| [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim) | Guías verticales de indentación y resaltado del bloque actual |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Al pulsar `\`, `g`, `[`, `]` o `<espacio>` y esperar, muestra un menú con los atajos disponibles |

### Explorador de archivos — [`explorer.lua`](lua/plugins/explorer.lua)

| Plugin | Descripción |
|---|---|
| [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) | Árbol de archivos lateral con iconos, estado de git y diagnósticos. Reemplaza a NERDTree con los mismos atajos. `nvim .` lo abre directamente |

Dentro del árbol: `Enter` abrir · `a` crear archivo o carpeta (termina en `/` para carpeta) · `d` borrar · `r` renombrar · `x`/`c`/`p` cortar, copiar y pegar · `H` mostrar u ocultar archivos ocultos · `R` refrescar · `g?` ayuda.

### Búsqueda — [`telescope.lua`](lua/plugins/telescope.lua)

| Plugin | Descripción |
|---|---|
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Buscador difuso de archivos, texto, buffers, ayuda, símbolos LSP, diagnósticos y más |
| [telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim) | Ordenamiento compilado en C: búsquedas mucho más rápidas |
| [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Librería de funciones Lua que necesita Telescope |

Dentro de Telescope: `Ctrl+j`/`Ctrl+k` moverse · `Enter` abrir · `Ctrl+v` abrir en split vertical · `Ctrl+x` en split horizontal · `Esc` cerrar.

### Sintaxis — [`treesitter.lua`](lua/plugins/treesitter.lua)

| Plugin | Descripción |
|---|---|
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Analiza el código con un parser real del lenguaje. Da resaltado preciso, indentación inteligente y plegado. Reemplaza a vim-javascript y cubre: bash, c, css, html, javascript, json, lua, markdown, php, python, scss, sql, toml, tsx, typescript, vim, vue, yaml y otros |

### LSP, diagnósticos y formateo — [`lsp.lua`](lua/plugins/lsp.lua)

El **LSP** (*Language Server Protocol*) da autocompletado inteligente, ir a la definición, renombrar, errores en tiempo real y otras funciones. Antes lo hacía coc.nvim y ahora lo hace el cliente nativo de Neovim.

| Plugin | Descripción |
|---|---|
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | Configuraciones listas para cada servidor de lenguaje |
| [mason.nvim](https://github.com/mason-org/mason.nvim) | Instalador de servidores LSP y formateadores (`:Mason`). Sustituye a `:CocInstall` |
| [mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) | Instala y activa automáticamente los servidores de la lista |
| [mason-tool-installer.nvim](https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim) | Instala automáticamente los formateadores |
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Formateo de código con la herramienta adecuada para cada lenguaje |
| [lazydev.nvim](https://github.com/folke/lazydev.nvim) | Autocompletado de la API de Neovim al editar esta configuración |

**Servidores LSP instalados automáticamente:**

| Servidor | Lenguajes |
|---|---|
| `ts_ls` | JavaScript, TypeScript, JSX/TSX |
| `html` | HTML |
| `cssls` | CSS, SCSS, Less |
| `jsonls` | JSON |
| `intelephense` | PHP / Laravel |
| `pyright` | Python |
| `bashls` | Bash / sh |
| `lua_ls` | Lua |

**Formateadores:** `prettier` (JS/TS, HTML, CSS, JSON, YAML, Markdown), `stylua` (Lua), `black` (Python), `shfmt` (Bash). Si un lenguaje no tiene formateador configurado se usa el del servidor LSP.

**Diagnósticos:** los errores y advertencias aparecen como texto al final de la línea y con iconos en la columna lateral. Sustituyen a Syntastic.

### Autocompletado — [`completion.lua`](lua/plugins/completion.lua)

| Plugin | Descripción |
|---|---|
| [blink.cmp](https://github.com/saghen/blink.cmp) | Menú de autocompletado rápido con sugerencias del LSP, rutas, snippets y palabras del buffer, documentación al lado y ayuda de firma de funciones. También completa la línea de comandos `:`. Reemplaza a deoplete y al completado de coc, con las **mismas teclas** (`Tab`, `Shift+Tab`, `Enter`, `Ctrl+Espacio`) |
| [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) | Colección de snippets para muchos lenguajes (por ejemplo `clg` → `console.log()` o `for`) |

### Git — [`git.lua`](lua/plugins/git.lua)

Cuatro herramientas que se complementan. Todos sus atajos empiezan con `\G`.

| Plugin | Descripción | Cuándo usarlo |
|---|---|---|
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Marca en la columna lateral las líneas añadidas, modificadas o borradas. Permite previsualizar, preparar (stage) o descartar cada bloque, o solo las líneas seleccionadas, y ver el *blame* | Mientras editas: revisar y preparar cambios puntuales |
| [lazygit](https://github.com/jesseduffield/lazygit) (vía [snacks.nvim](https://github.com/folke/snacks.nvim)) | Interfaz visual de git completa en una ventana flotante: stage, commits, ramas, rebase, stash, push/pull, todo con el teclado | Para el flujo de git diario (`\Gg`) |
| [vim-fugitive](https://github.com/tpope/vim-fugitive) | El comando `:Git` dentro de Neovim. Acepta cualquier subcomando de git (`:Git log`, `:Git blame`, `:Gdiffsplit`…) | Para comandos de git puntuales sin salir del editor |
| [diffview.nvim](https://github.com/sindrets/diffview.nvim) | Diffs lado a lado de todos los archivos modificados, historial de un archivo o rama, y una vista de 3 paneles para **resolver conflictos de merge** | Para revisar un conjunto de cambios o resolver conflictos |

También hay búsquedas de git con Telescope: archivos modificados, ramas y commits.

**Resolver un conflicto de merge con diffview:** ejecuta `\Gv`. Los archivos en conflicto aparecen en la lista. Ábrelo y elige la versión de cada conflicto con `\co` (la tuya), `\ct` (la entrante), `\ca` (ambas), `\cb` (la base común) o `dx` (ninguna). En mayúscula (`\cO`, `\cT`…) se aplica a todo el archivo. Usa `]x` y `[x` para saltar entre conflictos y `\Gq` para cerrar.

### Edición y terminal — [`editor.lua`](lua/plugins/editor.lua)

| Plugin | Descripción |
|---|---|
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs) | Cierra automáticamente `()`, `[]`, `{}`, `""` y `''`. Reemplaza a delimitMate |
| [emmet-vim](https://github.com/mattn/emmet-vim) | Expande abreviaturas HTML/CSS: escribe `div.card>ul>li*3` y pulsa `Ctrl+y` y luego `,` |
| [tabular](https://github.com/godlygeek/tabular) | Alinea texto por un carácter, por ejemplo `:Tabularize /=` o `:Tabularize /:` |
| [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim) | Terminal flotante que se abre y cierra con `Ctrl+\` |

### Claude Code — [`claude.lua`](lua/plugins/claude.lua)

| Plugin | Descripción |
|---|---|
| [claudecode.nvim](https://github.com/coder/claudecode.nvim) | Integración con Claude Code (ver [la sección siguiente](#-integración-con-claude-code)) |
| [snacks.nvim](https://github.com/folke/snacks.nvim) | Colección de utilidades de folke. Aquí solo se usan sus módulos de terminal (para Claude y lazygit) y `gitbrowse` |

> **Comentar código** no necesita plugin: Neovim lo trae integrado. `gcc` comenta o descomenta la línea, `gc` + movimiento o selección comenta un bloque (por ejemplo `gcap` comenta el párrafo).

## 🤖 Integración con Claude Code

[claudecode.nvim](https://github.com/coder/claudecode.nvim) implementa en Neovim el mismo protocolo (WebSocket + MCP) que usan las extensiones oficiales de Claude Code para VS Code y JetBrains. Con él:

- Claude **ve el archivo abierto y el texto que seleccionas** en tiempo real, sin que tengas que copiarlo.
- Claude puede **abrir archivos** en tu editor y leer los **diagnósticos del LSP** (errores y advertencias).
- Los cambios que propone Claude se abren como un **diff dentro de Neovim**. Puedes editar la propuesta antes de aceptarla.

### Uso

1. Pulsa `\Cc` y Claude Code se abre en un panel a la derecha. La primera vez te pedirá iniciar sesión.
2. Selecciona código en modo visual y pulsa `\Cs` para enviarlo como contexto. También puedes agregar el archivo actual con `\Cb`, o un archivo desde el explorador nvim-tree con `\Cs`.
3. Pídele algo a Claude. Cuando proponga un cambio se abre un diff:
   - **Aceptar:** `:w` o `\Ca`
   - **Rechazar:** `:q` o `\Cd`
4. Dentro del panel de Claude, `Esc` llega a Claude (por ejemplo, para interrumpirlo). Pulsa **`Esc` dos veces** para volver al modo normal de Neovim y moverte a otra ventana con `Ctrl+h`.

> Si prefieres ejecutar `claude` en otra terminal, Neovim igual publica la conexión. Dentro de Claude escribe `/ide` y elige **Neovim**.

### Atajos de Claude (`\C`)

| Atajo | Acción |
|---|---|
| `\Cc` | Abrir o cerrar Claude Code |
| `\Cf` | Enfocar el panel de Claude |
| `\CC` | Continuar la última conversación |
| `\Cr` | Elegir una conversación anterior para retomarla |
| `\Cm` | Elegir el modelo |
| `\Cb` | Agregar el archivo actual al contexto |
| `\Cs` | Enviar la selección (visual) o el archivo bajo el cursor (en nvim-tree) |
| `\Ca` / `\Cd` | Aceptar / rechazar el diff propuesto |
| `:w` / `:q` (en el diff) | Aceptar / rechazar el cambio de Claude |
| `\CD` | Cerrar todos los diffs pendientes |
| `Esc` (en el panel de Claude) | Se envía a Claude (por ejemplo, para interrumpirlo) |
| `Esc` `Esc` (en el panel de Claude) | Salir del panel al modo normal de Neovim |

Comandos: `:ClaudeCode`, `:ClaudeCodeSend`, `:ClaudeCodeAdd <archivo> [línea inicio] [línea fin]`, `:ClaudeCodeStatus`.

## ⌨️ Atajos de teclado

La tecla **`<leader>`** es `\` (la misma que tenías por defecto en `init.vim`). Pulsa `\` y espera medio segundo: which-key mostrará todas las opciones.

### ⚡ Resumen rápido

**Claude Code** (lista completa en [Atajos de Claude](#atajos-de-claude-c)):

| Atajo | Acción |
|---|---|
| `\Cc` | Abrir o cerrar Claude en un panel a la derecha |
| `\Cs` | Enviar la selección a Claude (en modo visual) |
| `\Cb` | Agregar el archivo actual al contexto |
| `:w` / `:q` en el diff | Aceptar / rechazar el cambio de Claude |
| `Esc` `Esc` | Salir del panel de Claude (un solo `Esc` se lo manda a Claude) |

**Git** (lista completa en [Git](#git-g)). Todos los atajos empiezan con `\G`; pulsa `\G` y espera para ver el menú:

| Plugin | Para qué | Atajo principal |
|---|---|---|
| **lazygit** | Interfaz visual de git en una ventana flotante | `\Gg` |
| **gitsigns** | Cambios en el margen; preparar (stage) o descartar por bloque | `\Gs`, `\Gp`, `]h` |
| **fugitive** | El comando `:Git` dentro de nvim | `\GG`, `\Gc`, `\GP` |
| **diffview** | Diffs, historial y resolución de conflictos de merge | `\Gv`, `\Gh` |

**Lo más usado del día a día:**

| Atajo | Acción |
|---|---|
| `\t` / `\g` | Buscar archivos / buscar texto en el proyecto |
| `Ctrl + t` | Mostrar u ocultar el explorador de archivos |
| `Shift + h` / `Shift + l` | Buffer anterior / siguiente |
| `gd` / `gr` / `K` | Ir a la definición / ver referencias / ver documentación |
| `\rn` / `\f` / `\a` | Renombrar / formatear / acciones de código |
| `Tab` / `Enter` | Elegir / aceptar una sugerencia de autocompletado |
| `Ctrl + \` | Terminal flotante |
| `gcc` | Comentar o descomentar la línea |

### Generales

| Atajo | Acción |
|---|---|
| `\w` / `\q` | Guardar / cerrar ventana |
| `Esc` (modo normal) | Quitar el resaltado de búsqueda |
| `Esc` (en terminal) | Pasar de la terminal a modo normal |
| `Ctrl + h/j/k/l` | Moverse entre ventanas (splits) |
| `Ctrl + flechas` | Cambiar el tamaño de la ventana |
| `Shift + l` / `Shift + h` | Buffer siguiente / anterior |
| `\x` | Cerrar el buffer actual |
| `Alt + j` / `Alt + k` | Mover la línea o selección abajo / arriba |
| `<` / `>` (visual) | Indentar sin perder la selección |
| `p` (visual) | Pegar sobre la selección sin perder lo copiado |
| `Ctrl + \` | Abrir o cerrar la terminal flotante |

### Explorador (igual que con NERDTree)

| Atajo | Acción |
|---|---|
| `\n` | Enfocar el explorador |
| `Ctrl + n` | Abrir el explorador |
| `Ctrl + t` | Mostrar u ocultar el explorador |
| `Ctrl + f` | Ubicar el archivo actual en el árbol |

### Telescope

| Atajo | Acción |
|---|---|
| `\t` | Buscar archivos |
| `\g` | Buscar texto en todo el proyecto (*live grep*) |
| `\b` | Buffers abiertos |
| `\h` | Buscar en la ayuda de Neovim |
| `\o` | Archivos recientes |
| `\/` | Buscar dentro del archivo actual |
| `\*` | Buscar la palabra bajo el cursor en el proyecto |
| `\k` | Listar todos los atajos |

### LSP (los mismos que tenías con coc)

| Atajo | Acción |
|---|---|
| `gd` | Ir a la definición |
| `gD` | Ir a la declaración |
| `gy` | Ir a la definición de tipo |
| `gi` | Ir a la implementación |
| `gr` | Ver referencias |
| `K` | Mostrar documentación |
| `Ctrl + k` (insertar) | Firma de la función |
| `[g` / `]g` | Diagnóstico anterior / siguiente |
| `\d` | Ver el diagnóstico de la línea en una ventana flotante |
| `\rn` | Renombrar símbolo en todo el proyecto |
| `\f` | Formatear el archivo o la selección |
| `\a` / `\ac` | Acciones de código (*quick fix*, importar, etc.) |
| `\cl` | Ejecutar Code Lens |
| `\ih` | Mostrar u ocultar *inlay hints* (tipos en línea) |

### Listas con `<espacio>` (equivalentes a CocList)

| Atajo | Acción |
|---|---|
| `Espacio a` | Todos los diagnósticos |
| `Espacio c` | Comandos |
| `Espacio o` | Símbolos del archivo (*outline*) |
| `Espacio s` | Símbolos del proyecto |
| `Espacio e` | Abrir Mason (antes: extensiones de coc) |
| `Espacio p` | Reanudar la última búsqueda |

### Autocompletado

| Atajo | Acción |
|---|---|
| `Tab` / `Shift + Tab` | Siguiente / anterior sugerencia. También salta entre los campos de un snippet |
| `Enter` | Aceptar la sugerencia seleccionada |
| `Ctrl + Espacio` | Abrir el menú o la documentación |
| `Ctrl + e` | Cerrar el menú |
| `Ctrl + b` / `Ctrl + f` | Desplazar la documentación |

### Git (`\G`)

| Atajo | Acción | Plugin |
|---|---|---|
| `\Gg` | Abrir **lazygit** | lazygit |
| `\Gl` | Log del repositorio | lazygit |
| `\Gf` | Historial del archivo actual | lazygit |
| `]h` / `[h` | Cambio siguiente / anterior | gitsigns |
| `\Gp` | Previsualizar el cambio | gitsigns |
| `\Gs` | Preparar (stage) el cambio, o las líneas seleccionadas en modo visual | gitsigns |
| `\GS` | Preparar el archivo completo | gitsigns |
| `\Gr` / `\GR` | Descartar el cambio / todos los cambios del archivo | gitsigns |
| `\Gb` | *Blame* de la línea | gitsigns |
| `\GB` | Mostrar u ocultar el *blame* en línea | gitsigns |
| `\Gd` | Diff del archivo | gitsigns |
| `ih` | Objeto de texto "bloque cambiado" (`vih`, `dih`…) | gitsigns |
| `\GG` | Estado de git (`:Git`) | fugitive |
| `\Gc` | Commit | fugitive |
| `\GP` / `\Gu` | Push / pull | fugitive |
| `\Gv` | Ver todos los cambios / resolver conflictos | diffview |
| `\Gh` | Historial del archivo con diffs | diffview |
| `\GH` | Historial de la rama | diffview |
| `\Gq` | Cerrar diffview | diffview |
| `\Gt` | Archivos modificados | telescope |
| `\Go` | Cambiar de rama | telescope |
| `\GL` | Lista de commits | telescope |
| `\Gw` | Abrir el archivo o la selección en GitHub | snacks |

## 🧰 Comandos útiles

| Comando | Descripción |
|---|---|
| `:Lazy` | Gestor de plugins (instalar, actualizar, limpiar) |
| `:Mason` | Instalar o desinstalar servidores LSP y formateadores |
| `:Format` | Formatear el buffer |
| `:FormatToggle` | Activar o desactivar el formateo automático al guardar (desactivado por defecto) |
| `:OR` | Organizar imports |
| `:ConformInfo` | Ver qué formateador se usa en el archivo |
| `:checkhealth` | Diagnóstico general de la instalación |
| `:checkhealth vim.lsp` | Estado de los servidores LSP |
| `:TSUpdate` | Actualizar los parsers de Tree-sitter |
| `:Tabularize /x` | Alinear por el carácter `x` |
| `:Git <subcomando>` | Cualquier comando de git (fugitive) |
| `:DiffviewOpen` / `:DiffviewFileHistory` | Diffs e historial (diffview) |
| `:ClaudeCode` / `:ClaudeCodeStatus` | Abrir Claude Code / ver el estado de la conexión |

## 🎨 Personalización

- **Agregar un lenguaje:** añade su servidor a la tabla `servers` en [`lua/plugins/lsp.lua`](lua/plugins/lsp.lua) (los nombres están en `:Mason` o en la [lista de lspconfig](https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md)) y su parser a `parsers` en [`lua/plugins/treesitter.lua`](lua/plugins/treesitter.lua).
- **Agregar un formateador:** añádelo a `tools` y a `formatters_by_ft` en `lsp.lua`.
- **Cambiar el tema:** agrega el plugin del tema en `ui.lua` y cambia `vim.cmd.colorscheme("minimalist")`.
- **Agregar un plugin:** crea un archivo nuevo en `lua/plugins/` que devuelva `return { { "usuario/repositorio", opts = {} } }`. lazy.nvim lo detecta solo.
- **Cambiar la tecla leader:** edita `vim.g.mapleader` en [`init.lua`](init.lua).

## 🔄 Cambios respecto a la versión anterior (init.vim)

| Antes (`init.vim`) | Ahora (`init.lua`) | Motivo |
|---|---|---|
| vim-plug | lazy.nvim | Carga diferida, archivo de versiones (*lockfile*) y autoinstalación |
| coc.nvim | LSP nativo + Mason + blink.cmp | Integrado en Neovim, más rápido y sin depender de un proceso de Node para todo. Se conservaron los atajos |
| deoplete.nvim | (eliminado) | Duplicaba el autocompletado de coc y podía entrar en conflicto con él |
| syntastic | Diagnósticos nativos del LSP | Syntastic está obsoleto y duplicaba los diagnósticos de coc |
| NERDTree + nerdtree-syntax-highlight + vim-devicons | nvim-tree + nvim-web-devicons | Escrito en Lua, iconos y colores incluidos, integración con git y diagnósticos |
| vim-javascript | nvim-treesitter | Resaltado preciso para todos los lenguajes, no solo JS |
| delimitMate | nvim-autopairs | Integración con Tree-sitter y el autocompletado |
| popup.nvim | (eliminado) | Telescope ya no lo necesita |
| `set paste` / `pastetoggle` | (eliminado) | `paste` desactivaba la indentación y los atajos en modo insertar. `pastetoggle` ya no existe desde Neovim 0.10 y daba error. Neovim pega bien sin ellos |
| `set go+=a`, `t_Co`, `statusline` manual | (eliminado) | Sin efecto en Neovim, o reemplazado por lualine |
| Variables de `vim-blade` | (eliminado) | El plugin no estaba instalado. Para PHP/Blade ahora están `intelephense` y Tree-sitter |
| — | gitsigns, lazygit, fugitive, diffview | Integración completa con git |
| — | claudecode.nvim + snacks.nvim | Integración con Claude Code |
| — | which-key, indent-blankline, toggleterm, conform, telescope-fzf-native | Otras funciones nuevas |

## 🩺 Solución de problemas

- **Se ven cuadros o signos `?` en vez de iconos:** la terminal no usa una Nerd Font (ver [Fuente con iconos](#fuente-con-iconos-en-windows-terminal)). Si ya la instalaste, cierra **todas** las ventanas de la terminal y vuelve a abrirla.
- **Los iconos se ven cortados o encimados:** estás usando la variante sin `Mono` (`JetBrainsMono Nerd Font`). Cambia a `JetBrainsMono Nerd Font Mono`.
- **`Ctrl+v` pega en vez de entrar en modo visual de bloque:** Windows Terminal usa `Ctrl+v` para pegar. En Neovim usa **`Ctrl+q`**, que hace lo mismo que `Ctrl+v`, o quita ese atajo en la configuración de Windows Terminal.
- **No copia o pega con Windows:** verifica que `win32yank.exe` esté en el PATH con `which win32yank.exe` y revisa `:checkhealth provider`.
- **Un servidor LSP no arranca:** abre `:Mason` para ver si se instaló y `:checkhealth vim.lsp` para ver su estado. Los servidores basados en npm necesitan `node`.
- **`\Cc` no abre Claude:** comprueba que `claude --version` funcione en la terminal. Si Claude abre pero no ve tus archivos, revisa `:ClaudeCodeStatus`, o escribe `/ide` dentro de Claude y elige Neovim.
- **`\Gg` no abre lazygit:** comprueba `lazygit --version`; si no está, vuelve a ejecutar `bash install.sh`.
- **Error al compilar parsers:** comprueba que existan `gcc` y `tree-sitter` (`tree-sitter --version`) y luego ejecuta `:TSUpdate`.
- **Restaurar la configuración anterior:** `init.vim` sigue en el historial de git: `git show d1e2d35:init.vim`.
