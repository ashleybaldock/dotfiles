if exists("g:mayhem_autoloaded_echo") || &cp
  finish
endif
let g:mayhem_autoloaded_echo = 1

"
" Related:
"     $VIMHOME/plugin/echo.vim
"

"
" echos args, joined with a space
"
" returns the first argument unchanged, to allow chaining
"
" e.g.:
"
"   getcellwidths()
"   \->echo#echo()
"   \->filter({i,v -> v[0] < 256})
"
function! echo#echo(...) abort
  exec 'echo ''' .. flattennew(a:000, 1)->join(' ') .. ''''
  return a:1
endfunc

"
" [[group, ...items], ...]
"
function! echo#formatlist(...) abort
  return mapnew(a:000, {i, v -> [
        \ 'echoh ' .. v[0],
        \ 'echon ''' .. flattennew([v[1]])->join(' ') .. '''',
        \]})
        \->add('echoh None')
        \->join('|')
endfunc

function! echo#format(group, ...) abort
  return echo#formatlist([a:group, a:000])
endfunc

"
" Bind a highlighting group to echo#format
"
function! echo#with(group) abort
  return function('echo#format', [a:group])
endfunc
"
" Bind both a highlighting group and a line of text to echo#format,
" useful for repeated text (e.g. separators)
"
" e.g.
"
"   let sep = echo#memo('Special', '~~~')
"
"   exec sep()
"
"   -> '~~~'
"
" Additional arguments will be appended as usual
"
" e.g.
"
"   let sep = echo#memo('Special', '~~~')
"
"   exec sep('foo')
"
"   -> '~~~ foo'
"
"
function! echo#memo(group, str) abort
  return function('echo#format', [a:group, a:str])
endfunc

