-- ============================================================================
--  Autocompletado: blink.cmp (reemplaza a deoplete y al completado de coc)
--  Teclas iguales a las que tenias con coc:
--    <Tab> / <S-Tab>  siguiente / anterior sugerencia
--    <CR>             aceptar la sugerencia seleccionada
--    <C-space>        abrir el menu de sugerencias
-- ============================================================================
return {
  {
    "saghen/blink.cmp",
    version = "1.*", -- descarga el binario precompilado del buscador difuso
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = { "rafamadriz/friendly-snippets" }, -- coleccion de snippets
    opts = {
      keymap = {
        preset = "none",
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<CR>"] = { "accept", "fallback" },
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"] = { "hide", "fallback" },
        ["<Up>"] = { "select_prev", "fallback" },
        ["<Down>"] = { "select_next", "fallback" },
        ["<C-b>"] = { "scroll_documentation_up", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      },
      appearance = { nerd_font_variant = "mono" },
      completion = {
        -- nada preseleccionado: <CR> solo acepta si elegiste algo con <Tab>
        list = { selection = { preselect = false, auto_insert = true } },
        menu = { border = "rounded" },
        documentation = { auto_show = true, auto_show_delay_ms = 300, window = { border = "rounded" } },
      },
      signature = { enabled = true, window = { border = "rounded" } },
      sources = { default = { "lazydev", "lsp", "path", "snippets", "buffer" },
        providers = {
          lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
        },
      },
      cmdline = { keymap = { preset = "inherit" }, completion = { menu = { auto_show = true } } },
      fuzzy = { implementation = "prefer_rust_with_warning" },
    },
  },
}
