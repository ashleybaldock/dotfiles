if exists("g:mayhem_loaded_cmdline")
  finish
endif
let g:mayhem_loaded_cmdline = 1

augroup mayhem_cmdline
  autocmd!

	autocmd CmdlineChanged [:\/\?] call wildtrigger()

	autocmd CmdlineEnter [:\/\?] {
    call conf#remember(':/?', '&wildmode')
    set wildmode=noselect:lastused,full
  }
	autocmd CmdlineEnter [\/\?] {
    call conf#remember(':/?', '&pumheight')
    set pumheight=8
  }

	autocmd CmdlineLeave [:\/\?] {
    set pumheight=30 wildmode=full
    call conf#restore(':/?')
  }
augroup END
