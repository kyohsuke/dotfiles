-- vim: expandtab softtabstop=2 shiftwidth=2
-- vim: foldmethod=marker

-- Neovide specific
vim.g.neovide_padding_left = 8
vim.g.neovide_padding_right = 8
vim.g.neovide_hide_mouse_when_typing = true
vim.g.neovide_remember_window_size = false
vim.g.neovide_opacity = 0.9

-- Fonts
vim.opt.guifont     = 'Cica:h14'
vim.opt.guifontwide = 'Cica-Regular:h14'

-- copy & paste
local function copy() vim.cmd([[normal! "+y]]) end
local function paste() vim.api.nvim_paste(vim.fn.getreg("+"), true, -1) end
vim.keymap.set("v", "<D-c>", copy, { silent = true, desc = "Copy" })
vim.keymap.set({ "n", "i", "v", "c", "t" }, "<D-v>", paste, { silent = true, desc = "Paste" })

vim.api.nvim_create_autocmd("FocusGained", {
  pattern = "*",
  callback = function()
    vim.g.neovide_opacity = 0.9
  end,
})

vim.api.nvim_create_autocmd("FocusLost", {
  pattern = "*",
  callback = function()
    vim.g.neovide_opacity = 0.5
  end,
})
