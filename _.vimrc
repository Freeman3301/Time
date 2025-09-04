set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

" Менеджер плагинов
Plugin 'VundleVim/Vundle.vim'

" Аналог nvim-treesitter - подсветка синтаксиса
Plugin 'sheerun/vim-polyglot'

" Аналог lualine - статусная строка
Plugin 'vim-airline/vim-airline'
Plugin 'vim-airline/vim-airline-themes'

" Аналог nvim-tree - файловый менеджер
Plugin 'preservim/nerdtree'

" Аналог barbar.nvim - работа с буферами
Plugin 'ap/vim-buftabline'

" Аналог nvim-web-devicons - иконки (требует поддержки шрифтов в терминале)
Plugin 'ryanoasis/vim-devicons'

" Аналог telescope - поиск
Plugin 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plugin 'junegunn/fzf.vim'

" Аналог nvim-autopairs - автозакрытие скобок
Plugin 'jiangmiao/auto-pairs'

" Аналог nvim-lspconfig + nvim-cmp - LSP и автодополнение
Plugin 'prabirshrestha/vim-lsp'
Plugin 'mattn/vim-lsp-settings'
Plugin 'prabirshrestha/asyncomplete.vim'
Plugin 'prabirshrestha/asyncomplete-lsp.vim'

" Аналог LuaSnip - сниппеты
Plugin 'SirVer/ultisnips'
Plugin 'honza/vim-snippets'

" Темы оформления (аналоги tokyonight, dracula, catppuccin)
Plugin 'dracula/vim', { 'as': 'dracula' }
Plugin 'folke/tokyonight.vim'
" Plugin 'catppuccin/vim', { 'as': 'catppuccin' }

" Аналог markdown-preview.nvim
Plugin 'iamcco/markdown-preview.nvim', { 'do': 'cd app && yarn install' }

" Git интеграция
Plugin 'tpope/vim-fugitive' " Основные команды Git
Plugin 'airblade/vim-gitgutter' " Показ изменений Git на полях
Plugin 'Xuyuanp/nerdtree-git-plugin' " Git статус в NERDTree
Plugin 'tpope/vim-rhubarb'  " Добавляет :Gbrowse (открытие файла на GitHub/GitLab)
Plugin 'junegunn/gv.vim'    " Улучшенный :Git log (история коммитов)
Plugin 'sodapopcan/vim-twiggy'  " Управление ветками прямо из Vim
Plugin 'rhysd/git-messenger.vim'  " Показывает историю строки (аналог GitLens в VS Code)
Plugin 'whiteinge/diffconflicts'  " Упрощает решение конфликтов при rebase

" Для SSH/SFTP
Plugin 'eshion/vim-sync'          " Синхронизация по SSH/SFTP (лучший аналог для Vim)

" Для FTP 
Plugin 'hpjansson/vim-ftp'        " Нативный FTP-клиент

" Дополнительные инструменты
Plugin 'vifm/vifm.vim'            " Файловый менеджер с поддержкой SSH/FTP
Plugin 'mcchrish/nnn.vim'         " Интеграция nnn (поддерживает rclone + SSH)






call vundle#end()
filetype plugin indent on

"------------------------------------------
" Настройки плагинов
"------------------------------------------

" Настройка airline (статусная строка)
let g:airline_powerline_fonts = 1
let g:airline_theme = 'dracula'
let g:airline#extensions#tabline#enabled = 1

" Настройка NERDTree (файловый менеджер)
let g:NERDTreeShowHidden = 1
let g:NERDTreeMinimalUI = 1
let g:NERDTreeIgnore = ['\.pyc$', '__pycache__']
let g:NERDTreeStatusline = ''

" Автозакрытие NERDTree, если это последнее окно
autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif

" Настройка buftabline (вкладки буферов)
let g:buftabline_show = 1
let g:buftabline_numbers = 1

" Настройка GitGutter
let g:gitgutter_sign_added = '┃'
let g:gitgutter_sign_modified = '┃'
let g:gitgutter_sign_removed = '◢'
let g:gitgutter_sign_removed_first_line = '◥'
let g:gitgutter_sign_modified_removed = '┻'

" Настройки GitGutter
let g:gitgutter_map_keys = 0
let g:gitgutter_realtime = 1
let g:gitgutter_highlight_lines = 1

" Настройка LSP
let g:lsp_diagnostics_enabled = 1
let g:lsp_diagnostics_float_cursor = 1

" Настройка автодополнения
let g:asyncomplete_auto_popup = 1

" Настройка markdown-preview
let g:mkdp_auto_start = 1
let g:mkdp_auto_close = 1
let g:mkdp_refresh_slow = 0
let g:mkdp_browser = 'firefox'

" Настройка ssh sftp ftp
let g:sync_rsync_flags = '-azP --delete'  " Флаги rsync (архивация, прогресс)
" let g:sync_remote_dir = 'user@host:/remote/path/'  " Базовый путь на сервере
let g:sync_local_dir = '~/nico/local_sync_copy/'     " Локальная копия
let g:ftp_enable = 1                  " Включить FTP
let g:ftp_verbose = 1                 " Логирование

set encoding=utf-8
set dir=$HOME/.vim/swap//
set bdir=$HOME/.vim/bcks//
set udir=$HOME/.vim/undo//
set expandtab
set tabstop=2 shiftwidth=2
set colorcolumn=80
nnoremap <C-L> :nohlsearch<CR><C-L>
nnoremap <C-F1> :%s/\s\+$//e<CR>

"------------------------------------------
" Общие настройки
"------------------------------------------
set number              " Номера строк
set relativenumber      " Относительные номера строк
set expandtab           " Преобразовать табуляцию в пробелы
set tabstop=4           " Размер табуляции
set shiftwidth=4        " Ширина отступа
set wrap                " Перенос строк
set mouse=a             " Поддержка мыши
set clipboard=unnamedplus " Системный буфер обмена

let mapleader = "\\"

" Цветовая схема
colorscheme dracula

"------------------------------------------
" Клавиши-модификаторы (шорткаты)
"------------------------------------------

" Открытие/закрытие NERDTree
nnoremap <C-t> :NERDTreeToggle<CR>
inoremap <C-t> <Esc>:NERDTreeToggle<CR>

" Сохранение
nnoremap <C-w> :w<CR>

" Отмена/повтор
nnoremap <C-z> u
nnoremap <C-y> <C-r>
inoremap <C-z> <Esc>ui
inoremap <C-y> <Esc><C-r>i

" Навигация по буферам
nnoremap <C-h> :bprevious<CR>
nnoremap <C-l> :bnext<CR>
nnoremap <C-q> :bdelete<CR>

" Поиск с помощью fzf
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fg :Rg<CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>fh :Helptags<CR>

" Выделение текста с Shift+стрелки или Shift+hjkl
nnoremap <S-Up> v<Up>
nnoremap <S-Down> v<Down>
nnoremap <S-Left> v<Left>
nnoremap <S-Right> v<Right>
vnoremap <S-Up> <Up>
vnoremap <S-Down> <Down>
vnoremap <S-Left> <Left>
vnoremap <S-Right> <Right>

nnoremap <S-h> v<Left>
nnoremap <S-l> v<Right>
nnoremap <S-k> v<Up>
nnoremap <S-j> v<Down>
vnoremap <S-h> <Left>
vnoremap <S-l> <Right>
vnoremap <S-k> <Up>
vnoremap <S-j> <Down>

" Git настройки

" Например: <leader>g + s (статус), <leader>g + b (blame) и т.д.
nnoremap <leader>gs :Git<CR>
nnoremap <leader>gc :Git commit -v<CR>
nnoremap <leader>gps :Git push<CR>
nnoremap <leader>gpl :Git pull<CR>
nnoremap <leader>gb :Git blame<CR>
nnoremap <leader>gd :Gdiffsplit<CR>

" Hub
nnoremap <leader>gh :Gbrowse<CR>
" Log
nnoremap <leader>gl :GV<CR>           
" Add (git add)
nnoremap <leader>gw :Gwrite<CR>       
" Revert (git checkout --)
nnoremap <leader>gr :Gread<CR>        


" === Управление Rebase ===
" Запуск интерактивного rebase (для последних 5 коммитов)
nnoremap <leader>gr :Git rebase -i HEAD~<CR>
" nnoremap <leader>gr :execute 'Git rebase -i HEAD~' . input('num: ')<CR>


" Редактирование коммита (в режиме rebase)
nnoremap <leader>gre :Git rebase --edit-todo<CR>

" Продолжить rebase после исправлений
nnoremap <leader>grc :Git rebase --continue<CR>

" Пропустить текущий коммит (во время конфликта)
nnoremap <leader>grs :Git rebase --skip<CR>

" Отменить rebase (если что-то пошло не так)
nnoremap <leader>gra :Git rebase --abort<CR>

" Автоматически править все конфликты в пользу текущих изменений (осторожно!)
nnoremap <leader>grp :Git add . && Git rebase --continue<CR>

"Показывает 3-way diff для конфликтов
nnoremap <leader>grd :DiffConflicts<CR>  


" Удаленная работа с файлами /////////////
" Загрузить файл на сервер
nnoremap <leader>su :call sync#Upload()<CR>    
" Скачать файл с сервера
nnoremap <leader>sd :call sync#Download()<CR>  
" Двусторонняя синхронизация
nnoremap <leader>ss :call sync#Sync()<CR>

" Открыть файл по FTP:
" nnoremap <leader>fe :e ftp://user:pass@host/path/to/file<CR>

" Vifm (поддерживает SSH/FTP)
" nnoremap <leader>fv :Vifm<CR>  

" NNN (с поддержкой rclone)
" nnoremap <leader>fn :NnnExplorer<CR>


