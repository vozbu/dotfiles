local autocmd = vim.api.nvim_create_autocmd
local group = vim.api.nvim_create_augroup('UserConfig', { clear = true })
local file_events = { 'BufNewFile', 'BufRead' }

autocmd('VimLeave', {
    group = group,
    command = 'mksession! ~/.vim.lastsession',        -- автоматически сохраняем сессию перед выходом
})
autocmd('BufWritePre', {
    group = group,
    command = [[%s/\s\+$//e]],                        -- убираем конечные пробелы при сохранении любого типа файла
})

autocmd('FileType', {
    group = group,
    pattern = 'cpp',
    callback = function(event)
        vim.bo[event.buf].keywordprg = 'cppman'         -- По Shift + K открывать документацию к cpp с использованием cppman
    end,
})
autocmd('FileType', {
    group = group,
    pattern = 'go',
    callback = function(event)
        vim.bo[event.buf].tabstop = 4                   -- размер таба 4 символа
    end,
})
autocmd('FileType', {
    group = group,
    pattern = { 'c', 'cmake', 'cpp', 'go', 'python', 'sh', 'markdown', 'proto' },
    callback = function(event)
        vim.bo[event.buf].textwidth = 110               -- автоматически переносить строки длиннее 110 символов
    end,
})
autocmd('FileType', {
    group = group,
    pattern = 'markdown',
    callback = function(event)
        vim.wo[0][0].spell = true
        vim.bo[event.buf].spelllang = 'en,ru'
    end,
})
autocmd('FileType', {
    group = group,
    pattern = 'proto',
    callback = function(event)
        vim.bo[event.buf].shiftwidth = 4
    end,
})

-- When editing a file, always jump to the last known cursor position.
-- Don't do it when the position is invalid or when inside an event handler
-- (happens when dropping a file on gvim).
autocmd('BufReadPost', {
    group = group,
    callback = function(event)
        local line = vim.api.nvim_buf_get_mark(event.buf, '"')[1]
        if line >= 1 and line <= vim.api.nvim_buf_line_count(event.buf) then
            vim.cmd.normal({ args = { [[g`"]] }, bang = true })
        end
    end,
})

-- вставляем текущие дату и время в конец файла timelog.txt
-- делаем это после предыдущей автокоманды, чтобы корректно перейти в конец файла
-- и открыть режим ввода
autocmd(file_events, {
    group = group,
    pattern = 'timelog.txt',
    callback = function()
        vim.cmd.normal({ args = { 'G' }, bang = true })
        vim.cmd([[put =strftime('%Y.%m.%d %H:%M ')]])
        vim.cmd.normal({ args = { '$' }, bang = true })
        vim.cmd.startinsert({ bang = true })
    end,
})

-- leave insert mode quickly
-- Powerline makes it sluggish
--if vim.fn.has('gui_running') == 0 then
    --local fast_escape = vim.api.nvim_create_augroup('FastEscape', { clear = true })
    --autocmd('InsertEnter', {
        --group = fast_escape,
        --callback = function()
            --vim.o.timeoutlen = 0
        --end,
    --})
    --autocmd('InsertLeave', {
        --group = fast_escape,
        --callback = function()
            --vim.o.timeoutlen = 1000
        --end,
    --})
--end

local treesitter_filetypes = { 'c', 'cmake', 'cpp', 'proto', 'go' }

local function start_treesitter(buf)
    local filetype = vim.bo[buf].filetype
    if vim.treesitter.get_parser(buf) and vim.treesitter.query.get(filetype, 'highlights') then
        vim.treesitter.start(buf)
    end
end

autocmd('FileType', {
    group = group,
    pattern = treesitter_filetypes,
    callback = function(event)
        start_treesitter(event.buf)
    end,
})

require('nvim-treesitter').install(treesitter_filetypes):await(vim.schedule_wrap(function(err)
    if err then
        vim.notify(tostring(err), vim.log.levels.ERROR)
    end
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(buf) and vim.list_contains(treesitter_filetypes, vim.bo[buf].filetype) then
            start_treesitter(buf)
        end
    end
end))

