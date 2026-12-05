if exists("g:mayhem_autoloaded_re") || &cp
  finish
endif
let g:mayhem_autoloaded_re = 1

"
" Related:
"   $VIMHOME/plugin/re.vim
"

"
" takes a string[] and formats it as a series of optional branches
"
" e.g.  re#list2branches([a, b, c])   ->  \(a\|b\|c\)
"
function! re#list2branches(items) abort
  return [
      \ '\(', 
      \ join(a:items, '\|'),
      \ '\)',
      \]->join('')
endfunc

function! re#list2optional(items) abort
  return [
      \ '\(', 
      \  mapnew(a:items, {i, k -> k[0] .. '\%[' .. k[1:-1] .. ']'})
      \  ->join('\|'),
      \ '\)',
      \]->join('')
endfunc
