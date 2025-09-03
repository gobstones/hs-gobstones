Parses simple lambda expressions to combinators

> { 

> module ParserM where
> import Char
> import SourceLang
> }

> %name parse
> %tokentype { Token }
> %monad { P } { thenP } { returnP }
> %lexer { lexer } { TokenEOF }
> %error { errorP }
>
> %token int		{ TokenInt $$ }
>        var		{ TokenVar $$ }
>        str		{ TokenStr $$ }
>        bool		{ TokenBool $$ }
>        color		{ TokenColor $$ }
>        dir		{ TokenDir $$ }
>        "("		{ TokenOB }
>        ")"		{ TokenCB }
>        "{"		{ TokenOCurlyB }
>        "}"		{ TokenCCurlyB }
>        "_"		{ TokenUnderscore }
>	 ";"		{ TokenSemiColon }
>	 ","		{ TokenComma }
>        "+"		{ TokenPlus }
>        "-"		{ TokenMinus }
>        "/"		{ TokenDivide }
>        "*"		{ TokenTimes }
>        "=="		{ TokenEqEq }
>        "/="		{ TokenNEq }
>        ">"		{ TokenGT }
>        "<"		{ TokenLT }
>        ">="		{ TokenGEq }
>        "<="		{ TokenLEq }
>        "||"		{ TokenBopOR }
>        "&&"	 	{ TokenBopAND }
>        ":="		{ TokenAssignment }
>        ".."		{ TokenRange }
>	 "->"		{ TokenArrow }
>	 "^"		{ TokenCap }
>	 "if"		{ TokenIf }
>	 "else"		{ TokenElse }
>	 "not"		{ TokenNot }
>	 "case"		{ TokenCase }
>	 "of"		{ TokenOf }
>	 "repeatWith"	{ TokenRepeatWith }
>	 "in"		{ TokenIn }
>	 "while"	{ TokenWhile }
>	 "Skip"		{ TokenSkip }
>	 "BOOM"		{ TokenBOOM }
>	 "procedure"	{ TokenProcedure }
>	 "function" 	{ TokenFunction }
>	 "return"	{ TokenReturn }
>	 "Main"		{ TokenMain }
>	 "Mover"	{ TokenMover }
>	 "Poner" 	{ TokenPoner }
>	 "Sacar" 	{ TokenSacar }
>	 "IrAlOrigen"   { TokenIrAlOrigen }
>	 "VaciarTablero" { TokenVaciarTablero }
>	 "div" 		{ TokenDiv }
>	 "mod" 		{ TokenMod }
>	 "hayBolitas"   { TokenHayBolitas }
>	 "nroBolitas" 	{ TokenNroBolitas }
>	 "puedeMover"  	{ TokenPuedeMover }
>	 "cantFilas" 	{ TokenCantFilas }
>	 "cantColumnas" { TokenCantColumnas }
>	 "siguiente"  	{ TokenSiguiente }
>	 "previo" 	{ TokenPrevio }
>        "opuesto"      { TokenOpuesto }
>	 "minColor" 	{ TokenMinColor }
>	 "maxColor"  	{ TokenMaxColor }
>	 "minBool" 	{ TokenMinBool }
>	 "maxBool"  	{ TokenMaxBool }
>	 "minDir"  	{ TokenMinDir }
>	 "maxDir"  	{ TokenMaxDir }

> %%


> Gobs :: { Gobstones }
> Gobs : Defs		                     { $1 }
>
> Defs :: { Gobstones }
> Defs : MainDef		             { G [] (fst $1) (snd $1) }
>      | Def Defs                            { consDef $1 $2 }
> 
> Def :: { GMacro }
> Def : "procedure" ProcName Params ProcBody { Proc $2 $3 $4 }
>     | "function" FuncName Params FuncBody  { Func $2 $3 (fst $4) (snd $4) }
>
> MainDef :: { ([GCmd], Maybe [VbleName]) }
> MainDef : "procedure" "Main" "(" ")" MainBody   { $5 }
> 
> Params : VarTuple                               { $1 }
> 
> ProcBody :: { [GCmd] }
> ProcBody : "{" Cmds "}"                         { $2 }
> FuncBody :: { ([GCmd],[GExp]) }
> FuncBody : "{" Cmds "return" GExpTuple ";" "}"  { ($2,$4) }
> FuncBody : "{" Cmds "return" GExpTuple     "}"  { ($2,$4) }
> MainBody :: { ([GCmd],Maybe [VbleName]) }
> MainBody : "{" Cmds "}"                         { ($2,Nothing) }
>          | "{" Cmds "return" VarTuple ";" "}"   { ($2,Just $4) }
>          | "{" Cmds "return" VarTuple     "}"   { ($2,Just $4) }
> 
> 
> BlockCmd :: { [GCmd] }
> BlockCmd : "{" Cmds "}"              { $2 }
>
> Cmds :: { [GCmd] }
> Cmds : Cmd ";" Cmds                  { $1:$3 }
>      | {- empty -}                   { []    }
> 
> Cmd :: { GCmd }
> Cmd : SimpleCmd                      { $1 }
>     | CompCmd                        { $1 }
> 
> SimpleCmd :: { GCmd }
> SimpleCmd : "Skip"                   { Bloque [] }
>           | "BOOM" "("  str  ")"     { SelfDestruct $3 }
> 	    | "Poner" "(" GExp ")"     { Poner $3 }
> 	    | "Sacar" "(" GExp ")"     { Sacar $3 }
> 	    | "Mover" "(" GExp ")"     { Mover $3 }
> 	    | "IrAlOrigen" "("  ")"    { IrAlOrigen }
> 	    | "VaciarTablero" "("  ")" { VaciarTablero }
> 	    | ProcCall                 { Call (fst $1) (snd $1) }
> 	    | VarName ":=" GExp        { Assign [$1] $3 }        
> 	    | VarTuple ":=" FuncCall   { Assign $1 (App (fst $3) (snd $3)) }
>

> ProcCall :: { (ProcName,[GExp]) } 
> ProcCall : ProcName Args             { ($1,$2) }
>
> FuncCall :: { (FuncName,[GExp]) }
> FuncCall : FuncName Args             { ($1,$2) }
>
> Args :: { [GExp] }
> Args : GExpTuple                     { $1 }

Comandos

> CompCmd :: { GCmd }
> CompCmd : "if" "(" GExp ")" BlockCmd "else" BlockCmd { If $3 $5 (Just $7) }
> 	  | "if" "(" GExp ")" BlockCmd                 { If $3 $5 Nothing  } 
> 	  | "case" "(" GExp ")" "of" Branches          { Case $3 (lefts $6) ((head . rights) $6) }
> 	  | "while" "(" GExp ")" BlockCmd              { While $3 $5        }
> 	  | "repeatWith" VarName "in" Range BlockCmd   { Repeat $2 (fst $4) (snd $4) Nothing $5 }
> 	  | BlockCmd                                   { Bloque $1 }
>
> Range :: { (GExp,GExp) } 
> Range : GExp ".." GExp                               { ($1,$3) }
> 
> Branches :: {[Either ([GValue], GBlock) GBlock]}
> Branches : "_" "->" BlockCmd                         { [Right $3] }      
> 	 | Lits "->" BlockCmd  Branches                { (Left ($1,$3)):$4 }
> 	 | Lits "->" BlockCmd  ";" Branches            { (Left ($1,$3)):$5 }
> 
> Lits :: { [GValue] }
> Lits : Literal                                       { [$1] }
>      | Literal "," Lits                              { $1:$3 }

Expresiones

> GExp :: { GExp }
> GExp : BExp                                          { $1 }
>
> BExp :: { GExp } 
> BExp : BTerm                                         { $1 }
>      | BTerm "||" BExp                               { BoolOp Or $1 $3 }
>
> BTerm : BFact                                        { $1 }
>       | BFact "&&" BTerm                             { BoolOp And $1 $3 }
> 
> BFact : "not" BAtom                                  { Not $2 }
>       | BAtom                                        { $1 }
> 
> BAtom : NExp                                         { $1 }
>       | NExp Rop NExp                                { RelOp $2 $1 $3 }
> 
> NExp : NTerm                                         { $1 }
>      | NExp Nop NTerm                                { ArithOp $2 $1 $3 }
> 
> NTerm : NFactH                                       { $1 }
>       | NTerm "*" NFactH                             { ArithOp Mul $1 $3 }
>       | NTerm "/" NFactH                             { ArithOp Div $1 $3 }
> 
> NFactH : NFactL                                      { $1 }
>       | NFactL Mop NFactL                            { ArithOp $2 $1 $3 }
> 
> NFactL : NAtom                                       { $1 }
>        | NFactL "^" NAtom                            { ArithOp Exp $1 $3 }
>

> NAtom : VarName                                { Var $1 }
>       | int                                    { Int $1 }
>       | bool                                   { Bool $1 }
>       | color                                  { Color $1 }
>       | dir                                    { Dir $1 }
>       | "-" NAtom                              { OpuestoSym $2 }
>       | "nroBolitas" "(" GExp ")"              { NroBolitas $3 }
>       | "hayBolitas" "(" GExp ")"              { HayBolitas $3 }
>       | "puedeMover" "(" GExp ")"              { PuedeMover $3 }
>       | "minBool" "(" ")"                      { MinBool }
>       | "maxBool" "(" ")"                      { MaxBool }
>       | "cantFilas" "(" ")"                    { CantFilas }
>       | "cantColumnas" "(" ")"                 { CantColumnas }
>       | "minDir" "(" ")"                       { MinDir }
>       | "maxDir" "(" ")"                       { MaxDir }
>       | "minColor" "(" ")"                     { MinColor }
>       | "maxColor" "(" ")"                     { MaxColor }
>       | "siguiente" "(" GExp ")"               { Siguiente $3 }
>       | "previo" "(" GExp ")"                  { Previo $3 }
>       | "opuesto" "(" GExp ")"                 { Opuesto $3 }
>       | FuncCall                               { App (fst $1) (snd $1) }
>       | "(" GExp ")"                           { $2 }
>

 
> Rop :: { RelOp }
> Rop : "=="				{ Eq }
>     | "/="				{ Neq }
>     | "<"				{ Lt }
>     | "<="				{ Leq }
>     | ">="				{ Geq }
>     | ">"				{ Gt }
> 
> Nop :: { ArithOp }
> Nop : "+"				{ Add }
>     | "-"				{ Sub }
> 
> Mop :: { ArithOp }
> Mop : "div"				{ Div }
>     | "mod"				{ Mod }
> 
>
> Literal :: { GValue } 
> Literal : LiterN			{ $1 }
>         | LiterB			{ $1 }
>  	  | LiterC			{ $1 }
> 	  | LiterD			{ $1 }
> 
> LiterN :: { GValue }
> LiterN : int				{ N $1 }
> 
> LiterB :: { GValue }
> LiterB : bool				{ B $1 }
> 
> LiterC :: { GValue }
> LiterC : color			{ C $1 }
> 
> LiterD :: { GValue }
> LiterD : dir				{ D $1 }
> 
>

Antes era:  VarName : LowerId

> VarName : var				{ $1 }
> 

Antes era: FuncName : LowerId

> FuncName : var			{ $1 }
>

Antes era: ProcName : UpperId

> ProcName : var			{ $1 }
>
> VarTuple :: { [String] }
> VarTuple : "(" ")"			{ [] }
>           | "(" VarNames ")"		{ $2 }
> 
> 
> VarNames : VarName			{ [$1] }
>          | VarName "," VarNames 	{ $1:$3 }
> 
> GExpTuple :: { [GExp] }
> GExpTuple : "(" ")"			{ [] }
>          | "(" GExps ")"      	{ $2 }
>  
> GExps :: { [GExp] }
> GExps : GExp				{ [$1] }
>       | GExp "," GExps         	{ $1:$3 }


******************************************************************

End of grammar

******************************************************************


> {

> type LineNumber = Int
>
> data ParseResult a
>	= ParseOk a
>	| ParseFail String
>
> type P a = String -> LineNumber -> ParseResult a

> thenP :: P a -> (a -> P b) -> P b
> m `thenP` k = \str l -> 
>   	 case m str l of
>		ParseFail s -> ParseFail s
>		ParseOk a -> k a str l
>
> returnP :: a -> P a
> returnP a = \s l -> ParseOk a
>
> errorP :: Token -> P a
> errorP token = failP ("Error at token '"++ show token ++ "'")
>
>
> failP :: String -> P a
> failP err = \s l -> ParseFail (err ++ " in line " ++ show (l::Int) ++ " -- Next 10 symbols to be read by the lexer are: " ++ show (take 10 s) ++ "\n")
>
>
> getLineNo :: P LineNumber
> getLineNo = \s l -> ParseOk l
>
> happyError :: P a
> happyError = failP "Parse error"
>
>
> run :: String -> Gobstones
> run s = case parse s 1 of
>		ParseOk e -> e
>		ParseFail s -> error s
>
******************************************************************

El lenguaje Gobstones

******************************************************************

Definido en el module SourceLang

******************************************************************

Auxiliares para construir valores de tipo Gobstones

******************************************************************

> consDef macro (G ms blk vars) = G (macro:ms) blk vars
>
> lefts   :: [Either a b] -> [a]
> lefts x = [a | Left a <- x]
>
> rights   :: [Either a b] -> [b]
> rights x = [a | Right a <- x]
>

The datastructure for tokens and the lexer 

> data Token = 
>          TokenEOF 
>        | TokenInt Integer
> 	 | TokenVar String
> 	 | TokenStr String
> 	 | TokenBool Bool
> 	 | TokenColor Color
> 	 | TokenDir Dir
>	 | TokenPlus
>	 | TokenMinus
>	 | TokenTimes
>	 | TokenDivide
>	 | TokenOB
>	 | TokenCB
>	 | TokenEqEq
>	 | TokenNEq
>	 | TokenLEq
>	 | TokenGEq
>	 | TokenBopOR
>	 | TokenBopAND
>	 | TokenAssignment
>	 | TokenRange
>	 | TokenArrow
>	 | TokenCap
>	 | TokenGT
>	 | TokenLT
>	 | TokenSemiColon
>	 | TokenComma
>	 | TokenUnderscore
>	 | TokenOCurlyB
>	 | TokenCCurlyB
>	 | TokenIf
>	 | TokenElse
>	 | TokenNot
>	 | TokenTrue
>	 | TokenFalse
>	 | TokenCase
>	 | TokenOf
>	 | TokenRepeatWith
>	 | TokenIn
>	 | TokenWhile
>	 | TokenSkip
>	 | TokenBOOM
>	 | TokenProcedure
>	 | TokenFunction
>	 | TokenReturn
>	 | TokenMain
>	 | TokenMover
>	 | TokenPoner
>	 | TokenSacar
>	 | TokenIrAlOrigen
>	 | TokenVaciarTablero
>	 | TokenDiv
>	 | TokenMod
>	 | TokenHayBolitas
>	 | TokenNroBolitas
>	 | TokenPuedeMover
>	 | TokenCantFilas
>	 | TokenCantColumnas
>	 | TokenSiguiente
>	 | TokenPrevio
>	 | TokenOpuesto
>	 | TokenMinColor
>	 | TokenMaxColor
>	 | TokenMinDir
>	 | TokenMaxDir
>	 | TokenMinBool
>	 | TokenMaxBool
>   deriving Eq
>
> instance Show (Token) where
>  show (TokenInt i)   = show i
>  show (TokenVar s)   = show s
>  show (TokenStr s)   = show s
>  show (TokenBool b)  = show b
>  show (TokenColor c) = show c
>  show (TokenDir d)   = show d
>  show (TokenPlus)    = "+"
>  show (TokenMinus)   = "-"
>  show (TokenDivide)  = "/"
>  show (TokenTimes)   = "*"
>  show (TokenOB)      = "("
>  show (TokenCB)      = ")"
>  show (TokenEqEq)    = "=="
>  show (TokenNEq) = "/="
>  show (TokenLEq) = "<="
>  show (TokenGEq) = ">="
>  show (TokenBopOR) = "||"
>  show (TokenBopAND) = "&&"
>  show (TokenAssignment) = ":="
>  show (TokenRange) = ".."
>  show (TokenArrow) = "->"
>  show (TokenCap) = "^"
>  show (TokenGT) = ">"
>  show (TokenLT) = "<"
>  show (TokenSemiColon) = ";"
>  show (TokenComma) = ","
>  show (TokenUnderscore) = "_"
>  show (TokenOCurlyB) = "{"
>  show (TokenCCurlyB) = "}"
>  show (TokenIf) = "if"
>  show (TokenElse) = "else"
>  show (TokenNot) = "not"
>  show (TokenTrue) = "True"
>  show (TokenFalse) = "False"
>  show (TokenCase) = "case"
>  show (TokenOf) = "of"
>  show (TokenRepeatWith) = "repeatWith"
>  show (TokenIn) = "in"
>  show (TokenWhile) = "while"
>  show (TokenSkip) = "Skip"
>  show (TokenBOOM) = "BOOM"
>  show (TokenProcedure) = "procedure"
>  show (TokenFunction) = "function"
>  show (TokenReturn) = "return"
>  show (TokenMain) = "Main"
>  show (TokenMover) = "Mover"
>  show (TokenPoner) = "Poner"
>  show (TokenSacar) = "Sacar"
>  show (TokenIrAlOrigen) = "IrAlOrigen"
>  show (TokenVaciarTablero) = "VaciarTablero"
>  show (TokenDiv) = "div"
>  show (TokenMod) = "mod"
>  show (TokenHayBolitas) = "hayBolitas"
>  show (TokenNroBolitas) = "nroBolitas"
>  show (TokenPuedeMover) = "puedeMover"
>  show (TokenCantFilas) = "cantFilas"
>  show (TokenCantColumnas) = "cantColumnas"
>  show (TokenSiguiente) = "siguiente"
>  show (TokenPrevio) = "previo"
>  show (TokenOpuesto) = "opuesto"
>  show (TokenMinColor) = "minColor"
>  show (TokenMaxColor) = "maxColor"
>  show (TokenMinDir) = "minDir"
>  show (TokenMaxDir) = "maxDir"
>  show (TokenMinBool) = "minBool"
>  show (TokenMaxBool) = "maxBool"
>  show (TokenEOF) = "EOF"
>
>

> lexer :: (Token -> P a) -> P a
> lexer k []        = k TokenEOF []
> lexer k ('\n':cs) = \line -> lexer k cs (line+1)
> lexer k (c:cs) 
>	| isSpace c = lexer k cs
> 	| isAlpha c = lexVar k (c:cs)
>	| isDigit c = lexNum k (c:cs)
>       | (c=='\"') = lexStr k cs
> lexer k ('=':'=':cs) = k TokenEqEq cs
> lexer k ('/':'=':cs) = k TokenNEq cs
> lexer k ('<':'=':cs) = k TokenLEq cs
> lexer k ('>':'=':cs) = k TokenGEq cs
> lexer k ('|':'|':cs) = k TokenBopOR cs
> lexer k ('&':'&':cs) = k TokenBopAND  cs
> lexer k (':':'=':cs) = k TokenAssignment cs
> lexer k ('.':'.':cs) = k TokenRange cs
> lexer k ('-':'>':cs) = k TokenArrow cs
> lexer k ('/':'/':cs) = case (span (/='\n') cs) of
>		         (comment,rest) -> lexer k rest
> lexer k ('-':'-':cs) = case (span (/='\n') cs) of
>		         (comment,rest) -> lexer k rest
> lexer k ('{':'-':cs) = lexerMultiLineComment1 k cs
> lexer k ('/':'*':cs) = lexerMultiLineComment2 k cs
> lexer k ('+':cs) = k TokenPlus cs
> lexer k ('-':cs) = k TokenMinus cs
> lexer k ('*':cs) = k TokenTimes cs
> lexer k ('/':cs) = k TokenDivide cs
> lexer k ('(':cs) = k TokenOB cs
> lexer k (')':cs) = k TokenCB cs
> lexer k ('^':cs) = k TokenCap cs
> lexer k ('>':cs) = k TokenGT cs
> lexer k ('<':cs) = k TokenLT cs
> lexer k (';':cs) = k TokenSemiColon cs
> lexer k (',':cs) = k TokenComma cs
> lexer k ('_':cs) = k TokenUnderscore cs
> lexer k ('{':cs) = k TokenOCurlyB cs
> lexer k ('}':cs) = k TokenCCurlyB cs

> lexNum k cs = k (TokenInt (read num))  rest
>	where (num,rest) = span isDigit cs
>

> lexVar k cs =
>    case span isAlpha cs of
>	("if",rest)  -> k TokenIf rest
>	("else",rest) -> k TokenElse rest
> 	("not",rest)  -> k TokenNot rest
>	("True",rest)  -> k (TokenBool True) rest
>	("False",rest)  -> k (TokenBool False) rest
>	("case",rest) -> k TokenCase rest
>	("of",rest)  -> k TokenOf rest
>	("repeatWith",rest) -> k TokenRepeatWith rest
>	("in",rest)  -> k TokenIn rest
>	("while",rest)  -> k TokenWhile rest
>	("Skip",rest)  -> k TokenSkip rest
>	("BOOM",rest) -> k TokenBOOM rest
>	("procedure",rest)  -> k TokenProcedure rest
>	("function",rest)  -> k TokenFunction rest
>	("return",rest)  -> k TokenReturn rest
>	("Main",rest)  -> k TokenMain rest
>	("Mover",rest) -> k TokenMover rest
>	("Poner",rest)  -> k TokenPoner rest
>	("Sacar",rest)  -> k TokenSacar rest
>	("IrAlOrigen",rest)  -> k TokenIrAlOrigen rest
>	("VaciarTablero",rest) -> k TokenVaciarTablero rest
>	("div",rest)  -> k TokenDiv rest
>	("mod",rest)  -> k TokenMod rest
>	("hayBolitas",rest)  -> k TokenHayBolitas rest
> 	("nroBolitas",rest)  -> k TokenNroBolitas rest
> 	("puedeMover",rest)  -> k TokenPuedeMover rest
>	("cantFilas",rest)  -> k TokenCantFilas rest
> 	("cantColumnas",rest)  -> k TokenCantColumnas rest
> 	("Norte",rest)  -> k (TokenDir Norte) rest
> 	("Sur",rest)  -> k (TokenDir Sur) rest
> 	("Este",rest)  -> k (TokenDir Este) rest
> 	("Oeste",rest)  -> k (TokenDir Oeste) rest
> 	("siguiente",rest)  -> k TokenSiguiente rest
> 	("previo",rest)  -> k TokenPrevio rest
>	("opuesto",rest)  -> k TokenOpuesto rest
> 	("minColor",rest)  -> k TokenMinColor rest
> 	("maxColor",rest)  -> k TokenMaxColor rest
> 	("minDir",rest)  -> k TokenMinDir rest
> 	("maxDir",rest)  -> k TokenMaxDir rest
> 	("minBool",rest)  -> k TokenMinBool rest
> 	("maxBool",rest)  -> k TokenMaxBool rest
> 	("Azul",rest)  -> k (TokenColor Azul) rest
> 	("Rojo",rest)  -> k (TokenColor Rojo) rest
> 	("Verde",rest)  -> k (TokenColor Verde) rest
> 	("Negro",rest)  -> k (TokenColor Negro) rest
>	(var,rest)   -> case (span (\c -> isAlphaNum c || c `elem` "_'") rest) of
>		             (restOfVar,rest) -> k (TokenVar (var++restOfVar)) rest
>
> lexStr k cs =
>    case span (not . (=='\"')) cs of
>       (str,'\"':rest) -> k (TokenStr str) rest

> lexerMultiLineComment1 :: (Token -> P a) -> P a
> lexerMultiLineComment1 k [] = k TokenEOF []
> lexerMultiLineComment1 k ('-':'}':cs) = lexer k cs
> lexerMultiLineComment1 k ('\n':cs) = \line -> lexerMultiLineComment1 k cs (line+1)
> lexerMultiLineComment1 k (c:cs) = lexerMultiLineComment1 k cs
>

> lexerMultiLineComment2 :: (Token -> P a) -> P a
> lexerMultiLineComment2 k [] = k TokenEOF []
> lexerMultiLineComment2 k ('*':'/':cs) = lexer k cs
> lexerMultiLineComment2 k ('\n':cs) = \line -> lexerMultiLineComment2 k cs (line+1)
> lexerMultiLineComment2 k (c:cs) = lexerMultiLineComment2 k cs
>
> }

