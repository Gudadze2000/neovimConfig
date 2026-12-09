return { -- Highlight, edit, and navigate code
  'nvim-treesitter/nvim-treesitter',
  build = ':TSUpdate',
  -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
  lazy = false,
  config = function ()
    require('nvim-treesitter').install{  
    ensure_installed = {
      'lua',
      'python',
      'javascript',
      'typescript',
      'vimdoc',
      'vim',
      'regex',
      'terraform',
      'sql',
      'dockerfile',
      'toml',
      'json',
      'java',
      'groovy',
      'go',
      'gitignore',
      'graphql',
      'yaml',
      'make',
      'cmake',
      'markdown',
      'markdown_inline',
      'bash',
      'tsx',
      'css',
      'html',
    },
  }
  
  vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
      if pcall(vim.treesitter.start, args.buf) then
        -- Fold by treesitter nodes only when a parser is available, otherwise fall back to manual
        vim.wo[0][0].foldmethod = 'expr'
        vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
      else
        vim.wo[0][0].foldmethod = 'manual'
      end
    end,
  })
  end,

}
