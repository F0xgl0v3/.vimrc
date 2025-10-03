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
  set incsearch
endif

" Put these in an autocmd group, so that we can delete them easily.
augroup vimrcEx
  au!

  " For all text files set 'textwidth' to 78 characters.
  autocmd FileType text setlocal textwidth=78
augroup END

"""""""""
" EDITS "
"""""""""

" Custom syntax highlighting for C files
augroup CustomCSyntax
  " Clear any old autocmds in this group
  autocmd! 

  " When a C file is opened, add our custom delimiter rule and link it to our
  " colorscheme's Delimiter group ( the | symbol lets us chain commands )
   autocmd FileType c syntax match cDelimiter "[(){}\[\]]" | hi link cDelimiter Delimiter  
  
  " Add a rule for function definitions/declarations
   autocmd FileType c syntax match cMyFunctions "\v\w+\s*\ze\(" | hi link cMyFunctions Function
  
  " Add a rule for operators
   autocmd FileType c syntax match cOperator "[-=+:!?><&|~%^]" | hi link cOperator Operator

augroup END

" colorscheme tango
" colorscheme custard
colorscheme blackbird

nnoremap j h
nnoremap k j
nnoremap l k
nnoremap ; l

" set relativenumber
set number

vnoremap j h
vnoremap k j
vnoremap l k
vnoremap ; l
