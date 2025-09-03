-- SourceLangPrint.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: SourceLangPrint.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
module SourceLangPrint( ppGobstones ) where

import Text.PrettyPrint
import Babel(babel)
import SourceLang

----------------------------
-- Printing expressions
----------------------------
ppGobstones :: Gobstones -> String
ppGobstones e = renderStyle gbsStyle (ppgobstones e) 

gbsStyle = Style PageMode 80 1.3333

----------------------------
-- Pretty printing gobstones
----------------------------
ppgobstones (G ds m vs) = ppdefs ds $$ ppmain m vs $$ text ""

-- ----------------------------
-- Definitions
ppdefs (d:ds) = ppdef d $$ text "" $$ ppdefs ds
ppdefs []     = text ""

ppmain cs vs                  = ppdefinition nameProcedure nameMain [] 
                                             cs
                                             (map Var vs)

ppdef (Proc name as body)     = ppdefinition nameProcedure name as 
                                             body
                                             []
ppdef (Func name as body rvs) = ppdefinition nameFunction name as 
                                             body
                                             rvs

ppdefinition start name as body rvals = 
  sep [ (text start <+> text name <> tuple (map text as))
      , ppbody body rvals
      ]

ppbody cs []    = nest 1 $ ppbareblock (map ppcmd cs)
ppbody cs rvals = nest 1 $ ppbareblock (map ppcmd cs 
                                        ++ [   text nameReturn
                                           <+> tuple (map ppatom rvals)
                                           ])

-- ----------------------------
-- Commands
ppblock cs = nest 1 $ ppbareblock (map ppcmd cs)

ppbareblock []   = text "{ }"
ppbareblock ppcs = cat [ text "{ "
                       , nest 2 (foldr1 ($$) ppcs) <> text " "
                       , text "}" 
                       ]
          -- The @cat@, @text "{ "@ and @<> text " "@ are needed to
          -- recover the behavior of Hughes' original @sep@.
          --  (that is, code is indented wrt braces, but in the 2nd line)

ppcmd (Bloque [])        = text nameSkip
ppcmd (Poner color)      = text namePoner <> tuple [ppgexp color]
ppcmd (Sacar color)      = text nameSacar <> tuple [ppgexp color]
ppcmd (Mover dir)        = text nameMover <> tuple [ppgexp dir]
ppcmd (SelfDestruct msg) = text nameBOOM <> tuple [text $ show msg ]
ppcmd (Assign vs  e)     = weaktuple (map text vs) <+> text nameAssign 
                                                   <+> ppgexp e 
ppcmd (Call pc as)       = ppapply pc (map ppgexp as)
ppcmd IrAlOrigen         = text nameIrAlOrigen <> tuple []
ppcmd VaciarTablero      = text nameVaciarTablero <> tuple []
ppcmd (If be cs1 mcs2) = 
  sep [ (text nameIf <+> paren (ppbexp be))
      , case mcs2 of Nothing  -> ppblock cs1
                     Just cs2 -> ppblock cs1 $$ text nameElse $$ ppblock cs2
      ]
ppcmd (Case e ncs ow) =
   sep [ sep [ text nameCase <+> paren (ppgexp e), text nameOf ]
       , nest 2 (ppcaseBranches ncs ow)
       ]
       where ppcaseOwBranch cs = ppcaseBranch (text "_") cs
             ppcaseBranches ncs ow = 
                   foldr ($$) (ppcaseOwBranch ow) 
                         (map (\(ns,cs) -> ppcaseBranch (pprange ns) cs) ncs)
             ppcaseBranch r cs = r <+> text nameChoose <+> ppblock cs
             pprange [n]    = text (show n)
             pprange (n:ns) = text (show n) <> text "," <> pprange ns
             pprange _ = syserror (babel "Tocaste los rangos en el parser?"
                                         "Messed with ranges in the parser?")
ppcmd (While be cs) = 
   sep [ (text nameWhile <+> paren (ppbexp be))
       , ppblock cs
       ]
ppcmd (Repeat v e1 e2 Nothing cs) =
   sep [ sep [ text nameRepeatWith <+> text v <+> text nameIn
             , ppgexp e1 
             , text nameDotDot
             , ppgexp e2
             ]
       , ppblock cs
       ]
ppcmd (Bloque cs) = ppblock cs
ppcmd _           = syserror (msgMissingCommandIn "ppcmd")

----------------------------
-- Printing expressions
----------------------------
--   Precedence is obtained by different pp-functions
--    adding parenthesis when recursing
--    * boolean expressions have lower precedence
--        * or of terms, right associative
--        * and of factors, right associative
--        * not of atoms, non-associative
--        * boolean atoms are relational expressions
--    * numeric expressions have higher precedence
--        * add and substraction of terms, left associative
--        * multiplication of high factors, left associative
--        * div and mod of low factors, non-associative
--        * exponentiation of atoms, left associative
--        * atoms are basic expressions
--   All constructors must be catched by some level. If not, the function
--    will loop infinitely. This may happen if some constructor is 
--    added to the types, but the function is not extended accordingly.
----------------------------
ppgexp e = ppbexp e

-------------------------------
ppbexp (BoolOp Or e1 e2) = sep (ppbterm e1 : restbts e2)
   where -- It puts terms in different lines, preceded by Ors
     restbts (BoolOp Or e1 e2) = (ppboolop Or <+> ppbterm e1) : restbts e2
     restbts e                 = [ppboolop Or <+> ppbterm e]
ppbexp e                 = ppbterm e

-------------------------------
ppbterm (BoolOp And e1 e2)  = sep (ppbfact e1 : restbfs e2)
  where -- It puts terms in different lines, preceded by Ands
     restbfs (BoolOp And e1 e2) = (ppboolop And <+> ppbfact e1) : restbfs e2
     restbfs e                  = [ppboolop And <+> ppbfact e]
ppbterm e                   = ppbfact e

-------------------------------
ppbfact (Not e)             = text nameNot <+> ppbatom e
ppbfact e                   = ppbatom e

-------------------------------
ppbatom (RelOp rop e1 e2) = sep [ ppnexp e1, pprelop rop, ppnexp e2 ]
ppbatom e                 = ppnexp e

-------------------------------
ppnexp (ArithOp nop e1 e2)  | nop==Add || nop==Sub
                            = fsep (collectnterms e1 
                                      [(pparithop nop <+> ppnterm e2)])
  where collectnterms (ArithOp nop e1 e2) ts | nop==Add || nop==Sub
            = collectnterms e1 ((pparithop nop <+> ppnterm e2):ts)
        collectnterms e1 ts = ppnterm e1 : ts
ppnexp e                    = ppnterm e

-------------------------------
ppnterm (ArithOp Mul e1 e2) = fsep (collectnfactHs e1 
                                      [(pparithop Mul <+> ppnfactH e2)])
  where collectnfactHs (ArithOp Mul e1 e2) ts
            = collectnfactHs e1 ((pparithop Mul <+> ppnfactH e2):ts)
        collectnfactHs e1 ts = ppnfactH e1 : ts
ppnterm e                   = ppnfactH e

-------------------------------
ppnfactH (ArithOp nop e1 e2)  | nop==Div || nop==Mod
                              = ppnfactL e1 <+> pparithop nop 
                                            <+> ppnfactL e2
ppnfactH e                    = ppnfactL e

-------------------------------
ppnfactL (ArithOp Exp e1 e2) = fsep (collectatoms e1 
                                      [(pparithop Exp <+> ppatom e2)])
  where collectatoms (ArithOp Exp e1 e2) ts
            = collectatoms e1 ((pparithop Exp <+> ppatom e2):ts)
        collectatoms e1 ts = ppatom e1 : ts
ppnfactL e                   = ppatom e

-------------------------------
ppatom (Var s)        = text s 
ppatom (Int n)        = text (show n)
ppatom (Bool b)       = text (if b then nameTrue else nameFalse)
ppatom (Color c)      = ppcolor c
ppatom (Dir d)        = ppdir d
ppatom (App fn as)    = ppapply fn (map ppgexp as)
ppatom (NroBolitas c) = ppapply nameNroBolitas [ppgexp c]
ppatom (HayBolitas c) = ppapply nameHayBolitas [ppgexp c]
ppatom (PuedeMover d) = ppapply namePuedeMover [ppgexp d]
ppatom (Siguiente e)  = ppapply nameSiguiente  [ppgexp e]
ppatom (Previo e)     = ppapply namePrevio     [ppgexp e]
ppatom (Opuesto d)    = ppapply nameOpuesto    [ppgexp d]
ppatom (OpuestoSym e) = text "-" <+> ppatom e
ppatom MinBool        = ppapply nameMinBool      []
ppatom MaxBool        = ppapply nameMaxBool      []
ppatom MinDir         = ppapply nameMinDir       []
ppatom MaxDir         = ppapply nameMaxDir       []
ppatom MinColor       = ppapply nameMinColor     []
ppatom MaxColor       = ppapply nameMaxColor     []
ppatom CantFilas      = ppapply nameCantFilas    []
ppatom CantColumnas   = ppapply nameCantColumnas []
ppatom e              = paren (ppgexp e)
  -- ppatom _              = syserror (msgMissingExpressionIn "pppatom")
  -- Cannot happens, because it will loop forever before failing!

ppapply fn ppas = text fn <> tuple ppas

----------------------------
-- Printing auxiliaries
----------------------------
ppcolor c  = text (showColor c)
ppdir d = text (showDir d)

pparithop nop = text (shownop nop)
ppboolop  bop = text (showbop bop)
pprelop   rop = text (showrop rop)

paren d = cat [ text "(" <> d, text ")" ]

weaktuple [d] = d
weaktuple ds  = tuple ds

tuple []     = text "()"
tuple [d]    = cat [ text "(" <> d, text ")" ]
tuple (d:ds) = cat ([ text "(" <> d ] ++ map (text "," <+>) ds ++ [ text ")" ])

ppmaybe ppf Nothing  = []
ppmaybe ppf (Just c) = [ppf c]
