if exists("g:mayhem_loaded_cmdline")
  finish
endif
let g:mayhem_loaded_cmdline = 1

augroup mayhem_cmdline
  autocmd!

	autocmd CmdlineChanged [:\/\?] call wildtrigger()

	autocmd CmdlineEnter [:\/\?] set wildmode=noselect:lastused,full
	autocmd CmdlineEnter [\/\?] set pumheight=8

	autocmd CmdlineLeave [:\/\?] set pumheight=30 wildmode=full
augroup END
