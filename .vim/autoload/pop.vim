if exists("g:mayhem_autoloaded_pop") || &cp
  finish
endif
let g:mayhem_autoloaded_pop = 1

"
" Related:
"   $VIMHOME/plugin/pop.vim
"   $VIMHOME/plugin/borders.vim
"   $VIMHOME/plugin/signs.vim
"


 " h:'1,10',w:'4,10'
 " h:',10',w:'4,'

let s:borders = #{
  \ thinsharp: #{
  \  bd:'┌─┐'..
  \     '│ │'..
  \     '└─┘',
  \ },
  \ thinround: #{
  \  bd:'╭─╮'..
  \     '│ │'..
  \     '╰─╯',
  \ },
  \ brace: #{
  \  bd:'╭ ╮'..
  \     '│ │'..
  \     '╰ ╯', 
  \ },
  \ bracelong: #{
  \  bd:'⎧ ⎫'..
  \     '│ │'..
  \     '⎩ ⎭',
  \ },
  \ exclam: #{
  \  bd:'!!!'..
  \     '! !'..
  \     '!!!',
  \ },
  \}

function! pop#bd2bdchars(name) abort
  if has_key(s:borders, a:name)
    return (s:borders[a:name].bd)
  endif
  return ['?','?','?','?','?','?','?','?']
endfunc

"   \  bd:' ╶╮'..
"   \     '⎨ ⎬'..
"   \     '╰╴ ',

"  mk:'x x'..
"    \'   '..
"    \'xxx'

"   bd:'mmm'..   
"     \'│ │'..   
"     \'mmm',    

" 􀰬 􀰬️⃟ 􀰬️⃘ 􀰬︎⃣ 􀰬️⃝ 􀰬️⃤ 􀰬️̶ 􀰬️̸ 􀰬️̵ 􀰬️⃡ 
"
" 􂀙 􂀙️⃟ 􂀙️⃘ 􂀙️⃝ 􂀙︎⃣ 􂀙︎⃤  􂀙︎⃪ 􂀙️⃒ 􂀙️⃦ 􂀙️̿ 􂀙️̅ 􂀙️̻ 
"
" 􀐩􀐩️⃟􀐩️⃘􀐩️⃦􀐩︎⃣􀐩︎⃤􀐩️⃝  􂇏 􂇏️⃟ 􂇏️⃘ 􂇏️⃦ 􂇏️⃓ 􂇏️̶ 􂇏︎⃣ 􂇏︎⃤ 􂇏️⃝   􃜟 􃜟️⃟ 􃜟️⃘ 􃜟︎⃣ 􃜟️⃤ 􃜟️⃝ 
"
"  􀇰 􁷁 􀣠 􀣡 􀭆 􀭇 􀮐
" ╭╴ popinfo ╶─╮
" ⎬            ⎨───────╮          
" │ 􀇰 􂇏 (x,y)        │
" │   􀏜#️ 𝟤𝟤  􀐩️⃝  x,y    │
" │  􂠹 33   􂠷 22         │
" ╰────────────────────╯
function! pop#pop(popwid, key) abort
  if a:key == "\<LeftMouse>"
    " Click location
    let mpos = getmousepos()
    let screen_x = get(mpos, 'screencol')
    let screen_y = get(mpos, 'screenrow')
    let ev_wid = get(mpos, 'winid')
    let win_x = get(mpos, 'wincol')
    let win_y = get(mpos, 'winrow')
    let line = get(mpos, 'line')
    let column = get(mpos, 'column')
    let coladd = get(mpos, 'coladd')

    " Click was on a window (if not, probably command line)
    let overwin = ev_wid > 0
    " Click was on this popup
    let over = ev_wid == a:popwid
    " Highest popup at click location
    let loc_wid = popup_locate(win_x, win_y)
    let loc_mismatch = loc_wid > 0 && loc_wid != ev_wid
    " Click was on a line between windows
    let oversep = line == 0 || column == 0

    " Popup options
    let popts = popup_getoptions(a:popwid)
    let border = get(popts, 'border', [0,0,0,0])
    let padding = get(popts, 'padding', [0,0,0,0])

    " Popup sizes
    let popos = popup_getpos(a:popwid)
    let pop_x = get(popos, 'col')
    let pop_y = get(popos, 'line')
    let pop_w = get(popos, 'width')
    let pop_h = get(popos, 'height')
    let core_x = get(popos, 'core_col')
    let core_y = get(popos, 'core_line')
    let core_w = get(popos, 'core_width')
    let core_h = get(popos, 'core_height')
    let firstline = get(popos, 'firstline')
    let lastline = get(popos, 'lastline')
    let scrollbar = get(popos, 'scrollbar')
    let visible = get(popos, 'visible')

    return 1
  endif
  if a:key == 'x'
    call popup_close(a:winid)
    return 1
  endif
  return 0
endfunc

function! pop#propup() abort
	call prop_type_add('propup', {})

endfunc


"
" Draw attention to a particular window
"
function! pop#windicate(winid = win_getid(), options = {}) abort
  let content = get(a:options, 'content', 1)
  let time = get(a:options, 'time', 4000)
  let opacity = get(a:options, 'opacity', 50)
  let highlight = get(a:options, 'highlight', 'Error')
  let borderhighlight = get(a:options, 'borderhighlight', ['Error'])
  let borderstyle = get(a:options, 'borderstyle', 'exclam')

  let bd = [1, 1, 1, 1]

  let winfo = getwininfo(a:winid)->get(0)

  let wtextoff = get(winfo, 'textoff')
  let wcol = get(winfo, 'wincol')
  let wdispcol = max([0, wcol - bd[3]])
  let wcontentcol = wcol + wtextoff

  let ww = get(winfo, 'width')
  let wdispw = ww - bd[1] - bd[3]
  let wcontentw = wdispw - wtextoff

  let wstatush = get(winfo, 'status_height')
  let wwinbar = get(winfo, 'winbar')
  let wrow = get(winfo, 'winrow')
  let wdisprow = max([0, wrow - bd[0]])
  let wcontentrow = wrow + wwinbar

  let wh = get(winfo, 'height')
  let wdisph = wh - bd[0] - bd[2]
  let wcontenth = wh - wstatush - wwinbar

  let popid = popup_create('colcol', #{
  \ line: content ? wcontentrow : wdisprow,
  \ col: content ? wcontentcol : wdispcol,
  \ pos: 'topleft', posinvert: 0, flip: 0, fixed: 1,
  \ padding: [0, 0, 0, 0],
  \ border: bd,
  \ borderchars: ['!','!','!','!','!','!','!','!'],
  \ maxheight: content ? wcontenth : wdisph,
  \ minheight: content ? wcontenth : wdisph,
  \ maxwidth: content ? wcontentw : wdispw,
  \ minwidth: content ? wcontentw : wdispw,
  \ opacity: opacity,
  \ time: time,
  \ highlight: highlight,
  \ borderhighlight: borderhighlight,
  \ })
endfunc
