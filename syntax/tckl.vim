" Vim syntax file

if exists("b:current_syntax")
  finish
endif

" --- 1. Basic Lark Structure ---

" Meta-statements (%import, %ignore)
syn match larkStatement "^\s*%\(ignore\|import\|declare\|override\|extend\)"

" Rules (lowercase start) - e.g., start, automaton_block
syn match larkRule "^\s*!\?[_?]\?[a-z]\w*"

" Tokens (uppercase start) - e.g., NAME, INTEGER
syn match larkToken "^\s*_\?[A-Z]\w*"

" Operators in Lark definition
syn match larkOperator "|\|:\|(\|)\|\[\|\]\|{\|}\|->\|+\|\*\|?"

" --- 2. Your Specific DSL Keywords ---

" Keywords specific to your grammar. 
" We use 'contained' so they are highlighted even inside Strings (e.g. "automaton")
syn keyword larkDSLKeyword contained automaton contract refines initial accepting edge
syn keyword larkDSLKeyword contained copy add_self_loops P
syn keyword larkDSLType    contained r h p
syn keyword larkDSLConst   contained true false inf Inf
syn match   larkDSLNumber  contained "\d\+"

" --- 3. Strings and Regex ---

" Regex patterns (standard Lark regex)
" Handles escaped slashes strictly
syn match regex_symbols contained /\(\(\\\)\@<=\(\\\\\)*\)\@<!\(+\|(\|)\|{\|}\|\[\|\]\|+\|\*\|?\|\.\|\^\|\$\||\)/
syn region larkRegex start="/" end="/" skip="\\." contains=regex_symbols

" Strings
" We add 'contains=larkDSL...' so your keywords pop out inside the grammar definitions
syn region larkString start='"' end='"' skip='\\"' contains=larkDSLKeyword,larkDSLType,larkDSLNumber,larkDSLConst

" --- 4. Comments ---

" Standard Lark Comments (//)
syn match larkComment "//.*$"

" Your DSL Comments (#) defined in your grammar
syn match larkComment "#.*$"


" --- 5. Highlighting Links ---

let b:current_syntax = "lark"

" Lark Meta Links
hi def link larkStatement   PreProc
hi def link larkRule        Function
hi def link larkToken       Type
hi def link larkOperator    Operator
hi def link larkRegex       Special
hi def link larkString      String
hi def link regex_symbols   SpecialChar

" Custom DSL Links
hi def link larkDSLKeyword  Keyword
hi def link larkDSLType     StorageClass
hi def link larkDSLConst    Constant
hi def link larkDSLNumber   Number

" Comments
hi def link larkComment     Comment
