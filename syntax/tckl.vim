
if exists("b:current_syntax")
  finish
endif

" --- 1. Comments ---
" Matches # followed by anything until the end of the line
syn match tcklComment "#.*$" contains=@Spell

" --- 2. Main Keywords ---
" Top-level declarations
syn keyword tcklKeyword automaton contract refines

" Inner block keywords (from the ECA logic)
syn keyword tcklAction initial accepting edge

" --- 3. Functions & Special Constants ---
" Built-in functions defined in function_name
syn keyword tcklFunction copy add_self_loops

" The 'P' used in contract definitions (e.g., P <= 0.5)
syn keyword tcklConstant P

" Infinity constants
syn match tcklConstant "\c-\?inf"

" --- 4. Types and Suffixes ---
" Clock constraint types: r, h, p
syn keyword tcklType r h p

" --- 5. Numbers and Percentages ---
" Matches the PERCENTAGE regex: 0, 0.xx, 1, 1.00
syn match tcklFloat "\<0\(\.\d*\)\?\>\|\<1\(\.0\+\)\?\>"

" Matches INTEGER and UNSIGNED_INT
syn match tcklNumber "-\?\d\+"

" --- 6. Operators ---
" Comparison operators (<, >, <=, >=)
syn match tcklOperator "<=\|>=\|<\|>"

" Structural operators (=, ., comma)
syn match tcklOperator "=\|\.\|,"

" --- 7. Delimiters ---
" Braces, Brackets, Parentheses
syn match tcklDelimiter "[(){}\[\]]"

" --- 8. Identifiers ---
" Generic names for automata, contracts, events, variables
" Defined after keywords to ensure keywords take precedence
syn match tcklIdentifier "\<[a-zA-Z_][a-zA-Z0-9_]*\>"

" --- 9. Highlighting Links ---

let b:current_syntax = "tckl"

hi def link tcklComment    Comment
hi def link tcklKeyword    Structure
hi def link tcklAction     Statement
hi def link tcklFunction   Function
hi def link tcklConstant   Constant
hi def link tcklType       Type
hi def link tcklFloat      Float
hi def link tcklNumber     Number
hi def link tcklOperator   Operator
hi def link tcklDelimiter  Delimiter
hi def link tcklIdentifier Identifier
