if exists("g:mayhem_autoloaded_conf") || &cp
  finish
endif
let g:mayhem_autoloaded_conf = 1

"
" Related:
"   $VIMHOME/plugin/conf.vim
"

"
" Store settings for later restoration
"
"  a:key     : name for group of stored settings
"              used to restore them all with conf#restore()
"  a:setting : string, exec'd to get value to store
"              used when restoring it later
"  return    : the stored value of a:setting
"              this is useful to append to a setting, e.g.
"     let &virtualedit = conf#remember('x', '&virtualedit')..',block'
"
"  A setting can only be stored once under a given key
"  When conf#restore('key') is called, all settings for that key
"  are restored, and the key can be used again, e.g.:
"
"  func EnterModeA()
"    let &virtualedit = conf#remember('A', '&virtualedit')..',block'
"  endf
"  func LeaveModeA()
"    conf#restore('A')
"  endf
"  echom &virtualedit  -> 'onemore'
"  call EnterModeA()   <- Saves previous value for &virtualedit
"  echom &virtualedit  -> 'onemore,block'
"  call EnterModeA()   <- &virtualedit has already been saved,
"                         the saved value is combined with ',block'
"  echom &virtualedit  -> 'onemore,block'
"  call LeaveModeA()   <- Stored value is restored
"  echom &virtualedit  -> 'onemore'
"
let s:memories = {}

function! s:GetSetting(setting) abort
  exec 'let v = '..a:setting
  return v
endfunc

function! conf#remember(key, setting) abort
  let s:memories[a:key] = get(s:memories, a:key, {})
  let s:memories[a:key][a:setting] =
        \ get(s:memories[a:key], a:setting, s:GetSetting(a:setting))
  return s:memories[a:key][a:setting]
endfunc

"
" conf#restore any settings previously saved by conf#remember()
"
"  a:key     : name of group of stored settings to restore
"
function! conf#restore(group) abort
  if has_key(s:memories, a:group)
    for [key, value] in items(remove(s:memories, a:group))
      exec 'let ' .. key .. ' = ''' .. value .. ''''
    endfor
  endif
endfunc

