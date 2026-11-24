return {
  'folke/noice.nvim',
  config = function(_, opts)
    -- Check if running in a GUI, then slightly defer loading
    if vim.g.neovide or vim.g.gnvim then
      vim.defer_fn(function()
        require('noice').setup(opts)
      end, 200) -- Delays setup by 200ms to bypass the strict check safely
    else
      require('noice').setup(opts)
    end
  end,
}
