module SourceLang where

syserror  msg = error ("CANNOT HAPPEN! Reporte este error: " ++ msg)
showerror msg = error ("SHOW ERROR: " ++ msg)
readerror msg = error ("READ ERROR: " ++ msg)

-- ------------------------------------
-- El lenguaje Gobstones
-- ------------------------------------
type VbleName = String
type ProcName = String
type FuncName = String

data Gobstones = G [GMacro] GBlock (Maybe [VbleName])
  deriving (Eq, Show)

-- Direcciones
data Dir   = Norte | Este | Sur | Oeste
  deriving (Eq, Show, Ord, Enum, Bounded)

opu Norte = Sur
opu Sur   = Norte
opu Este  = Oeste
opu Oeste = Este

-- Colores
data Color = Azul | Negro | Rojo | Verde 
  deriving (Eq, Show, Enum, Ord, Bounded)

-- Definiciones
data GMacro = Proc ProcName [VbleName] GBlock
            | Func FuncName [VbleName] GBlock [GExp]
     deriving (Eq, Show)
type GBlock = [GCmd]

-- Comandos
data GCmd = 
    Bloque  GBlock
  | Mover   GExp 
  | Poner   GExp 
  | Sacar   GExp 
  | SelfDestruct    String
  | Call    ProcName [GExp]
  | Assign  [VbleName] GExp 
  | If      GExp GBlock (Maybe GBlock)
  | Case    GExp [ ([GValue], GBlock) ] GBlock
  | While   GExp GBlock 
  | Repeat  VbleName GExp GExp (Maybe GExp) GBlock
  | IrAlOrigen
  | VaciarTablero
  deriving (Eq, Show)

-- Expresiones
data GValue = N Integer | B Bool | C Color | D Dir | T [ GValue ]
  deriving (Eq, Show)

enumValues (N x1) (N x2) = map N [x1..x2]
enumValues (B x1) (B x2) = map B [x1..x2]
enumValues (C x1) (C x2) = map C [x1..x2]
enumValues (D x1) (D x2) = map D [x1..x2]
enumValues _      _      = error "Valores no enumerables"

data GExp =
    Var VbleName
  | Siguiente GExp 
  | Previo GExp 
-- Basic types: Int
  | Int Integer
  | ArithOp ArithOp GExp GExp
  | NroBolitas GExp
  | CantFilas
  | CantColumnas
-- Basic types: Bool
  | Bool Bool                   
  | Not GExp
  | BoolOp BoolOp GExp GExp
  | RelOp RelOp GExp GExp   
  | HayBolitas GExp
  | PuedeMover GExp
  | MinBool | MaxBool
-- Basic types: Dir
  | Dir Dir
  | Opuesto GExp
  | OpuestoSym GExp
  | MinDir | MaxDir
-- Basic types: Color
  | Color Color
  | MinColor | MaxColor
-- Function calls
  | App FuncName [GExp]
  deriving (Eq,Show)

-- Operadores
data ArithOp = Add | Sub | Mul | Exp | Div | Mod
  deriving (Eq, Show)
data BoolOp = Or | And 
  deriving (Eq, Show)
data RelOp = Eq | Neq | Gt | Geq | Lt | Leq
  deriving (Eq, Show)

shownop Add = "+"
shownop Sub = "-"
shownop Mul = "*"
shownop Exp = "^"
shownop Div = "div"
shownop Mod = "mod"

showbop Or  = "||"
showbop And = "&&"

showrop Eq  = "=="
showrop Neq = "/="
showrop Gt  = ">"
showrop Geq = ">="
showrop Lt  = "<"
showrop Leq = "<="

arithop Add = (+)
arithop Sub = (-)
arithop Mul = (*)
arithop Exp = (^)
arithop Div = div
arithop Mod = mod

boolop  Or  = (||)
boolop  And = (&&)

relop   Eq  = (==)
relop   Neq = (/=)
relop   Gt  = (>)
relop   Geq = (>=)
relop   Lt  = (<)
relop   Leq = (<=)

value2exp (N n) = Int n
value2exp (D d) = Dir d
value2exp (C c) = Color c
value2exp (B b) = Bool b

exp2value (Int n)   = N n
exp2value (Dir d)   = D d
exp2value (Color c) = C c
exp2value (Bool b)  = B b
exp2value _         = syserror "La expresion no es un valor!"
