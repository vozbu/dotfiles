-- Buttons
-- <C-x> - Ctrl+x
-- <CR> - Enter
-- <Leader> - \
local map = vim.keymap.set
local map_modes = { 'n', 'x', 's', 'o' }
local recursive = { remap = true }
local visual_modes = { 'x', 's' }

-- Отменить подсветку последнего поиска
map('n', ',/', ':nohlsearch<CR>', { remap = true, silent = true })

-- Disable Arrow keys in Escape mode
for _, key in ipairs({ '<Up>', '<Down>', '<Left>', '<Right>' }) do
    map(map_modes, key, '<Nop>', recursive)
end

-- insert date
map('n', '<F5>', [["=strftime("%Y.%m.%d %H:%M")<CR>P]])
map('i', '<F5>', [[<C-R>=strftime("%Y.%m.%d %H:%M")<CR>]])

if vim.fn.has('mac') == 1 then
  -- copy to system clipboard
    map('n', '<F2>', ':.w !pbcopy<CR><CR>', recursive)
    map(visual_modes, '<F2>', ':w !pbcopy<CR><CR>', recursive)
end

-- ctags
map(map_modes, [[<C-\>]], [[:tab split<CR>:exec("tag ".expand("<cword>"))<CR>]], recursive)
map(map_modes, '<A-]>', [[:vsp <CR>:exec("tag ".expand("<cword>"))<CR>]], recursive)
map('n', '<F9>', ':TagbarToggle<CR>', recursive)
map('n', '<F10>', ':NERDTreeFind<CR>', recursive)

-- Clang Format
local clang_format_script = vim.fn.has('mac') == 1
    and '/usr/local/Cellar/clang-format/12.0.0/share/clang/clang-format.py'
    or '/usr/lib/llvm/12/share/clang/clang-format.py'
local clang_format = ':py3f ' .. clang_format_script .. '<CR>'
map(map_modes, '<C-K>', clang_format, recursive)
map('i', '<C-K>', '<C-O>' .. clang_format, recursive)

--OpenBrowser
map({ 'n', 'x', 's' }, 'gx', '<Plug>(openbrowser-smart-search)', recursive)

-- Swagger preview
map('n', '<Leader>q', '<Plug>GenerateDiagram', { remap = true, unique = true })

-- маппим русские буквы в английские для управления
vim.o.langmap = [=[ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯËXЪЖЭБЮ;ABCDEFGHIJKLMNOPQRSTUVWXYZ~{}:\"<>,фисвуапршолдьтщзйкыегмцчняёхъжэю;abcdefghijklmnopqrstuvwxyz`[]\;'.]=]
map(map_modes, 'б', ',', recursive)
map('i', '<C-т>', '<C-n>')
map('i', '<C-ц>', '<C-w>')
