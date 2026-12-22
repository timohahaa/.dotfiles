vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

require('colorschemes/catppuccin')
require('colorschemes/monet')
require('colorschemes/kanagawa')
require('colorschemes/tokyonight')
require('colorschemes/rose-pine')
require('colorschemes/nightfox')
require('colorschemes/material')
require('colorschemes/nightcity')

vim.cmd.colorscheme "nightcity-mix"
