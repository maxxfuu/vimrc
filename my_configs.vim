" Personal overrides -- loaded last, wins over everything in vimrcs/.
" Open this file from inside vim with ,e

" Hybrid line numbers: current line shows its absolute number,
" all others are relative (perfect for 5j / 8k jumps).
set number
set relativenumber

" 2-space indentation (overrides basic.vim's 4). expandtab is already set
" there, so Tab inserts spaces; softtabstop makes Backspace eat a full level.
set shiftwidth=2
set tabstop=2
set softtabstop=2

" New splits land where you'd expect: :vs to the right, :sp below.
" (Vim's defaults are left/above.) Navigate between them with the C-hjkl
" maps from basic.vim, or C-w p to toggle back to the previous window.
set splitright
set splitbelow

" Cursor Dark theme (port of the VS Code theme, see ~/.vim/colors/cursor-dark.vim)
" termguicolors gives the exact hex palette; t_8f/t_8b make it work in
" terminals where vim doesn't auto-detect truecolor (tmux, some $TERMs).
if has('termguicolors')
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  set termguicolors
endif
colorscheme cursor-dark

" Squiggly underlines for diagnostics. Terminals speaking the modern escape
" codes (VTE/gnome-terminal, kitty, wezterm, ...) render a true undercurl;
" anything else falls back to a straight underline.
let &t_Cs = "\e[4:3m"   " start undercurl
let &t_Ce = "\e[4:0m"   " end underline styles
let &t_8u = "\e[58;2;%lu;%lu;%lum"   " truecolor underline color (for guisp)

" Errors: red squiggle under the offending code (VS Code's error red,
" matching the cursor-dark palette). Re-applied on any colorscheme switch.
function! s:StyleDiagnostics() abort
  hi CocErrorHighlight cterm=undercurl gui=undercurl guisp=#F44747
endfunction
augroup diagnostic_style
  autocmd!
  autocmd ColorScheme * call s:StyleDiagnostics()
augroup END
call s:StyleDiagnostics()

" Mode-dependent cursor shape (DECSCUSR escape codes):
" insert = blinking bar, replace = blinking underline, normal = steady block.
let &t_SI = "\e[5 q"
let &t_SR = "\e[3 q"
let &t_EI = "\e[2 q"
" Make the shape correct immediately on startup, and restore the terminal's
" default cursor when leaving vim.
augroup cursor_shape
  autocmd!
  autocmd VimEnter * normal! :
  autocmd VimLeave * silent !printf '\e[ q'
augroup END

" ============================================================================
" coc.nvim + clangd: LSP intellisense for C / C++ / CUDA
" (plugin: my_plugins/coc.nvim, server: ~/.local/bin/clangd,
"  settings: ~/.vim/coc-settings.json, open with :CocConfig)
" ============================================================================

" ALE off entirely -- coc handles all diagnostics. (ALE ships with the amix
" runtime so it can't be uninstalled cleanly; this is its documented
" off-switch. Delete this line to get it back for non-LSP languages.)
let g:ale_enabled = 0

" node lives in ~/.local (user-space install, no root needed).
let g:coc_node_path = expand('~/.local/bin/node')

" Diagnostics appear after you stop typing for this long (default 4000ms
" is far too slow for editor feedback).
set updatetime=300

" Keep the sign column always visible so text doesn't shift sideways
" every time a diagnostic appears/disappears.
set signcolumn=yes

" --- Completion popup ---------------------------------------------------
" Tab / Shift-Tab cycle candidates, Enter accepts.
inoremap <silent><expr> <Tab>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr> <S-Tab> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
      \ : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" --- Code navigation ----------------------------------------------------
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" K shows docs/type for the symbol under the cursor in a floating window.
nnoremap <silent> K :call ShowDocumentation()<CR>
function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

" Jump between diagnostics (errors/warnings).
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)

" --- Refactoring ----------------------------------------------------------
" ,rn renames the symbol under the cursor project-wide.
nmap <leader>rn <Plug>(coc-rename)
" ,ca shows available code actions (quick fixes) at the cursor.
nmap <leader>ca <Plug>(coc-codeaction-cursor)

" --- File tree (NERDTree, ships with the amix runtime) ---------------------
" Ctrl-B toggles the tree like VS Code's sidebar, from normal or insert mode.
" (amix already maps ,nn to the same thing and ,nf to reveal current file.)
nnoremap <silent> <C-b> :NERDTreeToggle<CR>
inoremap <silent> <C-b> <Esc>:NERDTreeToggle<CR>

" VS Code-style placement: left side, 30 columns (amix default: right, 35).
let g:NERDTreeWinPos = 'left'
let g:NERDTreeWinSize = 30

" --- System clipboard -------------------------------------------------------
" Goal on every machine: plain y / d / p talk to the OS clipboard, no "+ prefix.
"
" macOS (and any build with +clipboard): the * / + registers are already wired
" to the system pasteboard, so routing the unnamed register through them is all
" it takes. On macOS both names are the same NSPasteboard; on X11 "* is the
" middle-click PRIMARY selection, which we deliberately leave alone by using
" unnamedplus there.
if has('clipboard')
  if has('mac')
    set clipboard^=unnamed
  else
    set clipboard^=unnamedplus
  endif

" Builds without +clipboard but with +clipboard_provider (new in 9.1): the
" + / * registers can be backed by script callbacks. Back them with
" wl-copy / wl-paste (wl-clipboard, user-space install in ~/.local/bin), so
" plain y / p talk to the Wayland clipboard.
elseif has('clipboard_provider') && executable('wl-copy')
  func! s:WlAvailable() abort
    return !empty($WAYLAND_DISPLAY)
  endfunc

  " Linewise yanks keep their trailing newline so other apps see whole lines.
  " Sent via job_start, NOT system(): system() drops the terminal out of raw
  " mode while the command runs, and focus-report codes (^[[I / ^[[O) arriving
  " in that window leak into the buffer as literal text.
  func! s:WlCopy(reg, type, lines) abort
    let text = join(a:lines, "\n")
    if a:type[0] ==# 'V'
      let text ..= "\n"
    endif
    let job = job_start(['wl-copy'], #{in_mode: 'raw', stoponexit: ''})
    call ch_sendraw(job_getchannel(job), text)
    call ch_close_in(job_getchannel(job))
  endfunc

  " Text copied in other apps carries no vim register type: treat it as
  " linewise when it ends in a newline, charwise otherwise.
  " Read through a job + temp file for the same reason as s:WlCopy --
  " no system() call may run while the clipboard is involved.
  func! s:WlPaste(reg) abort
    let tmp = tempname()
    let job = job_start(['wl-paste', '--no-newline'],
        \ #{in_io: 'null', out_io: 'file', out_name: tmp, err_io: 'null'})
    for _ in range(400)
      if job_status(job) !=# 'run'
        break
      endif
      sleep 5m
    endfor
    let text = filereadable(tmp) ? join(readfile(tmp, 'b'), "\n") : ''
    call delete(tmp)
    if text =~# "\n$"
      return ['V', split(text, "\n")]
    endif
    return ['v', split(text, "\n", 1)]
  endfunc

  let v:clipproviders['wl'] = {
      \ 'available': function('s:WlAvailable'),
      \ 'copy':  {'+': function('s:WlCopy'),  '*': function('s:WlCopy')},
      \ 'paste': {'+': function('s:WlPaste'), '*': function('s:WlPaste')},
      \ }
  set clipmethod^=wl

  " Route the unnamed register through "+, so plain y / d / p hit the
  " system clipboard without needing the "+ prefix.
  if exists('+clipboard')
    set clipboard^=unnamedplus
  endif
endif

" --- Python syntax fixups ---------------------------------------------------
" vimrcs/filetypes.vim does `au FileType python syn keyword pythonDecorator
" True None False self`, which paints all four the decorator's green. Cursor
" Dark gives True/False/None the plain editor foreground and `self` its own
" rose (#c1808a), so hand the words back to the groups that carry those colors
" -- see ~/.vim/after/syntax/python.vim. A later syn keyword wins over an
" earlier one, and this file is sourced last, so this autocmd runs after theirs.
augroup cursor_dark_python
  autocmd!
  autocmd FileType python syn keyword pythonBoolean  False True
  autocmd FileType python syn keyword pythonConstant None
  autocmd FileType python syn keyword pythonClassVar self cls
augroup END

" Rainbow bracket-pair colors (plugin: my_plugins/rainbow), cycling through
" VS Code's default dark-theme bracket colors: gold -> orchid -> blue.
let g:rainbow_active = 1
let g:rainbow_conf = {
\   'guifgs': ['#FFD700', '#DA70D6', '#179FFF'],
\   'ctermfgs': ['220', '170', '75'],
\ }
