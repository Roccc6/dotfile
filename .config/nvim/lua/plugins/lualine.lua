vim.pack.add({
  { src = 'https://github.com/nvim-lualine/lualine.nvim' },
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
}, { confirm = false })

require('lualine').setup({
  options = {
    theme = 'catppuccin-nvim',
    globalstatus = true,
    section_separators = '',
    component_separators = '',
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = { 'branch', 'diff' },
    lualine_c = {
      {
        'filename',
        path = 1,
      },
    },
    lualine_x = {
      {
        'diagnostics',
        sources = { 'nvim_diagnostic' },
      },
      'filetype',
      'encoding',
      'fileformat',
    },
    lualine_y = { 'progress' },
    lualine_z = { 'location' },
  },
})
