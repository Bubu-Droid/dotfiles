return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },

  opts = {
    formatters_by_ft = {
      html = { "prettierd" },
      css = { "prettierd" },
      javascript = { "prettierd" },
      htmldjango = { "djlint" },
      python = { "ruff_format", "ruff_fix", "ruff_organize_imports" },
      lua = { "stylua" },
      tex = { "tex-fmt" },
      sh = { "shfmt" },
      markdown = { "rumdl" },
      c = { "clang-format" },
      cpp = { "clang-format" },
      cmake = { "cmake_format" },
      json = { "prettierd" },
      -- r = { "r-styler" },
      yaml = { "yamlfmt" },
      toml = function(bufnr)
        local filename = vim.api.nvim_buf_get_name(bufnr)
        if filename:match("pyproject%.toml$") then
          return { "pyproject-fmt" }
        else
          return { "tombi" }
        end
      end,
    },
    format_on_save = {
      lsp_fallback = true,
      async = false,
      timeout_ms = 1500,
    },
  },
}
