if exists("g:mayhem_loaded_pop")
  finish
endif
let g:mayhem_loaded_pop = 1



"
" Draw attention to a particular window
"
command! -bar Windicate <Cmd>call pop#windicate()<CR>

nnoremap <silent><script> <Plug>(mayhem_windicate) <Cmd>call pop#windicate(winnr())<CR>
