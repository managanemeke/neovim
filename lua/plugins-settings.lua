--- mason

require("mason").setup({
  ui = {
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗",
    }
  }
})

---

--- lsp

local on_attach = function(client, bufnr)
  vim.keymap.set(
    'n',
    '<leader>ngd',
    vim.lsp.buf.definition,
    {
      buffer = bufnr,
      desc = "Navigate: Go to Definition",
    }
  )
end
vim.lsp.config('pylsp', {
  cmd = { 'pylsp' },
  filetypes = { 'python' },
  root_markers = {
    'pyproject.toml',
    'setup.py',
    'setup.cfg',
    'requirements.txt',
    'Pipfile',
    '.git',
  },
  on_attach = on_attach,
})
vim.lsp.enable('pylsp')

vim.lsp.config('volt_lsp', {
  cmd = { 'volt-lsp' },
  filetypes = {
    'typescript',
    'javascript',
    'typescriptreact',
    'javascriptreact',
    'json',
  },
  root_markers = {
    'package.json',
    'tsconfig.json',
    '.git',
  },
  single_file_support = true,
  on_error = function(code, err)
    if code == vim.lsp.client_errors.INVALID_SERVER_MESSAGE then
      return
    end
    vim.notify(
      vim.inspect(err),
      vim.log.levels.ERROR
    )
  end,
})
vim.lsp.enable('volt_lsp')

---

--- cmp

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)
vim.o.completeopt = 'menuone,noselect'
local luasnip = require 'luasnip'
local cmp = require 'cmp'
cmp.setup {
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  sources = {
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
    { name = 'path' },
    {
      name = 'buffer', option = {
        get_bufnrs = function()
          return vim.api.nvim_list_bufs()
        end
      },
    },
  },
}

---

