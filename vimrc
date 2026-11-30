" --- Best Practices ---

" Syntax highlighting and filetype detection
syntax on
filetype plugin indent on

" Make backspace behave normally (delete over indents, line breaks, etc.)
set backspace=indent,eol,start

" Encoding
set encoding=utf-8

" Line numbers in the left margin
set number

" Highlight the line the cursor is on
set cursorline

" Show matching brackets/parens when typing
set showmatch

" Search: highlight matches, search as you type, smart case sensitivity
set hlsearch
set incsearch
set ignorecase
set smartcase

" Press Escape to clear search highlighting
nnoremap <Esc> :nohlsearch<CR>

" Tab completion menu when typing : commands (try :color <Tab>)
set wildmenu
set wildmode=longest:full,full

" Keep 5 lines visible above/below cursor when scrolling
set scrolloff=5

" Word-wrap long lines without breaking mid-word
set wrap
set linebreak

" Basic auto-indentation (follows the indent of the previous line)
set autoindent

" Sensible tab defaults (4 spaces)
set tabstop=4
set shiftwidth=4
set expandtab

" Enable mouse support (click to place cursor, scroll, select)
set mouse=a

" Persistent undo: undo changes even after closing and reopening a file
set undofile
set undodir=~/.vim/undodir

" Put swap files in one place instead of next to your files
set directory=~/.vim/swapfiles//

" Show the current mode (INSERT, VISUAL, etc.) below the statusline
set showmode
set showcmd

" Faster screen redraw
set ttyfast

" --- Your Custom Config ---

" Enable this if you mistype :w as :W or :q as :Q.
nmap :W :w
nmap :W! :w!
nmap :Q :q
nmap :Q! :q!
nmap :WQ :wq
nmap :Wq! :wq!
nmap :WQ! :wq!

map q gq}

if &term =~ '^screen'
    " tmux will send xterm-style keys when its xterm-keys option is on
    execute "set <xUp>=\e[1;*A"
    execute "set <xDown>=\e[1;*B"
    execute "set <xRight>=\e[1;*C"
    execute "set <xLeft>=\e[1;*D"
endif



" autocorrect
iab teh the
iab hte the


" set statusline=%F%m%r%h%w\ %=%y\ POS=%v,%l\/%L\ \ %p%%
set statusline=%{&ff}\ \%{&fenc}\ \b%1.3n\ \%#StatusFTP#\%Y\ \%#StatusRO#\%R\ \%#StatusHLP#\%H\ \%#StatusPRV#\%W\ \%#StatusModFlag#\%M\ \%#StatusLine#\%f\%=\%1.7c\ \%1.7l/%L\ \%p%%
set laststatus=2

" colorscheme getfresh
colorscheme vividchalk
