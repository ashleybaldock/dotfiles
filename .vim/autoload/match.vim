if exists("g:mayhem_autoloaded_match") || &cp
  finish
endif
let g:mayhem_autoloaded_match = 1

"
" Related:
"   $VIMHOME/plugin/match.vim
"


function! match#keyword() abort
  hi IsKeyword guibg=#00aadd
  hi IsKeywordNoDigits guibg=#0066aa
  hi IsNotKeyword guibg=#6666aa

  let s:keywordmatch = [
      \matchadd('IsKeyword', '\k\+', 10, -1, #{}),
      \matchadd('IsKeywordNoDigits', '\K\+', 11, -1, #{}),
      \matchadd('IsNotKeyword', '[^[:keyword:]]\+', 10, -1, #{}),
      \]
endfunc
