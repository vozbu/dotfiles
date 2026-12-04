local opt = vim.opt

-- main options
opt.fileencodings = 'ucs-bom,utf-8,default,cp1251'  -- fileencodings: list of char-encs considered when starting to edit an existing file"
opt.mouse = 'a'                                     -- включить мышь везде, где только можно
opt.autowrite = true                                -- сохранить файл перед выполнением команды

vim.cmd.colorscheme('wombat256')

-- Text width
if vim.env.MAN_PN ~= '1' then
    opt.colorcolumn = '+1'                          -- рисовать вертикальную линию после textdiwth
end

-- Display settings
opt.number = true                                   -- вывод номеров строк
--opt.foldmethod = syntax                             -- клавиши zc, zo, zr
opt.foldmethod = 'indent'                           -- клавиши zc, zm, zr. Быстрее, чем syntax, что заметно на больших файлах
opt.list = true                                     -- включить отображение непечатных символов на экране
opt.listchars = 'tab:>.,trail:.'                    -- отображать табы и пробелы в конце строки
opt.switchbuf:append({ 'usetab', 'newtab' })        -- quickfix открывает новую вкладку или испольует существующую, если там нужный буфер
opt.diffopt:append('vertical')                      -- располагать окна для диффа слева и справа
opt.scrolloff = 5                                   -- оставлять строки сверху и снизу при вертикальной прокрутке экрана
opt.sidescrolloff = 5                               -- оставлять столбцы слева и справа при горизонтальной прокрутеке экрана
opt.display:append('truncate')                      -- @@@ в начале последней экранной строки

-- for markdown syntax
opt.conceallevel = 2

-- Editing settings
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
-- opt.cindent = true                               -- отступы в стиле Си - сильно тормозят на файлах в несколько сот тысяч строк
opt.linebreak = true                                -- обрезать длинные строки по словам, а не по символам
opt.complete = '.,w,b,u,t,k'                        -- автодополнять без поиска по включенным файлам, но по текущим открытым файлам и словарям
opt.dictionary:append('spell')                      -- добавить в словарь автодополнения словарь проверки орфографии
opt.spelllang = 'ru,en'                             -- какие языки проверяем на орфографию
opt.spell = true                                    -- включаем проверку правописания, чтобы подгрузился словарь для использования в автодополнениях
opt.spell = false                                   -- выключаем проверку правописания, оставляя словарь загруженным в память

-- Searching
opt.ignorecase = true
opt.smartcase = true

-- пути для удобного открытия инклюдов по gf
local programming_path = vim.fn.escape(vim.fn.expand('~/programming'), [=[ ,\]=])
vim.o.path = '.,,,**,' .. programming_path .. '/**'

-- ctags
opt.tags:prepend('./.git/tags;')

if vim.fn.has('gui_running') == 1 then
    opt.guifont = vim.fn.has('mac') == 1 and 'MesloLGM Nerd Font:h14' or 'Hack 10'
else
    opt.ttimeoutlen = 10
end
