return {
  'OXY2DEV/markview.nvim',
  ft = { 'md', 'markdown', '.md' },
  dependencies = {
    'nvim-treesitter/nvim-treesitter',
  },
  opts = {
    preview = {
      filetypes = { 'markdown', 'html' },
      ignore_buftypes = { 'nofile' },
      modes = { 'n', 'no', 'c', 'i' },
      -- Reveal raw markdown around the cursor in insert mode
      hybrid_modes = { 'i' },
      -- Restrict the raw markdown reveal to the cursor line instead of the whole block
      linewise_hybrid_mode = true,
    },
    markdown = {
      headings = {
        shift_width = 2,
        org_indent = true,
        org_indent_wrap = true,
        heading_1 = {
          style = 'label',
          icon = '⬤ ',
        },
        heading_2 = {
          style = 'label',
          icon = ' ⬤ ⬤ ',
        },
        heading_3 = {
          style = 'label',
          icon = ' ⬤ ⬤ ⬤ ',
        },
        heading_4 = {
          style = 'label',
          icon = ' ⬤ ⬤ ⬤ ⬤ ',
        },
        heading_5 = {
          style = 'label',
          icon = ' ⬤ ⬤ ⬤ ⬤ ⬤ ',
        },
        heading_6 = {
          style = 'label',
          icon = '⬤ ⬤ ⬤ ⬤ ⬤ ⬤ ',
        },
      },
    },
  },
}
