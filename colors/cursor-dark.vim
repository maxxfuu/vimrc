" cursor-dark.vim -- Vim port of the Cursor Dark VS Code theme
" (cedricverlinden.cursor-dark). Palette taken verbatim from the
" extension's cursor-dark.json.
"
" bg #1a1a1a   panels #141414   fg #d6d6dd   comment #6d6d6d
" keyword/op #83d6c5   storage/type #82d2ce   string #e394dc
" func/type-name #efb080   number #ebc88d   const #f8c762
" preproc #a8cc7c   class #87c3ff   attr/call #aaa0fa   error #f44747

set background=dark
highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'cursor-dark'

" ---------------------------------------------------------------- UI chrome
hi Normal       guifg=#d6d6dd guibg=#1a1a1a ctermfg=253 ctermbg=234
hi NormalFloat  guifg=#d6d6dd guibg=#141414 ctermfg=253 ctermbg=233
hi Cursor       guifg=#1a1a1a guibg=#ffffff
hi CursorLine   guibg=#292929 cterm=NONE ctermbg=235
hi CursorColumn guibg=#292929 ctermbg=235
hi ColorColumn  guibg=#232323 ctermbg=235
hi LineNr       guifg=#505050 guibg=#1a1a1a ctermfg=239 ctermbg=234
hi CursorLineNr guifg=#ffffff guibg=#1a1a1a gui=NONE ctermfg=231 cterm=NONE
hi SignColumn   guifg=#505050 guibg=#1a1a1a ctermfg=239 ctermbg=234
hi FoldColumn   guifg=#505050 guibg=#1a1a1a ctermfg=239 ctermbg=234
hi Folded       guifg=#6d6d6d guibg=#232323 ctermfg=242 ctermbg=235
hi VertSplit    guifg=#2f2f2f guibg=#1a1a1a gui=NONE ctermfg=236 cterm=NONE
hi StatusLine   guifg=#d6d6dd guibg=#141414 gui=NONE ctermfg=253 ctermbg=233 cterm=NONE
hi StatusLineNC guifg=#6d6d6d guibg=#141414 gui=NONE ctermfg=242 ctermbg=233 cterm=NONE
hi TabLine      guifg=#6d6d6d guibg=#141414 gui=NONE ctermfg=242 ctermbg=233 cterm=NONE
hi TabLineSel   guifg=#d6d6dd guibg=#1a1a1a gui=NONE ctermfg=253 ctermbg=234 cterm=NONE
hi TabLineFill  guifg=#141414 guibg=#141414 ctermfg=233 ctermbg=233
hi Visual       guibg=#404040 ctermbg=238
hi Search       guifg=#1a1a1a guibg=#f8c762 ctermfg=234 ctermbg=221
hi IncSearch    guifg=#1a1a1a guibg=#efb080 gui=NONE ctermfg=234 ctermbg=216 cterm=NONE
hi CurSearch    guifg=#1a1a1a guibg=#efb080 ctermfg=234 ctermbg=216
hi MatchParen   guifg=#ffffff guibg=#505050 gui=bold ctermfg=231 ctermbg=239 cterm=bold
hi Pmenu        guifg=#d6d6dd guibg=#141414 ctermfg=253 ctermbg=233
hi PmenuSel     guifg=#ffffff guibg=#404040 ctermfg=231 ctermbg=238
hi PmenuSbar    guibg=#232323 ctermbg=235
hi PmenuThumb   guibg=#505050 ctermbg=239
hi WildMenu     guifg=#ffffff guibg=#404040 ctermfg=231 ctermbg=238
hi NonText      guifg=#505050 ctermfg=239
hi SpecialKey   guifg=#505050 ctermfg=239
hi Whitespace   guifg=#505050 ctermfg=239
hi Directory    guifg=#87c3ff ctermfg=111
hi Title        guifg=#aaa0fa gui=bold ctermfg=141 cterm=bold
hi ErrorMsg     guifg=#f44747 guibg=NONE gui=bold ctermfg=203 cterm=bold
hi WarningMsg   guifg=#f8c762 ctermfg=221
hi ModeMsg      guifg=#d6d6dd gui=bold ctermfg=253 cterm=bold
hi MoreMsg      guifg=#83d6c5 ctermfg=115
hi Question     guifg=#83d6c5 ctermfg=115

" ---------------------------------------------------------------- syntax
hi Comment      guifg=#6d6d6d gui=italic ctermfg=242 cterm=italic
hi Constant     guifg=#f8c762 ctermfg=221
hi String       guifg=#e394dc ctermfg=182
hi Character    guifg=#e394dc ctermfg=182
hi Number       guifg=#ebc88d ctermfg=222
hi Float        guifg=#ebc88d ctermfg=222
hi Boolean      guifg=#82d2ce ctermfg=116
hi Identifier   guifg=#d6d6dd gui=NONE ctermfg=253 cterm=NONE
hi Function     guifg=#efb080 ctermfg=216
hi Statement    guifg=#83d6c5 gui=NONE ctermfg=115 cterm=NONE
hi Conditional  guifg=#83d6c5 ctermfg=115
hi Repeat       guifg=#83d6c5 ctermfg=115
hi Label        guifg=#83d6c5 ctermfg=115
hi Operator     guifg=#83d6c5 ctermfg=115
hi Keyword      guifg=#83d6c5 ctermfg=115
hi Exception    guifg=#83d6c5 ctermfg=115
hi PreProc      guifg=#a8cc7c ctermfg=150
hi Include      guifg=#a8cc7c ctermfg=150
hi Define       guifg=#a8cc7c ctermfg=150
hi Macro        guifg=#a8cc7c ctermfg=150
hi PreCondit    guifg=#a8cc7c ctermfg=150
hi Type         guifg=#82d2ce gui=NONE ctermfg=116 cterm=NONE
hi StorageClass guifg=#82d2ce ctermfg=116
hi Structure    guifg=#82d2ce ctermfg=116
hi Typedef      guifg=#82d2ce ctermfg=116
hi Special      guifg=#efb080 ctermfg=216
hi SpecialChar  guifg=#f8c762 ctermfg=221
hi Delimiter    guifg=#d6d6dd ctermfg=253
hi SpecialComment guifg=#6d6d6d gui=italic ctermfg=242 cterm=italic
hi Debug        guifg=#83d6c5 ctermfg=115
hi Underlined   guifg=#87c3ff gui=underline ctermfg=111 cterm=underline
hi Ignore       guifg=#505050 ctermfg=239
hi Error        guifg=#f44747 guibg=NONE gui=bold ctermfg=203 cterm=bold
hi Todo         guifg=#f8c762 guibg=NONE gui=bold,italic ctermfg=221 cterm=bold,italic

" ---------------------------------------------------------------- diffs
hi DiffAdd      guifg=NONE guibg=#22321f ctermbg=22
hi DiffChange   guifg=NONE guibg=#2c2a1e ctermbg=58
hi DiffText     guifg=NONE guibg=#4a4020 ctermbg=94
hi DiffDelete   guifg=#f44747 guibg=#321f1f ctermfg=203 ctermbg=52
hi diffAdded    guifg=#a8cc7c ctermfg=150
hi diffRemoved  guifg=#f44747 ctermfg=203

" ---------------------------------------------------------------- spell
hi SpellBad     guisp=#f44747 gui=undercurl cterm=underline
hi SpellCap     guisp=#f8c762 gui=undercurl cterm=underline
hi SpellLocal   guisp=#83d6c5 gui=undercurl cterm=underline
hi SpellRare    guisp=#aaa0fa gui=undercurl cterm=underline

" ----------------------------------------- groups for after/syntax/c.vim
hi cursorDarkFunction  guifg=#efb080 ctermfg=216
hi cursorDarkOperator  guifg=#83d6c5 ctermfg=115
hi cursorDarkDelimiter guifg=#83d6c5 ctermfg=115
hi cursorDarkProperty  guifg=#aa9bf5 ctermfg=141

" ------------------------------------------------- C / C++ / CUDA touches
" Match VS Code: #include directive green, class names blue, `this` teal.
hi link cIncluded String
hi cStatement    guifg=#83d6c5 ctermfg=115
hi cppStructure  guifg=#82d2ce ctermfg=116
hi link cppStatement Keyword
hi cppSTLnamespace guifg=#d1d1d1 ctermfg=252
