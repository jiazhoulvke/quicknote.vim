" 内部工具：文件名处理
function! s:GenerateUniqueName(content)
    let l:date = strftime("%Y%m%d")
    let l:title = substitute(a:content, '[^a-zA-Z0-9\u4e00-\u9fa5]', '', 'g')
    let l:title = strcharpart(l:title, 0, 20)
    let l:title = empty(l:title) ? "untitled" : l:title
    
    let l:base_name = l:date . "-" . l:title
    let l:final_name = l:base_name . g:quicknote_ext
    let l:counter = 1

    while filereadable(g:quicknote_path . "/" . l:final_name) && (g:quicknote_path . "/" . l:final_name) != expand("%:p")
        let l:final_name = l:base_name . "-" . l:counter . g:quicknote_ext
        let l:counter += 1
    endwhile
    return l:final_name
endfunction

function! s:FormatListLine(filename)
    let l:parts = matchlist(a:filename, '\(\d\{4\}\)\(\d\{2\}\)\(\d\{2\}\)-\(.*\)\.md')
    let l:icon = (g:quicknote_use_nerd_icons == 1) ? "󰠮 " : ""
    if !empty(l:parts)
        let l:date_str = printf("%s-%s-%s", l:parts[1], l:parts[2], l:parts[3])
        let l:title = fnamemodify(l:parts[4], ":r")
        return printf(" %s %s │ %s ", l:icon, l:date_str, l:title)
    endif
    return "  " . a:filename
endfunction

" 新建笔记
function! quicknote#NewNote()
    let l:tmp_name = ".qn_tmp_" . substitute(reltimestr(reltime()), '\.', '', 'g') . g:quicknote_ext
    let l:tmp_path = g:quicknote_path . "/" . l:tmp_name
    execute "edit " . fnameescape(l:tmp_path)
    setlocal filetype=markdown
    setlocal wrap
    
    augroup QuickNoteBufferSync
        autocmd! * <buffer>
        autocmd BufWritePost <buffer> call quicknote#SyncFileName()
        autocmd BufWipeout <buffer> call s:CleanupTmp()
    augroup END
    startinsert
endfunction

" 同步文件名
function! quicknote#SyncFileName()
    if !get(g:, 'quicknote_auto_rename', 1) | return | endif
    let l:target_name = s:GenerateUniqueName(getline(1))
    if expand("%:t") == l:target_name && expand("%:t") !~ "^\.qn_tmp" | return | endif

    let l:old_path = expand("%:p")
    let l:new_path = g:quicknote_path . "/" . l:target_name
    execute "saveas! " . fnameescape(l:new_path)
    if filereadable(l:old_path) && l:old_path != expand("%:p") | call delete(l:old_path) | endif
    redraw | echomsg "QuickNote: Filename synchronized"
endfunction

" 列表展示
function! quicknote#ListNotes()
    let l:winid = bufwinid("QuickNote_List")
    if l:winid != -1 
        call win_gotoid(l:winid) 
    else 
        if g:quicknote_use_float == 1 && has('nvim')
            let l:w = float2nr(&columns * 0.7)
            let l:h = float2nr(&lines * 0.6)
            " 修复：style 必须为 minimal，否则 Neovim 报错
            let l:opts = {
                \ 'relative': 'editor',
                \ 'width': l:w,
                \ 'height': l:h,
                \ 'row': (&lines - l:h) / 2,
                \ 'col': (&columns - l:w) / 2,
                \ 'style': 'minimal',
                \ 'border': 'rounded'
                \ }
            let l:buf = nvim_create_buf(v:false, v:true)
            call nvim_open_win(l:buf, v:true, l:opts)
        else
            " 修复：兼容 E1050 的分屏语法
            execute "topleft vertical split"
            vertical resize 40
        endif
    endif

    execute "edit QuickNote_List"
    setlocal modifiable | silent! %d _
    let l:files = globpath(g:quicknote_path, "*" . g:quicknote_ext, 0, 1)
    call sort(l:files, {a, b -> getftime(b) - getftime(a)})
    
    let l:lines = map(copy(l:files), {idx, val -> s:FormatListLine(fnamemodify(val, ":t"))})
    call setline(1, l:lines)
    let b:quicknote_raw_files = map(l:files, {idx, val -> fnamemodify(val, ":t")})
    setlocal filetype=qnlist nomodifiable
endfunction

function! quicknote#OpenSelected()
    let l:idx = line('.') - 1
    if !exists('b:quicknote_raw_files') || l:idx < 0 || l:idx >= len(b:quicknote_raw_files) | return | endif
    let l:target = g:quicknote_path . "/" . b:quicknote_raw_files[l:idx]
    bwipeout!
    execute "edit " . fnameescape(l:target)
    augroup QuickNoteBufferSync
        autocmd! * <buffer>
        autocmd BufWritePost <buffer> call quicknote#SyncFileName()
    augroup END
endfunction

function! quicknote#DeleteSelected()
    let l:idx = line('.') - 1
    if !exists('b:quicknote_raw_files') || l:idx < 0 || l:idx >= len(b:quicknote_raw_files) | return | endif
    let l:target_name = b:quicknote_raw_files[l:idx]
    if confirm("Delete: " . l:target_name . "?", "&Yes\n&No", 2) == 1
        call delete(g:quicknote_path . "/" . l:target_name)
        call quicknote#ListNotes()
    endif
endfunction

function! s:CleanupTmp()
    let l:path = expand("%:p")
    if l:path =~ "\.qn_tmp" && filereadable(l:path) | call delete(l:path) | endif
endfunction