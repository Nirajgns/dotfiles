return {
  'catppuccin/nvim',
  name = 'catppuccin',
  enabled = false,
  config = function()
    require('catppuccin').setup({
      -- Main theme variant
      flavour = 'mocha',

      -- Terminal colors follow the Catppuccin palette
      term_colors = true,

      -- Floating window appearance
      float = {
        transparent = true,
        solid = true,
      },

      -- Slightly darker Mocha background.
      -- base: main editor background
      -- mantle: secondary UI background
      -- crust: darkest UI background
      color_overrides = {
        mocha = {
          base = '#0f0f15',
          mantle = '#101019',
          crust = '#18181f',
        },
      },

      -- Remove visible vertical borders between windows.
      -- Both highlight groups are included for compatibility
      -- with different Neovim versions and plugins.
      custom_highlights = function(colors)
        return {
          WinSeparator = {
            fg = colors.base,
            bg = colors.base,
          },

          VertSplit = {
            fg = colors.base,
            bg = colors.base,
          },

          -- Neo-tree window separator
          NeoTreeWinSeparator = {
            fg = colors.base,
            bg = colors.base,
          },
        }
      end,

      -- Syntax highlighting styles
      styles = {
        comments = { 'italic' },
        conditionals = { 'italic' },
        loops = { 'italic' },
        functions = { 'italic' },
        strings = { 'italic' },
        types = { 'italic' },
      },

      -- Plugin integrations
      integrations = {
        -- Telescope
        telescope = {
          enabled = true,
          style = 'nvchad',
        },

        -- Snacks.nvim
        snacks = true,

        -- Blink completion
        blink_cmp = true,

        -- Neo-tree
        neotree = true,
      },
    })
  end,
}
