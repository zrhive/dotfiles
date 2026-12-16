-- disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- set mapleader early
vim.g.mapleader = " "

-- load the rest of configs --
-- for helper functions
require("utils")
-- load all .lua in current dir
require("utils.helpers").require_all()
-- plugins via vim.pack
require("pack")
