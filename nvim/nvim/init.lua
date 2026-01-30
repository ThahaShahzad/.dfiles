-- 1. Bootstrap Lazy.nvim (this part usually already exists in your file)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- 2. Setup plugins
require("lazy").setup({
  -- Add the RRethy/base16-nvim plugin here
  {
    "RRethy/base16-nvim",
    config = function()
      -- This initializes Matugen's integration with the colorscheme
      require("matugen").setup()
    end,
  },

  -- Add any other plugins below...
})

