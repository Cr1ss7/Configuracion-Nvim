-- ============================================================================
--  LSP nativo de Neovim + Mason + formateo
--  (reemplaza a coc.nvim y syntastic, manteniendo los mismos atajos)
-- ============================================================================

-- Servidores de lenguaje que Mason instala automaticamente.
-- Agrega o quita lenguajes aqui (nombres: https://mason-registry.dev).
local servers = {
  lua_ls = {},
  ts_ls = {}, -- JavaScript / TypeScript
  html = {},
  cssls = {},
  jsonls = {},
  pyright = {}, -- Python
  bashls = {},
  intelephense = {}, -- PHP / Laravel
}

-- Formateadores y herramientas extra que tambien instala Mason
local tools = { "prettier", "stylua", "black", "shfmt" }

-- Atajos que se activan solo cuando un servidor LSP se conecta al buffer
local function on_attach(args)
  local buf = args.buf
  local client = vim.lsp.get_client_by_id(args.data.client_id)
  local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = buf, silent = true, nowait = true, desc = desc })
  end
  local tb = function(name) return function() require("telescope.builtin")[name]() end end

  -- Navegacion (mismos atajos que tenias con coc)
  map("n", "gd", vim.lsp.buf.definition, "Ir a la definicion")
  map("n", "gD", vim.lsp.buf.declaration, "Ir a la declaracion")
  map("n", "gy", vim.lsp.buf.type_definition, "Ir a la definicion de tipo")
  map("n", "gi", vim.lsp.buf.implementation, "Ir a la implementacion")
  map("n", "gr", tb("lsp_references"), "Ver referencias")
  map("n", "K", function() vim.lsp.buf.hover() end, "Documentacion")
  map("i", "<C-k>", vim.lsp.buf.signature_help, "Firma de la funcion")

  -- Acciones
  map("n", "<leader>rn", vim.lsp.buf.rename, "Renombrar simbolo")
  map({ "n", "x" }, "<leader>a", vim.lsp.buf.code_action, "Acciones de codigo")
  map("n", "<leader>ac", vim.lsp.buf.code_action, "Acciones de codigo")
  map("n", "<leader>cl", vim.lsp.codelens.run, "Ejecutar Code Lens")

  -- Resalta las otras apariciones del simbolo bajo el cursor (como coc)
  if client and client:supports_method("textDocument/documentHighlight") then
    local hl = vim.api.nvim_create_augroup("UserLspHighlight" .. buf, { clear = true })
    vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
      group = hl, buffer = buf, callback = vim.lsp.buf.document_highlight,
    })
    vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "BufLeave" }, {
      group = hl, buffer = buf, callback = vim.lsp.buf.clear_references,
    })
  end

  -- Pistas en linea (tipos de parametros, etc.). Alternar con <leader>ih
  if client and client:supports_method("textDocument/inlayHint") then
    map("n", "<leader>ih", function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
    end, "Alternar inlay hints")
  end
end

return {
  -- Mason: instalador de servidores LSP, formateadores y linters  (:Mason)
  {
    "mason-org/mason.nvim",
    lazy = false, -- mason recomienda no diferir su carga (agrega sus binarios al PATH)
    keys = { { "<space>e", "<cmd>Mason<CR>", desc = "Mason (servidores/herramientas)" } },
    opts = { ui = { border = "rounded" } },
  },

  -- Instala automaticamente las herramientas de la lista "tools"
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    event = "VeryLazy",
    dependencies = { "mason-org/mason.nvim" },
    opts = { ensure_installed = tools, run_on_start = true },
  },

  -- Configuracion de los servidores LSP
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      -- Aspecto de los diagnosticos (errores, advertencias...)
      vim.diagnostic.config({
        severity_sort = true,
        virtual_text = { prefix = "●", spacing = 2 },
        float = { border = "rounded", source = true },
        underline = true,
        update_in_insert = false,
        -- Iconos Nerd Font escritos como codigos \u{...} para que no se pierdan al editar
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = "\u{f057} ",
            [vim.diagnostic.severity.WARN] = "\u{f071} ",
            [vim.diagnostic.severity.INFO] = "\u{f05a} ",
            [vim.diagnostic.severity.HINT] = "\u{f0335} ",
          },
        },
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
        callback = on_attach,
      })

      -- Capacidades de autocompletado (blink.cmp) para todos los servidores
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
      for name, cfg in pairs(servers) do
        if next(cfg) then vim.lsp.config(name, cfg) end
      end

      -- Instala los servidores que falten y los activa automaticamente
      require("mason-lspconfig").setup({
        ensure_installed = vim.tbl_keys(servers),
        automatic_enable = true,
      })

      -- :OR -> organizar imports (equivalente al comando :OR de coc)
      vim.api.nvim_create_user_command("OR", function()
        vim.lsp.buf.code_action({ context = { only = { "source.organizeImports" }, diagnostics = {} }, apply = true })
      end, { desc = "Organizar imports" })
    end,
  },

  -- Autocompletado y tipos de la API de Neovim al editar esta configuracion
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = { library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } } },
  },

  -- Formateo de codigo (prettier, stylua, black, shfmt o el propio LSP)
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = { "ConformInfo", "Format", "FormatToggle" },
    keys = {
      {
        "<leader>f",
        function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
        mode = { "n", "x" },
        desc = "Formatear archivo/seleccion",
      },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "black" },
        sh = { "shfmt" },
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        vue = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
      },
      -- Formatear al guardar: desactivado por defecto, se activa con :FormatToggle
      format_on_save = function()
        if vim.g.autoformat then return { timeout_ms = 1000, lsp_format = "fallback" } end
      end,
    },
    config = function(_, opts)
      require("conform").setup(opts)
      vim.api.nvim_create_user_command("Format", function()
        require("conform").format({ async = true, lsp_format = "fallback" })
      end, { desc = "Formatear el buffer" })
      vim.api.nvim_create_user_command("FormatToggle", function()
        vim.g.autoformat = not vim.g.autoformat
        vim.notify("Formatear al guardar: " .. (vim.g.autoformat and "activado" or "desactivado"))
      end, { desc = "Alternar formateo al guardar" })
    end,
  },
}
