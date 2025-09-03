-- SourceLangParse.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: SourceLangParse.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
module SourceLangParse(parseGobstones) where

import Char(isUpper)
import Maybe(fromMaybe)
import Parser
import SourceLang

{- Grammar parsed: see grammar.txt -}

-- Parser
parseGobstones :: String -> Error Gobstones
parseGobstones str = do lt <- funlexer str
                        parse (do prog <- gobstones; eof; return prog) lt

--------------------
-- Gobstones
--------------------
gobstones :: Parser (Tokenized String) Gobstones
gobstones = do ms     <- macros
               (m,rs) <- maindef
               return (G ms m rs)

--------------------
-- Definiciones
--------------------
macros = many defcmd
defcmd = procdef `orelse` funcdef

maindef = 
    do key nameProcedure; key nameMain; void
       mainBody

procdef = 
    do key nameProcedure; bn <- kind (Other "BlockName"); as <- parenlist variable
       c <- procBody
       return (Proc bn as c)

funcdef = 
    do key nameFunction; bn <- variable; as <- parenlist variable
       (c,rvs) <- funcBody
       return (Func bn as c rvs)

procBody = do key "{"; cs <- cmds; key "}"
              return cs

funcBody = do key "{";
              cs <- cmds
              ges <- returnCmd gexp
              key "}"
              return (cs, ges)

mainBody = do key "{"
              cs <- cmds
              mvs <- optional (returnCmd variable)
              key "}"
              return (cs, fromMaybe [] mvs)

returnCmd args = 
           do key nameReturn; as <- parenlist1 args; optional (key ";")
              return as

blockcmd = do key "{"; cs <- cmds; key "}"
              return cs

cmds   = many cmd
necmds = cmd <:> many cmd
cmd    = do c <- (compcmd `orelse` simplecmd)
            optional (key ";")
            return c

compcmd = ifcmd `orelse` casecmd
                `orelse` repeatcmd
                `orelse` whilecmd
                `orelse` return Bloque $> blockcmd

simplecmd = 
   skip `orelse` movercmd
        `orelse` depositarcmd
        `orelse` sacarcmd
        `orelse` callcmd
        `orelse` assign
        `orelse` selfDestruct
        `orelse` iralorigencmd
        `orelse` vaciartablerocmd
        
skip         = do key nameSkip; return (Bloque [])
selfDestruct = do key nameBOOM; key "("; msg <- kind StrConst; key ")"
                  return (SelfDestruct msg)
iralorigencmd = do key nameIrAlOrigen; key "("; key ")"
                   return IrAlOrigen
vaciartablerocmd = do key nameVaciarTablero; key "("; key ")"
                      return VaciarTablero
assign       = (do vs <- parenlist1 variable; key nameAssign; e <- gexp
                   return (Assign vs e)
               )
               `orelse`
               (do v <- variable; key nameAssign; e <- gexp
                   return (Assign [v] e)
               )
movercmd     = do key nameMover; key "("; d <- gexp; key ")"
                  return (Mover d)
depositarcmd = do key namePoner;  key "("; c <- gexp; key ")"
                  return (Poner c)
sacarcmd     = do key nameSacar;  key "("; c <- gexp; key ")"
                  return (Sacar c)

ifcmd = 
   do key nameIf;   be <- paren gexp
      c1  <- blockcmd
      mc2 <- optional (do key nameElse; blockcmd)
      return (If be c1 mc2)

casecmd = 
   do key nameCase; e <- paren gexp
      key nameOf; ncs <- caseBranches
      key "_"; key nameChoose; ow <- blockcmd
      return (Case e ncs ow)

caseBranches = many caseBranch
caseBranch = do ks <- rango; key nameChoose; c <- blockcmd; optional (key ";")
                return (ks,c)
rango = rassoc (do key ","; return (++)) literValue
        -- Returns a non-empty list

whilecmd = 
   do key nameWhile; be <- paren gexp
      c <- blockcmd
      return (While be c)

repeatcmd = 
   do key nameRepeatWith; i <- variable
      key nameIn; e1 <- gexp
      key nameDotDot; e2 <- gexp
      c  <- blockcmd
      return (Repeat i e1 e2 Nothing c)

callcmd = 
    do bn <- kind (Other "BlockName"); ps <- parenlist gexp
       return (Call bn ps)

--------------------
-- Constants
--------------------
color = rojo `orelse` verde `orelse` azul `orelse` negro
rojo     = do key nameRojo;     return Rojo
azul     = do key nameAzul;     return Azul
verde    = do key nameVerde;    return Verde
negro    = do key nameNegro;    return Negro

dir = norte `orelse` sur `orelse` este `orelse` oeste
norte = do key nameNorte; return Norte
sur   = do key nameSur;   return Sur
este  = do key nameEste;  return Este
oeste = do key nameOeste; return Oeste

--------------------
--  Boolean expressions
--------------------
gexp  = bexp
bexp  = rassoc (do key nameOr; return (BoolOp Or)) bterm
bterm = rassoc (do key nameAnd; return (BoolOp And)) bfact
bfact = (do key nameNot; return Not) $> batom
        `orelse` 
        batom
batom = (do e1 <- nexp; op <- rop; e2 <- nexp; return (op e1 e2))
        `orelse` 
        nexp

--------------------
-- Integer expressions
--------------------
nexp  = lassoc nop nterm
nterm = lassoc (do key "*"; return (ArithOp Mul)) nfactH
nfactH = (do n1 <- nfactL; op <- mop; n2 <- nfactL; return (op n1 n2))
         `orelse`
         nfactL
nfactL = lassoc (do key "^"; return (ArithOp Exp)) natom
natom = liter
        `orelse`
        (do key "-"; return OpuestoSym) $> natom
        `orelse`
        primexp nameNroBolitas NroBolitas
        `orelse`
        primexp nameHayBolitas HayBolitas
        `orelse`
        primexp namePuedeMover PuedeMover
        `orelse`
        primexp nameSiguiente Siguiente
        `orelse`
        primexp namePrevio Previo
        `orelse`
        primexp nameOpuesto Opuesto
        `orelse`
        primconst nameMinBool MinBool
        `orelse`
        primconst nameMaxBool MaxBool
        `orelse`
        primconst nameMinDir MinDir
        `orelse`
        primconst nameMaxDir MaxDir
        `orelse`
        primconst nameMinColor MinColor
        `orelse`
        primconst nameMaxColor MaxColor
        `orelse`
        --primconst nameCantFilas CantFilas
        --`orelse`
        --primconst nameCantColumnas CantColumnas
        --`orelse`
        paren gexp
        `orelse`
        applyexp
        `orelse`
        (return Var $> variable)

primexp pname pconstr = 
   do key pname; key "("; c <- gexp; key ")"
      return (pconstr c)

primconst pname pconstr = 
   do key pname; key "("; key ")"
      return pconstr

applyexp = 
    do bn <- variable; ps <- parenlist gexp
       return (App bn ps)

--------------------
-- Auxiliaries
--------------------
void = do key "("; key ")"; return []

parenlist1 parser = 
    do key "("
       parenlist1cont parser

parenlist parser = do key "("
                      parenlistcont parser

parenlist1cont parser =
   do es <- (parser <:> many (do key ","; parser)); key ")"; return es

parenlistcont parser =
   (do key ")"; return [])
   `orelse`
   parenlist1cont parser

rop = anyOf (\(sop,r) -> (do key sop
                             return (RelOp r)
            ))
            [ (nameEq, Eq), (nameNeq, Neq)
            , ("<",    Lt), (nameLeq, Leq)
            , (">",    Gt), (nameGeq, Geq)
            ]

nop = anyOf (\(sop,n) -> (do key sop; return (ArithOp n)))
            [ ("+", Add), ("-",Sub)
            ]

mop = anyOf (\(sop,m) -> (do key sop; return (ArithOp m)))
            [ (nameDiv, Div), (nameMod,Mod)
            ]

literValue = do v <- liter; return [exp2value v]

liter = literN `orelse` literB `orelse` literC `orelse` literD
literN = do n <- num; return (Int n)
literB = do b <- bool; return (Bool b)
literC = do c <- color; return (Color c)
literD = do d <- dir; return (Dir d)
                                                      
num :: Parser (Tokenized String) Integer
num = digits `orelse` (do key "-"; d <- num; return (-d))

digits :: Parser (Tokenized String) Integer
digits = return read $> kind Numeral

bool :: Parser (Tokenized String) Bool
bool = (do key nameTrue; return True)
       `orelse`
       (do key nameFalse; return False)

variable = kind Ident

paren p = do key "("; v <- p; key ")"; return v

--------------------
-- Lexical analyizer
--------------------
funlexer :: String -> Error (TokenList String)
funlexer = lexer symbols keywords comment procIdents

symbols :: [String]
symbols = [ nameEq, nameNeq, nameLeq, nameGeq, nameAnd, nameOr
          , nameAssign, nameDotDot, nameChoose ]
          ++ map (:[]) "()^><+-*;,_{}"

keywords :: [String]
keywords = [ nameIf, nameElse, nameNot, nameTrue, nameFalse
           , nameCase, nameOf
           , nameRepeatWith, nameIn
           , nameWhile
           , nameProcedure, nameFunction, nameReturn, nameMain
           , namePoner, nameSacar, nameMover
           , nameIrAlOrigen, nameVaciarTablero
           , nameBOOM, nameSkip
           , nameNorte, nameSur, nameEste, nameOeste
           , nameAzul, nameRojo, nameVerde, nameNegro
           , nameHayBolitas, nameNroBolitas, namePuedeMover
           , nameSiguiente, namePrevio, nameOpuesto
           , nameMinColor, nameMaxColor
           , nameMinDir, nameMaxDir
           , nameMinBool, nameMaxBool
           , nameCantFilas, nameCantColumnas
           , nameDiv, nameMod
           ]

comment :: Parser Char String
comment = (string "--" <* skipto (literal '\n'))
           `orelse`
          (string "{-" <* skipto (string "-}"))
           `orelse`
          (string "//" <* skipto (literal '\n'))
           `orelse`
          (string "/*" <* skipto (string "*/"))
           `orelse`
          (string "#include " <* skipto (string "\n"))
          
procIdents :: String -> Maybe String
procIdents "" = Nothing
procIdents w = if isUpper (head w) then Just "BlockName" else Nothing

optional p = (return Just $> p) `opt` Nothing

