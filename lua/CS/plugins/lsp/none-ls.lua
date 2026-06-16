local ok, null_ls = pcall(require, "null-ls")
if not ok then return end

local formatting = null_ls.builtins.formatting
local augroup = vim.api.nvim_create_augroup("LspFormatting", {})

-- from none-ls-extras
local eslint_d = require("none-ls.diagnostics.eslint_d")

null_ls.setup({
  sources = {
    formatting.prettier,
    formatting.stylua,
    eslint_d.with({
      condition = function(utils)
        return utils.root_has_file(".eslintrc.js")
      end,
    }),
  },

  on_attach = function(client, bufnr)
    if client.supports_method("textDocument/formatting") then
      vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = augroup,
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.format({
            filter = function(c) return c.name == "null-ls" end,
            bufnr = bufnr,
          })
        end,
      })
    end
  end,
})
