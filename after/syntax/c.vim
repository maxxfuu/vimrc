" Cursor Dark extras for C/C++/CUDA.
" Vim's stock C syntax leaves function names, operators, separators and
" struct members unhighlighted; VS Code colors them, so match its scopes:
"   function name (definition or call)  -> orange  #efb080
"   operators + - * / = < > ! & | ^ ~ ? -> teal    #83d6c5
"   separators , ;                      -> teal    #83d6c5
"   member after '.'  (blockIdx.x)      -> purple  #AA9BF5
" Keywords (for, if, sizeof, return...) always outrank syn-match rules,
" so `for (` and `sizeof(` keep their keyword color, not the function one.
" NOTE: / and * are matched separately, with a lookahead that refuses the
" first char of // and /* -- otherwise this rule (defined after the stock C
" syntax) outranks the comment region at its start position and comments
" never turn gray.
syn match cursorDarkOperator  "[-+%=<>!&|^~?]"
syn match cursorDarkOperator  "/\%([/*]\)\@!"
syn match cursorDarkOperator  "\*"
syn match cursorDarkDelimiter "[,;]"
syn match cursorDarkProperty  "\.\zs\h\w*"
syn match cursorDarkFunction  "\<\h\w*\ze\s*("

" Colors live in the cursor-dark colorscheme; these links are a fallback
" so the groups stay sane if another colorscheme is active.
hi def link cursorDarkOperator  Operator
hi def link cursorDarkDelimiter Delimiter
hi def link cursorDarkProperty  Identifier
hi def link cursorDarkFunction  Function
