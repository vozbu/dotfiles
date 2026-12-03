local is_mac = vim.fn.has('mac') == 1

vim.opt.runtimepath:prepend(vim.fn.expand('~/.vim'))

local plugins = {
    -- Standard plugins
    'https://github.com/vim-scripts/occur.vim.git',
    'https://github.com/vim-scripts/repeat.vim.git',
    'https://github.com/vim-scripts/surround.vim.git',

    -- Move by camelCase and snake_case words
    'https://github.com/chaoren/vim-wordmotion.git',

    -- Git
    'https://github.com/Xuyuanp/nerdtree-git-plugin.git',
    'https://github.com/tpope/vim-fugitive.git',
    'https://github.com/ryanoasis/vim-devicons.git',

    'https://github.com/ctrlpvim/ctrlp.vim.git',
    'https://github.com/editorconfig/editorconfig-vim.git',
    'https://github.com/godlygeek/tabular.git',
    'https://github.com/google/vim-searchindex.git',
    'https://github.com/keaising/im-select.nvim.git',
    'https://github.com/lambdalisue/vim-manpager.git',
    'https://github.com/majutsushi/tagbar.git',
    'https://github.com/preservim/nerdcommenter.git',
    'https://github.com/preservim/nerdtree.git',
    'https://github.com/rking/ag.vim.git',
    'https://github.com/tpope/vim-dispatch.git',
    'https://github.com/tpope/vim-sensible.git',
    'https://github.com/tyru/open-browser.vim.git',
    'https://github.com/vim-airline/vim-airline.git',
    'https://github.com/vim-scripts/mru.vim.git',

    -- Markdown
    'https://github.com/mzlogin/vim-markdown-toc.git',
    'https://github.com/plasticboy/vim-markdown.git',
    'https://github.com/shime/vim-livedown.git',

    -- Syntax
    'https://github.com/octol/vim-cpp-enhanced-highlight.git',
    'https://github.com/pboettch/vim-cmake-syntax.git',
    'https://github.com/uarun/vim-protobuf.git',

    -- Languages support
    'https://github.com/fatih/vim-go',
    'https://github.com/vim-jp/vim-go-extra',

    -- OpenAPI (Swagger)
    'https://github.com/xavierchow/vim-swagger-preview.git',
    'https://github.com/mason-org/mason.nvim',
}

vim.pack.add(vim.iter(plugins):totable())

-- Airline
vim.g.airline_powerline_fonts = 1
vim.g.EditorConfig_exclude_patterns = { 'fugitive://.*' }

-- Livedown
vim.g.livedown_browser = 'firefox'

vim.g.wordmotion_prefix = ','

-- The silver searcher
vim.g.ag_prg = 'rg --vimgrep --smart-case'

-- настройки форматирования go
vim.g.go_highlight_types = 1
vim.g.go_highlight_fields = 1
vim.g.go_highlight_functions = 1
vim.g.go_highlight_function_calls = 1
vim.g.go_highlight_operators = 1
vim.g.go_highlight_extra_types = 1
vim.g.go_highlight_build_constraints = 1
vim.g.go_highlight_generate_tags = 1

if is_mac then
    require('im_select').setup({ default_im_select = 'com.apple.keylayout.US' })
end
