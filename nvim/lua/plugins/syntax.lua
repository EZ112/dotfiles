return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  opts = {
    parsers = {
      'lua',
      'regex',
      'bash',
      'typescript',
      'tsx',
      'javascript',
      'html',
      'css',
      'json',
      'markdown',
      'markdown_inline',
    },
    filetypes = {
      'lua',
      'bash',
      'sh',
      'typescript',
      'typescriptreact',
      'javascript',
      'javascriptreact',
      'html',
      'css',
      'json',
      'markdown',
    },
    indent = true,
  },
  config = function(_, opts)
    require('nvim-treesitter').install(opts.parsers)

    vim.api.nvim_create_autocmd('FileType', {
      pattern = opts.filetypes,
      callback = function()
        vim.treesitter.start()
        if opts.indent then
          vim.bo.indentexpr = 'v:lua.require\'nvim-treesitter\'.indentexpr()'
        end
      end,
    })
  end,
}
