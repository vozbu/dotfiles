require('mason').setup()

vim.diagnostic.config({ virtual_text = true })

vim.lsp.config('gopls', {
    cmd = { 'gopls' },
    filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
    root_markers = { 'go.work', 'go.mod', '.git' },
})

vim.lsp.config('pylsp', {
    cmd = { '/opt/homebrew/bin/pylsp' },
    filetypes = { 'python' },
    root_markers = { { 'pyproject.toml', 'setup.py', 'setup.cfg' }, '.git' },
    settings = {
        pylsp = {
            plugins = {
                ruff = {
                    enabled = true,
                    lineLength = 120,
                    select = { 'E', 'F', 'W' },
                },
                pylsp_mypy = { enabled = false },
            },
        },
    },
})

vim.lsp.config('protols', {
    cmd = { 'protols' },
    filetypes = { 'proto' },
    root_dir = function(bufnr, on_dir)
        on_dir(vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
    end,
    init_options = { include_paths = { '/opt/homebrew/include' } },
})

vim.lsp.enable({ 'gopls', 'pylsp', 'protols' })
