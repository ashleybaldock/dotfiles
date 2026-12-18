if exists("g:mayhem_autoloaded_cc") || &cp
  finish
endif
let g:mayhem_autoloaded_cc = 1

"
" Related:
"   $VIMHOME/plugin/statusline.vim
"

" Get cached search count
function! cc#search() abort
  return v:hlsearch ? sl#getCN(b:, 'sl_cache_search', ['', '']) : ''
endfunc

" Get cached filename
function! cc#fname() abort
  return sl#getCN(b:, 'sl_cached_filename', [expand('%'),expand('%')])
endfunc

" Get cached file info
function! cc#finfo() abort
  return sl#getCN(b:, 'sl_cached_fileinfo', ['', ''])
endfunc

function! cc#winsz() abort
  return sl#getCN(b:, 'sl_cached_winsize', ['', ''])
endfunc

" Get latest cached git status
function! cc#git() abort
  return sl#getCN(b:, 'sl_cache_git', ['G?', 'GN'])
endfunc

function! cc#diag() abort
  return sl#getCN(b:, 'sl_cache_diag', ['D?', 'DN'])
endfunc
