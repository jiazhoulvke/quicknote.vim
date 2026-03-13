if exists('g:loaded_quicknote') | finish | endif
let g:loaded_quicknote = 1

let g:quicknote_path = get(g:, 'quicknote_path', expand('~/notes'))
let g:quicknote_ext  = get(g:, 'quicknote_ext', '.md')
let g:quicknote_auto_rename = get(g:, 'quicknote_auto_rename', 1)
let g:quicknote_use_nerd_icons = get(g:, 'quicknote_use_nerd_icons', 1)
let g:quicknote_use_float = get(g:, 'quicknote_use_float', 0)

if !isdirectory(g:quicknote_path)
    call mkdir(g:quicknote_path, "p")
endif

command! QuickNoteNew    call quicknote#NewNote()
command! QuickNoteList   call quicknote#ListNotes()
