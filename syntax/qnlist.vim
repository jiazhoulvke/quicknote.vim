if exists("b:current_syntax") | finish | endif

syntax match qnIcon /^\s*.\ze\s\d/
syntax match qnDate /\d\{4\}-\d\{2\}-\d\{2\}/
syntax match qnDivider /│/
syntax match qnTitle /│\s\zs.*/

highlight default link qnIcon Directory
highlight default link qnDate Number
highlight default link qnDivider Comment
highlight default link qnTitle String

let b:current_syntax = "qnlist"