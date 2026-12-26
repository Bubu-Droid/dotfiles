return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile" },

  config = function()
    local lint = require("lint")

    lint.linters_by_ft = {
      html = { "markuplint" },
      htmldjango = { "djlint" },
      css = { "stylelint" },
      javascript = { "eslint_d" },
      python = { "ruff" },
      cmake = { "cmake_lint" },
      -- lua = { "selene" },
      sh = { "shellcheck" },
      markdown = { "rumdl" },
      -- r = { "lintr" },
      -- yaml = { "yamllint" }, -- trust me bro
    }

    local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

    vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
      group = lint_augroup,
      callback = function(args)
        local ft = vim.bo.filetype
        if ft ~= "yaml" then
          lint.try_lint()
        else
          local filename = vim.api.nvim_buf_get_name(args.buf)
          if filename:match("%.github/workflows/.*%.ya?ml$") then
            lint.try_lint({ "actionlint", "zizmor" })
            -- print("linting action file")
          else
            lint.try_lint({ "yamllint" })
            -- print("linting normal file")
          end
        end
      end,
    })
  end,
}
