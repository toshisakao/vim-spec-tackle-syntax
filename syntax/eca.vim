
if exists("b:current_syntax")
  finish
endif

" --- 1. Comments ---
" Matches # followed by anything until the end of the line
syn match ecaComment "#.*$" contains=@Spell


" --- 2. Keywords ---
" The main structural keywords of your language
syn keyword ecaKeyword initial accepting edge


" --- 3. Types and Constants ---
" Clock constraint types (r, h, p)
syn keyword ecaType r h p

" Infinity (inf, -inf, INF, -INF)
syn match ecaInfinity "\c-\?inf"

" Integers (positive and negative)
syn match ecaNumber   "-\?\d\+"


" --- 4. Identifiers ---
" Matches generic names (Events, Variables)
" We define this AFTER keywords so keywords take precedence.
syn match ecaIdentifier "\<[a-zA-Z_][a-zA-Z0-9_]*\>"


" --- 5. Operators and Delimiters ---
" Comparison operators
syn match ecaOperator "<=\|>=\|<\|>"

" Delimiters: [ ] , { }
syn match ecaDelimiter "[\[\],{}]"


" --- 6. Highlighting Links ---
" Connects your custom groups to standard Vim colors

let b:current_syntax = "eca"

hi def link ecaComment    Comment
hi def link ecaKeyword    Statement
hi def link ecaType       Type
hi def link ecaNumber     Number
hi def link ecaInfinity   Constant
hi def link ecaIdentifier Identifier
hi def link ecaOperator   Operator
hi def link ecaDelimiter  Delimiter
