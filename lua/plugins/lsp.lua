return {
  {
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = {
      'mason-org/mason-lspconfig.nvim',
    },
    config = function()
      require('mason-lspconfig').setup({
        ensure_installed = {},
        automatic_enable = true,
      })
    end,
  },
  {

    'mason-org/mason.nvim',
    cmd = 'Mason',
    keys = { { '<Leader>cm', '<Cmd>Mason<CR>', desc = 'Mason' } },
    build = ':MasonUpdate',
    opts = {
      ui = {
        icons = { package_installed = '✓', package_pending = '➜', package_uninstalled = '✗' },
      },
      github = { download_url_template = 'https://gh-proxy.org/https://github.com/%s/releases/download/%s/%s' }, -- https://wget.la/
      ensure_installed = {},
    },

    ---@param opts MasonSettings | {ensure_installed: string[]}
    config = function(_, opts)
      require('mason').setup(opts)
      local mr = require('mason-registry')
      mr:on('package:install:success', function()
        vim.defer_fn(function()
          require('lazy.core.handler.event').trigger({
            event = 'FileType',
            buf = vim.api.nvim_get_current_buf(),
          })
        end, 100)
      end)
      mr.refresh(function()
        for _, tool in ipairs(opts.ensure_installed) do
          local p = mr.get_package(tool)
          if not p:is_installed() then
            p:install()
          end
        end
      end)
    end,
  },
  {
    'folke/lazydev.nvim',
    ft = 'lua',
    cmd = 'LazyDev',
    opts = {
      library = {
        -- { path = 'lazy.nvim' },
        -- Load LuaLS's bundled luv types when `vim.uv` is found (Neovim < 0.12).
        { path = '${lua_ls}/luv/library', words = { 'vim%.uv' } },
        { path = 'snacks.nvim', words = { 'Snacks' } },
        -- Load nvim-lspconfig's generated types for `lspconfig.settings.*` annotations.
        { path = 'nvim-lspconfig/lua/lspconfig/types/lsp', words = { 'lspconfig%.settings%.' } },
      },
    },
  },
}
