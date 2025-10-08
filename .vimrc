" An example for a vimrc file.
"
" Maintainer:	The Vim Project <https://github.com/vim/vim>
" Last Change:	2023 Aug 10
" Former Maintainer:	Bram Moolenaar <Bram@vim.org>
"
" To use it, copy it to
"	       for Unix:  ~/.vimrc
"	      for Amiga:  s:.vimrc
"	 for MS-Windows:  $VIM\_vimrc
"	      for Haiku:  ~/config/settings/vim/vimrc
"	    for OpenVMS:  sys$login:.vimrc

" When started as "evim", evim.vim will already have done these settings, bail
" out.
if v:progname =~? "evim"
  finish
endif

" Get the defaults that most users want.
source $VIMRUNTIME/defaults.vim

if has("vms")
  set nobackup		" do not keep a backup file, use versions instead
else
  set backup		" keep a backup file (restore to previous version)
  if has('persistent_undo')
    set undofile	" keep an undo file (undo changes after closing)
  endif
endif

if &t_Co > 2 || has("gui_running")
  " Switch on highlighting the last used search pattern.
  set hlsearch
endif

" Put these in an autocmd group, so that we can delete them easily.
augroup vimrcEx
  au!

  " For all text files set 'textwidth' to 78 characters.
  autocmd FileType text setlocal textwidth=78
augroup END

" Add optional packages.
"
" The matchit plugin makes the % command work better, but it is not backwards
" compatible.
" The ! means the package won't be loaded right away but when plugins are
" loaded during initialization.
if has('syntax') && has('eval')
  packadd! matchit
endif

"My config-------------------------------------------------------------------------------------------------

set number
set directory=$HOME/.vim/swap/
set undodir=$HOME/.vim/undo/
set nobackup
set foldcolumn=3
set foldlevel=5
set foldmethod=syntax
set laststatus=2

hi Folded ctermfg=89
hi FoldColumn ctermfg=89
hi CocFloating ctermbg=8
hi Search ctermbg=88

command! -nargs=0 Prettier :CocCommand prettier.forceFormatDocument <bar> w

"set statusline^=%{coc#status()}
"autocmd User CocStatusChange redrawstatus

nmap <silent> <F12> :call CocAction("jumpDefinition")<CR>
nmap <silent> <F2>  :CocCommand document.renameCurrentWord<CR>
nnoremap <F10> :call SynGroup()<CR>
nnoremap <silent> K :call ShowDocumentation()<CR>

" Scrolls popup window
if has('nvim-0.4.0') || has('patch-8.2.0750')
	  nnoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? coc#float#scroll(1) : "\<C-f>"
	  nnoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? coc#float#scroll(0) : "\<C-b>"
	  inoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? "\<c-r>=coc#float#scroll(1)\<cr>" : "\<Right>"
	  inoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? "\<c-r>=coc#float#scroll(0)\<cr>" : "\<Left>"
	  vnoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? coc#float#scroll(1) : "\<C-f>"
	  vnoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? coc#float#scroll(0) : "\<C-b>"
endif

" Show hover when provider exists, fallback to vim's builtin behavior.
function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('definitionHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

function! SynGroup()
    let l:synid = synID(line("."), col("."), 1)
    let l:synname = synIDattr(l:synid, "name")
    let l:transid = synIDtrans(l:synid)
    let l:transname = synIDattr(l:transid, "name")
    echo "hi<" . l:synname . "> trans<" . l:transname . ">"
    echo "fg: " . synIDattr(l:transid, "fg#") . " bg: " . synIDattr(l:transid, "bg#")
endfunction

call plug#begin()
	Plug 'rootkiter/vim-hexedit'
	Plug 'neoclide/coc.nvim', {'branch': 'release'}
	"Plug 'Quramy/tsuquyomi'
	Plug 'https://github.com/wolandark/vim-live-server.git', { 'do': 'npm install -g browser-sync && npm install -g live-server' }
	Plug 'preservim/nerdtree'
	"Plug 'mattn/emmet-vim'
	"Plug 'tpope/vim-fugitive', {'branch': 'master'}
	"Plug 'dense-analysis/ale'

	"--------Highlighting--------
	
	"Plug 'HerringtonDarkholme/yats.vim' 	"<Typescript>
	"Plug 'yuezk/vim-js'			"<Javascript>
	Plug 'pangloss/vim-javascript'		"<Javascript>
	"Plug 'jaxbot/semantic-highlight.vim'	"<Javascript :SemanticHighlight
call plug#end()
