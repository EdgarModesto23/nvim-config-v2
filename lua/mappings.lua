require "nvchad.mappings"
local harpoon = require("harpoon")

harpoon:setup()

-- add yours here
--
local M = {}

M.general = {
  n = {
    ["<C-h"] = {"<cmd> TmuxNavigateLeft<CR>", "window left"},
    ["<C-l"] = {"<cmd> TmuxNavigateRight<CR>", "window right"},
    ["<C-j"] = {"<cmd> TmuxNavigateDown<CR>", "window down"},
    ["<C-k"] = {"<cmd> TmuxNavigateUp<CR>", "window up"},
  }
}

local map = vim.keymap.set


vim.api.nvim_set_keymap('n', '<leader>ca', '<cmd>lua vim.lsp.buf.code_action()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>lf', '<cmd>lua vim.diagnostic.open_float()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>lN', '<cmd>lua vim.diagnostic.goto_prev()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>ln', '<cmd>lua vim.diagnostic.goto_next()<CR>', { noremap = true, silent = true })
-- The following command requires plug-ins "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim", and optionally "kyazdani42/nvim-web-devicons" for icon support
-- vim.api.nvim_set_keymap('n', '<leader>dd', '<cmd>Telescope diagnostics<CR>', { noremap = true, silent = true })
-- If you don't want to use the telescope plug-in but still want to see all the errors/warnings, comment out the telescope line and uncomment this:
vim.api.nvim_set_keymap('n', '<leader>dd', '<cmd>lua vim.diagnostic.setloclist()<CR>', { noremap = true, silent = true })


map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "..", function () harpoon:list():add()end, {desc = "Add buffer to harpoon"})
map("n", ".l", function () harpoon.ui:toggle_quick_menu(harpoon:list()) end, {desc = "Toggle harpoon list"})
map("n", ".a", function () harpoon:list():prev()end, {desc = "Previous buffer"})
map("n", ".f", function () harpoon:list():next()end, {desc = "Next buffer"})
map("n", ".q", function () harpoon:list():select(1) end, {desc = "Buffer 1"})
map("n", ".w", function () harpoon:list():select(2) end, {desc = "Buffer 2"})
map("n", ".e", function () harpoon:list():select(3) end, {desc = "Buffer 3"})
map("n", ".r", function () harpoon:list():select(4) end, {desc = "Buffer 4"})

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
--
return M
