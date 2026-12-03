vim.g.ft_man_folding_enable = 1
vim.api.nvim_create_autocmd("FileType", {
    pattern = "man",
    callback = function()
        vim.opt_local.shiftwidth = 2
        vim.opt_local.foldlevel = 1     -- Открыть изначально не свернутым, но далее можно свернуть самому.
    end,
})
