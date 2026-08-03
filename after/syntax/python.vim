" Cursor Dark extras for Python / PyTorch.
" Companion to the C/CUDA file next door. Vim's stock python.vim is close but
" lumps together tokens that VS Code's Python grammar (MagicPython) splits, and
" leaves call sites and parameters uncolored entirely. Each rule below names
" the TextMate scope it is reproducing; the actual colors live in
" ~/.vim/colors/cursor-dark.vim so that :colorscheme reloads keep working.

" --- def / class / lambda are `storage`, not `keyword` -----------------------
" MagicPython: storage.type.function.python (#82d2ce) for def, .class.python
" for class, storage.modifier.declaration.python for global/nonlocal -- all a
" shade bluer than keyword.control (#83d6c5). Everything else in vim's
" pythonStatement is keyword.control.flow.python, which the theme italicizes.
" Rebuilt from scratch because `def`/`class` carry nextgroup= chains.
syn clear pythonStatement
syn keyword pythonFlow    as assert break continue del pass return with yield
syn keyword pythonStorage lambda global nonlocal
syn keyword pythonStorage class nextgroup=pythonClass skipwhite
syn keyword pythonStorage def   nextgroup=pythonFunction skipwhite
syn match   pythonStatement "\<type\ze\s\+\h\w*" nextgroup=pythonType skipwhite

" --- built-in types vs. built-in functions -----------------------------------
" support.type.python (#82d2ce) for the type-ish builtins, everything else
" stays support.function.builtin.python (#efb080, vim's pythonBuiltin).
" `super` is not a type but MagicPython files it here on purpose.
syn keyword pythonBuiltinType bool bytearray bytes classmethod complex dict
syn keyword pythonBuiltinType float frozenset int list object property set
syn keyword pythonBuiltinType slice staticmethod str tuple type super

" --- call sites --------------------------------------------------------------
" meta.function-call.generic.python (#aaa0fa): any `name(` that isn't a
" keyword. `syn keyword` always outranks `syn match`, so builtins keep their
" orange and `if (` / `return (` keep their keyword color for free. The
" lookbehind is what keeps `def foo(` / `class Foo(` out -- those names are
" entity.name.function / entity.name.type.class instead.
syn match cursorDarkPyCall
      \ "\%(\<\%(def\|class\)\s\+\)\@10<!\<\h\w*\ze\s*(" display

" --- member access ----------------------------------------------------------
" Every builtin list in MagicPython is guarded by (?<!\.), so after a dot the
" builtins lose their status: `t.bool()` is meta.function-call.generic (#aaa0fa,
" not the #82d2ce of the `bool` type) and `t.max` is meta.attribute (#d6d6dd,
" not the #efb080 of the `max` function). `syn keyword` has no lookbehind, so
" instead wrap member access in a match that simply doesn't offer the builtin
" groups in its contains list -- a keyword can only fire where it is in scope.
" Replaces stock python.vim's pythonAttribute, which did the plain-attribute
" half of this but let the builtins through.
silent! syn clear pythonAttribute
syn match cursorDarkPyMember "\.\s*\h\w*\>" display transparent
      \ contains=cursorDarkPyCall,cursorDarkPyMagic,pythonMagicVar

" --- dunders -----------------------------------------------------------------
" support.function.magic.python (#efb080) for the ones Python calls for you,
" support.variable.magic.python (#d6d6dd) for the ones that just hold data.
" Defined after the call rule so `self.__len__()` stays orange; the plain-data
" list is a `syn keyword` so it outranks the match for `__name__` & co.
syn match   cursorDarkPyMagic "\<__\w\+__\>" display
syn keyword pythonMagicVar __all__ __annotations__ __bases__ __builtins__
syn keyword pythonMagicVar __class__ __classcell__ __closure__ __code__
syn keyword pythonMagicVar __debug__ __defaults__ __dict__ __doc__ __file__
syn keyword pythonMagicVar __func__ __future__ __globals__ __kwdefaults__
syn keyword pythonMagicVar __match_args__ __members__ __metaclass__
syn keyword pythonMagicVar __methods__ __module__ __mro__ __mro_entries__
syn keyword pythonMagicVar __name__ __package__ __path__ __post_init__
syn keyword pythonMagicVar __qualname__ __self__ __signature__ __slots__
syn keyword pythonMagicVar __spec__ __subclasses__ __traceback__ __version__
syn keyword pythonMagicVar __weakref__ __wrapped__

" --- parameters and keyword arguments ---------------------------------------
" variable.parameter.function.language.python (#f8c762 + italic, the italic
" coming from the theme's blanket `variable.parameter` rule).
"
" A def's parameter list is reached through the def -> name -> params chain, so
" pythonFunction gets a nextgroup. The container is `transparent` with an
" explicit contains list: commas, parens, `=` and default values keep the plain
" foreground VS Code gives them, and pythonBuiltin is deliberately absent so a
" parameter named `input` or `max` is still a parameter.
syn clear pythonFunction
syn match pythonFunction "\h\w*" display contained
      \ nextgroup=cursorDarkPyParams skipwhite
syn match cursorDarkPyParams "(\_[^()]*)" display contained transparent
      \ contains=cursorDarkPyParam,cursorDarkPySelfParam,pythonComment,
      \ pythonString,pythonRawString,pythonFString,pythonRawFString,
      \ pythonBytes,pythonRawBytes,pythonNumber,pythonBoolean,pythonConstant
syn match cursorDarkPyParam "[(,]\_s*\*\{0,2}\zs\h\w*" display contained
" ...special.self.python is a longer scope than the generic parameter one, so
" it wins in VS Code and `self` in a signature is orange, not gold. Defined
" last so vim's "same start position, last item wins" rule agrees.
syn match cursorDarkPySelfParam "[(,]\_s*\zs\%(self\|cls\)\>" display contained

" variable.parameter.function-call.python: a keyword argument at a call site.
" MagicPython only tags `name=` inside a call's parens; matching that in vim
" would mean wrapping every call in a region, so lean on PEP 8 instead --
" keyword arguments are written `dim=2` while assignments get spaces (`x = 2`).
syn match cursorDarkPyKwarg "\<\h\w*\ze=[^=]" display

" True / False / None are constant.language.python, a scope no rule in
" cursor-dark.json matches, so VS Code renders them in the plain editor
" foreground. These two groups are the only ones syntax/python.vim claims with
" `hi! def link`, whose bang beats what the colorscheme already set -- so they
" have to be re-pointed here, after that file has had its say. Guarded, since
" this is the one place that reaches for a cursor-dark group by name.
if get(g:, 'colors_name', '') ==# 'cursor-dark'
  hi! link pythonBoolean  cursorDarkPyPlain
  hi! link pythonConstant cursorDarkPyPlain
endif

" Colors live in the cursor-dark colorscheme; these links are a fallback so the
" groups stay sane if another colorscheme is active.
hi def link pythonFlow          Statement
hi def link pythonStorage       Structure
hi def link pythonBuiltinType   Type
hi def link pythonMagicVar      Identifier
hi def link cursorDarkPyCall    Function
hi def link cursorDarkPyMagic   Function
hi def link cursorDarkPyParam   Identifier
hi def link cursorDarkPySelfParam Identifier
hi def link cursorDarkPyKwarg   Identifier
