return {
  -- Add base16 colorscheme with matugen integration
  {
    "RRethy/base16-nvim",
    priority = 1000,
    config = function()
      -- Load the matugen color configuration
      require("matugen").setup()
    end,
  },
}
