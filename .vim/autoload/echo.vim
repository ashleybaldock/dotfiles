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
function! echo#echo(...) abort
  exec 'echo ''' .. flatten([a:000], 1)->join(' ') .. ''''
endfunc

"
" echos args, joined with a space
"
" returns the first argument unchanged, to allow chaining
"
" e.g.:
"
"   getcellwidths()
"   \->echo#tee()
"   \->filter({i,v -> v[0] < 256})
"
function! echo#tee(...) abort
  call echo#echo(flattennew(a:000, 1))
  return a:1
endfunc

"
"     call             a:000        flatten(a:000, 1)       [a:000]       flatten([a:000], 1)
"    (a)         ->     [a]        ->  [a]                   -> [[a]]      ->  [a]
"    (a, b)      ->    [a, b]      ->  [a, b]                -> [[a,b]]    ->  [a, b]
"   ([a, b])     ->   [[a, b]]     ->  [a, b]                -> [[[a,b]]]  ->  [a, b]
" ([a,1], [b,2]) -> [[a,1], [b,2]] ->  [[a,1], [b,2]]        ->  [[a,1     ->  [[a,1], [b,2]]
"
" [[group, ...items], ...]
"
function! echo#formatlist(list) abort
  return mapnew(a:list, {i, v -> [
        \ 'echoh ' .. v[0],
        \ 'echon ''' .. flatten(v[1:-1])->join(' ') .. '''',
        \]})
        \->add('echoh None')
        \->flatten()
        \->join('|')
endfunc

function! echo#format(...) abort
  return echo#formatlist([a:000])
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

