setlocal buftype=nofile bufhidden=wipe noswapfile cursorline nonumber norelativenumber 
setlocal signcolumn=no conceallevel=2 concealcursor=nv

nnoremap <buffer> <CR> :call quicknote#OpenSelected()<CR>
nnoremap <buffer> d    :call quicknote#DeleteSelected()<CR>
nnoremap <buffer> r    :call quicknote#ListNotes()<CR>
nnoremap <buffer> q    :bwipeout!<CR>
nnoremap <buffer> <Esc> :bwipeout!<CR>

let &l:statusline = ' QuickNote ' . repeat(' ', 10) . '[Enter:Open d:Delete q:Quit]'

if g:quicknote_use_float == 1
    " 失去焦点时自动关闭窗口
    autocmd BufLeave <buffer> ++once bwipeout!
endif