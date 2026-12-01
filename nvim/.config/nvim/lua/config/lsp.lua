-- auto-format on save
vim.api.nvim_create_autocmd("BufWritePre", {
    callback = function(ev)
        vim.lsp.buf.format({ bufnr = ev.buf, async = false })
    end,
})

-- get lsp
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = args.buf, desc = 'LSP: Go to Definition' })
    end,
})
