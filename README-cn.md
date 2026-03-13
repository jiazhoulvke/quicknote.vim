# QuickNote.vim 🚀

快速创建、管理和同步文件名摘要的纯原生 Vim 笔记插件。

## 特性

- **智能重命名**: 保存时自动根据第一行内容更新文件名（支持中文）。
- **极速新建**: `QuickNoteNew` 直接开启插入模式。
- **美化列表**: 日期对齐、Nerd Fonts 支持，适配分屏与浮窗。
- **便捷导航**: 可直接从列表界面打开或删除笔记。
- **生态集成**: 完美配合 Leaderf 搜索内容。

## 安装 (vim-plug)

```vim
Plug 'jiazhoulvke/quicknote.vim'
```

## 快捷键建议

```vim
nnoremap <leader>nn :QuickNoteNew<CR>
nnoremap <leader>nl :QuickNoteList<CR>
```

## 配置

```vim
let g:quicknote_path = '~/notes'           " 笔记存储路径
let g:quicknote_ext = '.md'               " 文件后缀名
let g:quicknote_auto_rename = 1           " 启用/禁用自动重命名 (1=启用, 0=禁用)
let g:quicknote_use_float = 0             " 列表使用浮动窗口 (1=启用, 0=禁用)
let g:quicknote_use_nerd_icons = 1        " 在列表中显示图标 (1=启用, 0=禁用)
```

## 列表窗口控制

查看笔记列表 (`:QuickNoteList`) 时，使用这些按键：

- `<CR>` (回车): 打开选中的笔记
- `d`: 删除选中的笔记
- `r`: 刷新列表
- `q` 或 `<Esc>`: 关闭列表窗口

## Leaderf 配合

```vim
" 搜索笔记文件名
nnoremap <silent> <leader>nf <ESC>:LeaderfFile <C-R>=g:quicknote_path<CR><CR>
" 搜索笔记全文
nnoremap <silent> <leader>ng <ESC>:Leaderf rg --live <C-R>=g:quicknote_path<CR><CR>
```
