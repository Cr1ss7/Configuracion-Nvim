-- ============================================================================
--  Tree-sitter: resaltado de sintaxis, indentacion y plegado precisos
--  (reemplaza a vim-javascript y cubre todos los lenguajes de la lista)
-- ============================================================================
local parsers = {
  "bash", "c", "css", "diff", "dockerfile", "gitignore", "html", "javascript", "jsdoc",
  "json", "lua", "luadoc", "markdown", "markdown_inline", "php", "python", "query",
  "regex", "scss", "sql", "toml", "tsx", "typescript", "vim", "vimdoc", "vue", "yaml",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- Instala (compila) los parsers que falten. Se hace en segundo plano.
      require("nvim-treesitter").install(parsers)

      -- Activa tree-sitter en cualquier archivo que tenga parser instalado
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
        callback = function(args)
          if pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
