if exists("g:mayhem_autoloaded_table") || &cp
  finish
endif
let g:mayhem_autoloaded_table = 1

"
" Related:
"   $VIMHOME/plugin/table.vim
"

"
" Transpose Rows And Columns: in range or visual selection
"
function! table#transpose(sep='	') range abort
  exec a:firstline .. ',' .. a:lastline .. '!rs -T -g1 -C' .. a:sep
  exec line("'[") .. ',' .. line("']") .. 's/^\zs\s*//g'

endfunc

"
" add column (wall thickness)
"
" '<,'>s/\(\d*\.\?\d\+\)\D\+\(\d*\.\?\d\+\)/\=join([submatch(1), submatch(2), (submatch(2)->str2float() - submatch(1)->str2float()) * 0.5], ' │ ')/

"
" align based on column separator
"
" '<,'>s/│/            \0/g
" (then <<)

"
" strip trailing 0s after decimal '.000'/'.100' (replace with whitespace)
" e.g. | 1.0 | 2.0 | -> | 1   | 2   |
"
" '<,'>s/\(\d\+\)\(\.\%(\d*[1-9]\)\?0\+\ze\_D\)/\=join([submatch(1), repeat(' ', submatch(2)->len())], '')/g

"
" strip leading '0'(s) (replace with whitespace)
" e.g. | 1.0 | 2.0 | -> | 1   | 2   |
"
" '<,'>s/\(0\+\)\(\%([1-9]\d*\)\?\.\d\+\)/\=join([repeat(' ', submatch(1)->len()), submatch(2)], '')/g

" TODO
" sort table
" detect table under cursor
"  sort table / selected rows
"  - by column N / cursor position
"  - by regex
"
"
" move column
"  - left/right (by count N)
"  - to position N
" swap columns
"
"
" de-duplicate/normalise
"  - selected column to list of values
"     _
" 1 2 a      1 2 a,b,c
" 1 2 b      2 4 a,b
" 1 2 c  ->  2 5 b,c
" 2 4 a
" 2 4 b
" 2 5 b
" 2 5 c

