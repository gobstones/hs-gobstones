-- SourceLang.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: SourceLang.hs v2.12 08/08/2011 by Fidel and Eduardo 
-- ----------------------------------------------------------------------------------------------------------//
--
--                                                  Gobstones v2.12
--
-- Gobstones Official Site: http://proyectoslibres.unq.edu.ar/gobstones
-- Gobstones Project Site: https://sourceforge.net/projects/gobstones
-- ----------------------------------------------------------------------------------------------------------//
--
-- Project Name: Gobstones
-- Version: 2.12
-- Project Lider : Fidel <fidel@unq.edu.ar >
-- Developer: Fidel <fidel@unq.edu.ar >
-- License: GNU General Public License, v2
-- License Official Site: http://www.gnu.org/licenses/old-licenses/gpl-2.0.html
-- ---------------------------------------------------------------------------------------------------------- //
--
-- This program is free software; you can redistribute it and/or modify
-- it under the terms of the GNU General Public License as published by
-- the Free Software Foundation; either version 2 of the License, or
-- (at your option) any later version.
--
-- You may not change or alter any portion of this comment or credits
-- of supporting developers from this source code or any supporting
-- source code which is considered copyrighted (c) material of the
-- original comment or credit authors.
--
-- This program is distributed in the hope that it will be useful,
-- but WITHOUT ANY WARRANTY; without even the implied warranty of
-- MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
-- GNU General Public License for more details.
--
-- You should have received a copy of the GNU General Public License
-- along with this program; if not, write to the Free Software
-- Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA
--
-- -----------------------------------------------------------------------------------------------------------//
module SourceLang where

import Babel

-- ------------------------------------
-- Gobstones language
-- ------------------------------------
type VbleName = String
type ProcName = String
type FuncName = String

data Gobstones = G [GMacro]    -- Definitions
                   GBlock      -- Main
                   [VbleName]  -- Return variables
  deriving (Eq, Show)

-- ------------------------------------
-- Directions
data Dir   = Norte | Este | Sur | Oeste
  deriving (Eq, Show, Ord, Enum, Bounded)

showDir Norte = nameNorte
showDir Sur   = nameSur
showDir Este  = nameEste
showDir Oeste = nameOeste
showDir dir   = syserror (msgUnknownDir dir)

opu :: Dir -> Dir
opu Norte = Sur
opu Sur   = Norte
opu Este  = Oeste
opu Oeste = Este
opu dir   = syserror (msgUnknownDir dir)

msgUnknownDir dir = babel "Direccion desconocida: " 
                          "Unknown direction: "    ++ show dir

-- ------------------------------------
-- Colors
data Color = Azul | Negro | Rojo | Verde 
  deriving (Eq, Show, Enum, Ord, Bounded)

showColorLetter :: Color -> String
-- POSTCONDITIONS:
--   * the string must have lenght == 1
--   * the letter must be unique for every color
showColorLetter Azul  = nameLetterAzul
showColorLetter Negro = nameLetterNegro
showColorLetter Rojo  = nameLetterRojo
showColorLetter Verde = nameLetterVerde
showColorLetter color = syserror (msgUnknownColor color)

showColor Rojo  = nameRojo
showColor Verde = nameVerde
showColor Azul  = nameAzul
showColor Negro = nameNegro
showColor color = syserror (msgUnknownColor color)

msgUnknownColor c = babel "Color desconocido: " 
                          "Unknown color: "    ++ show c

-- ------------------------------------
-- Definitions
data GMacro = Proc ProcName [VbleName] GBlock
            | Func FuncName [VbleName] GBlock [GExp]
     deriving (Eq, Show)
type GBlock = [GCmd]

-- ------------------------------------
-- Commands
data GCmd = 
    IrAlOrigen
  | VaciarTablero
  | Mover   GExp 
  | Poner   GExp 
  | Sacar   GExp 
  | Bloque  GBlock
  | SelfDestruct    String
  | Call    ProcName [GExp]
  | Assign  [VbleName] GExp 
  | If      GExp GBlock (Maybe GBlock)
                      -- Else is optional
  | Case    GExp GBranches GBlock
                        -- Otherwise block
  | While   GExp GBlock 
  | Repeat  VbleName GExp GExp (Maybe GExp) GBlock
                  -- Low  High  Optional step
  deriving (Eq, Show)

type GBranches = [ ([GValue], GBlock) ]
                 -- Non-empty list

msgMissingCommandIn ctxt = babel "Falta implementar un comando en "
                                 "Missing command implementation en "
                           ++ ctxt

-- ------------------------------------
-- Expressions
data GValue = N Integer | B Bool | C Color | D Dir | T [ GValue ]
  deriving (Eq, Show)

isTuple (T _) = True
isTuple _     = False

showValue :: GValue -> String
showValue (N n) = show n
showValue (B b) = show b
showValue (D d) = show d
showValue (C c) = show c
showValue v     = syserror (msgUnknownValue v)

value2exp :: GValue -> GExp
value2exp (N n) = Int n
value2exp (D d) = Dir d
value2exp (C c) = Color c
value2exp (B b) = Bool b
value2exp v     = syserror (msgUnknownValue v)

msgUnknownValue v = babel "Valor desconocido: " 
                          "Unknown value: "     ++ show v

exp2value :: GExp -> GValue
exp2value (Int n)   = N n
exp2value (Dir d)   = D d
exp2value (Color c) = C c
exp2value (Bool b)  = B b
exp2value _         = syserror (babel "La expresion no es un valor!" 
                                      "The expression is not a value!")

enumValues :: GValue -> GValue -> [GValue]
enumValues (N x1) (N x2) = map N [x1..x2]
enumValues (B x1) (B x2) = map B [x1..x2]
enumValues (C x1) (C x2) = map C [x1..x2]
enumValues (D x1) (D x2) = map D [x1..x2]
enumValues _      _      = 
   syserror (babel "Valores no enumerables o de distinto tipo!"
                   "Non-enumerable values, or values of different types!")

data GExp =
    Var VbleName
  | Siguiente GExp 
  | Previo GExp 
-- Basic types: Int
  | Int Integer
  | ArithOp ArithOp GExp GExp
  | NroBolitas GExp
  | CantFilas     -- Not accesible from language!
  | CantColumnas  -- Not accesible from language!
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

msgMissingExpressionIn ctxt = babel "Falta implementar una expresion en "
                                    "Missing expression implementation en "
                              ++ ctxt

-- Operators
data ArithOp = Add | Sub | Mul | Exp | Div | Mod
  deriving (Eq, Show)
data BoolOp = Or | And 
  deriving (Eq, Show)
data RelOp = Eq | Neq | Gt | Geq | Lt | Leq
  deriving (Eq, Show)

shownop :: ArithOp -> String
shownop Add = "+"
shownop Sub = "-"
shownop Mul = "*"
shownop Exp = "^"
shownop Div = nameDiv
shownop Mod = nameMod
shownop op  = syserror (msgUnknownNumOp ++ show op)

showbop :: BoolOp -> String
showbop Or  = nameOr
showbop And = nameAnd
showbop op  = syserror (msgUnknownBoolOp ++ show op)

showrop :: RelOp -> String
showrop Eq  = nameEq
showrop Neq = nameNeq
showrop Gt  = ">"
showrop Geq = nameGeq
showrop Lt  = "<"
showrop Leq = nameLeq
showrop op  = syserror (msgUnknownRelOp ++ show op)

arithop :: Integral a => ArithOp -> (a -> a -> a)
arithop Add = (+)
arithop Sub = (-)
arithop Mul = (*)
arithop Exp = (^)
arithop Div = div
arithop Mod = mod
arithop op  = syserror (msgUnknownNumOp ++ show op)

boolop :: BoolOp -> (Bool -> Bool -> Bool)
boolop  Or  = (||)
boolop  And = (&&)
boolop  op  = syserror (msgUnknownBoolOp ++ show op)

relop :: Ord a => RelOp -> (a -> a -> Bool)
relop   Eq  = (==)
relop   Neq = (/=)
relop   Gt  = (>)
relop   Geq = (>=)
relop   Lt  = (<)
relop   Leq = (<=)
relop   op  = syserror (msgUnknownRelOp ++ show op)

msgUnknownNumOp  = babel "Operador numerico desconocido: "
                         "Unknown numeric operator: "
msgUnknownBoolOp = babel "Operador booleano desconocido: "
                         "Unknown boolean operator: "
msgUnknownRelOp  = babel "Operador relacional desconocido: "
                         "Unknown relational operator: "
-- ------------------------------------
-- Language keywords
babelLang = const

nameSkip          = "Skip"
nameBOOM          = "BOOM"

namePoner         = babelLang "Poner"         "PutStone"
nameSacar         = babelLang "Sacar"         "TakeStone"
nameMover         = babelLang "Mover"         "Move"
nameIrAlOrigen    = babelLang "IrAlOrigen"    "GoToOrigin"
nameVaciarTablero = babelLang "VaciarTablero" "ClearBoard"

nameNorte = babelLang "Norte" "North"
nameEste  = babelLang "Este"  "East"
nameSur   = babelLang "Sur"   "South"
nameOeste = babelLang "Oeste" "West"

nameAzul  = babelLang "Azul"  "Cyan"
nameNegro = babelLang "Negro" "Black"
nameRojo  = babelLang "Rojo"  "Red"
nameVerde = babelLang "Verde" "Violet"

nameLetterAzul  = babelLang "A" "C"
nameLetterNegro = babelLang "N" "B"
nameLetterRojo  = babelLang "R" "R"
nameLetterVerde = babelLang "V" "V"

nameNroBolitas = babelLang "nroBolitas" "numStones"
nameHayBolitas = babelLang "hayBolitas" "existStones"
namePuedeMover = babelLang "puedeMover" "canMove"
nameSiguiente  = babelLang "siguiente"  "next"
namePrevio     = babelLang "previo"     "prev"
nameOpuesto    = babelLang "opuesto"    "oposite"

nameAssign = ":=" 
nameChoose = "->"
nameDotDot = ".."

nameDiv = "div"
nameMod = "mod"
nameAnd = "&&"
nameOr  = "||"
nameEq  = "=="
nameNeq = "/="
nameLeq = "<="
nameGeq = ">="

nameMinBool        = "minBool"
nameMaxBool        = "maxBool"
nameMinDir         = "minDir"
nameMaxDir         = "maxDir"
nameMinColor       = "minColor"
nameMaxColor       = "maxColor"
nameCantFilas      = "numRows"
nameCantColumnas   = "numCols"

nameIf         = "if"
nameElse       = "else" 
nameNot        = "not"
nameTrue       = "True"
nameFalse      = "False"
nameCase       = "case"
nameOf         = "of"
nameRepeatWith = "repeatWith"
nameIn         = "in"
nameWhile      = "while"
nameProcedure  = "procedure"
nameFunction   = "function"
nameReturn     = "return"
nameMain       = "Main"

-- ------------------------------------
-- Basic errors, related to syntax
syserror  msg = error (babel "\nIMPOSIBLE! Reporte este error: " 
                             "\nCANNOT HAPPEN! Report this error: " ++ msg)
showerror msg = error (babel "\nERROR AL MOSTRAR: " 
                             "\nSHOW ERROR: "       ++ msg)
readerror msg = error (babel "\nERROR AL LEER: " 
                             "\nREAD ERROR: "       ++ msg)

