return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  dependencies = { "mason-org/mason-lspconfig.nvim", opts = {} },

  opts = {
    ensure_installed = {
      -- LSPs
      "html-lsp", -- html
      "css-lsp", -- css
      "typescript-language-server", -- js
      "emmet-language-server", -- emmet
      "django-template-lsp", -- htmldjango
      -- "django-language-server", -- django-python
      "basedpyright", -- python
      "lua-language-server", -- lua
      "texlab", -- latex
      "bash-language-server", -- bash
      "rumdl", -- markdown
      "clangd", -- c and cpp
      "neocmakelsp", -- cmake
      "jsonls", -- json
      "r-languageserver", -- r
      "gh-actions-language-server", -- yaml
      "yaml-language-server", -- yaml
      "tombi", -- toml

      -- formatters
      "prettierd", -- web-dev, json
      "djlint", -- htmldjango
      "ruff", -- python
      "stylua", -- lua
      "tex-fmt", -- latex
      "shfmt", -- bash
      "clang-format", -- c and cpp
      "cmakelang", -- cmake
      -- "styler", -- r
      "yamlfmt", -- yaml
      "tombi", -- toml
      "pyproject-fmt", -- toml

      -- linters
      "markuplint", -- html
      "djlint", -- htmldjango
      "stylelint", -- css
      "eslint_d", -- web-dev
      "ruff", -- python
      -- "selene", -- lua
      -- "chktex", -- latex
      "shellcheck", -- bash
      -- "clangtidy" -- c and cpp
      -- we don't really need a linter for json
      -- "lintr", -- r
      "yamllint", -- yaml
      "actionlint", -- yaml
      "zizmor", -- yaml
    },
  },
}
