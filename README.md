# QuickNote.vim 🚀

A pure native Vim note-taking plugin for quickly creating, managing, and synchronizing filename summaries.

## Features

- **Smart Renaming**: Automatically updates filename based on first line content when saving (supports Chinese).
- **Quick Creation**: `QuickNoteNew` directly enters insert mode.
- **Beautiful List**: Date alignment, Nerd Fonts support, adapted for split panes and floating windows.
- **Easy Navigation**: Open or delete notes directly from the list interface.
- **Ecosystem Integration**: Perfectly integrates with Leaderf for content search.

## Installation (vim-plug)

```vim
Plug 'jiazhoulvke/quicknote.vim'
```

## Suggested Key Mappings

```vim
nnoremap <leader>nn :QuickNoteNew<CR>
nnoremap <leader>nl :QuickNoteList<CR>
```

## Configuration

```vim
let g:quicknote_path = '~/notes'           " Storage path for notes
let g:quicknote_ext = '.md'               " File extension
let g:quicknote_auto_rename = 1           " Enable/disable auto renaming (1=on, 0=off)
let g:quicknote_use_float = 0             " Use floating window for list (1=on, 0=off)
let g:quicknote_use_nerd_icons = 1        " Show icons in list (1=on, 0=off)
```

## List Window Controls

When viewing the note list (`:QuickNoteList`), use these keys:

- `<CR>` (Enter): Open selected note
- `d`: Delete selected note
- `r`: Refresh the list
- `q` or `<Esc>`: Close the list window

## Leaderf Integration

```vim
" Search notes names
nnoremap <silent> <leader>nf <ESC>:LeaderfFile <C-R>=g:quicknote_path<CR><CR>
" Search full note content
nnoremap <silent> <leader>ng <ESC>:Leaderf rg --live <C-R>=g:quicknote_path<CR><CR>
```
