module SourceLangPrint( ppGobstones ) where

import Char
import Maybe

import MyPrelude
import PrettyPrinter

import SourceLang

----------------------------
-- Printing expressions
----------------------------
ppGobstones :: Gobstones -> String
ppGobstones e = pretty 80 60 (ppgobstones e) 

----------------------------
-- Pretty printing gobstones
----------------------------
ppgobstones (G ds m vs) = ppdefs ds $$ ppmain m vs

-- Definiciones
ppdefs []     = text ""
ppdefs (d:ds) = ppdef d $$ text "" $$ ppdefs ds

ppmain cs vs = ppdefinition "procedure" "Main" [] cs (fmap (map Var) vs)

ppdef (Proc name as body)     = ppdefinition "procedure" name as 
                                             body
                                             Nothing
ppdef (Func name as body rvs) = ppdefinition "function" name as 
                                             body
                                             (Just rvs)

ppdefinition start name as body mrvals = 
  (text start <+> text name <+> tuple (map text as))
  $$
  ppbody body mrvals

ppblock cs = nest 1 $ block (map ppcmd cs)

ppbody cs Nothing      = nest 1 $ block (map ppcmd cs)
ppbody cs (Just rvals) = nest 1 $ block (map ppcmd cs 
                                        ++ [ text "return" 
                                           <+> tuple (map ppatom rvals) ])

block []   = text "{ }"
block ppcs = sep [ text "{"
                 , nest 2 (foldr1 ($$) ppcs)
                 , text "}" 
                 ]

ppcmd (Bloque [])        = text "Skip"
ppcmd (Poner color)      = text "Poner" <> tuple [ppgexp color]
ppcmd (Sacar color)      = text "Sacar" <> tuple [ppgexp color]
ppcmd (Mover dir)        = text "Mover" <> tuple [ppgexp dir]
ppcmd (SelfDestruct msg) = text "BOOM" <> tuple [text $ show msg ]
ppcmd (Assign vs  e)     = weaktuple (map text vs) <+> text ":=" <+> ppgexp e 
ppcmd (Call pc as)       = ppapply pc (map ppgexp as)
ppcmd IrAlOrigen         = text "IrAlOrigen()"
ppcmd VaciarTablero      = text "VaciarTablero()"


ppcmd (If be cs1 mcs2) = 
   (text "if" <+> paren (ppbatom be))
   $$
   case mcs2 of Nothing  -> ppblock cs1
                Just cs2 -> ppblock cs1 $$ text "else" $$ ppblock cs2

ppcmd (Case e ncs ow) =
   sep [ text "case" <+> paren (ppgexp e), text "of" ]
   $$
   nest 2 (ppcaseBranches ncs ow)

ppcmd (While be cs) = 
   (text "while" <+> paren (ppbatom be))
   $$
   ppblock cs

ppcmd (Repeat v e1 e2 Nothing cs) =
   sep [ text "repeatWith" <+> text v <+> text "in" 
       , ppgexp e1 
       , text ".." 
       , ppgexp e2
       ]
   $$
   ppblock cs

ppcmd (Bloque cs) = ppblock cs
ppcmd _           = text "NOT IMPLEMENTED YET!"


ppcaseOwBranch cs = text "_" <+> text "->" <+> ppblock cs
ppcaseBranches ncs ow = 
     foldr ($$) (ppcaseOwBranch ow) 
           (map (\(ns,cs) -> pprange ns <+> text "->" <+> ppblock cs) ncs)
pprange [n] = text (show n)
pprange (n:ns) = text (show n) <> text "," <> pprange ns

ppcolor Rojo  = text "Rojo"
ppcolor Verde = text "Verde"
ppcolor Azul  = text "Azul"
ppcolor Negro = text "Negro"

ppdir Norte = text "Norte"
ppdir Sur   = text "Sur"
ppdir Este  = text "Este"
ppdir Oeste = text "Oeste"

----------------------------
-- Printing expressions
----------------------------
ppgexp e = ppbexp e

-------------------------------
ppbexp e@(BoolOp Or _ _) = sep (firstbexp e)
ppbexp e                 = ppbterm e

firstbexp (BoolOp Or e1 e2) = ppbterm e1 : restbexp e2
firstbexp e                 = [ppbterm e]  -- Cannot happen!

restbexp (BoolOp Or e1 e2) = (ppboolop Or <+> ppbterm e1) : restbexp e2
restbexp e                 = [ppboolop Or <+> ppbterm e]

-------------------------------
ppbterm e@(BoolOp And _ _)  = sep (firstbterm e)
ppbterm e                   = ppbfact e

firstbterm (BoolOp And e1 e2) = ppbfact e1 : restbterm e2
firstterm e                   = [ppbfact e]  -- Cannot happen!

restbterm (BoolOp And e1 e2) = (ppboolop And <+> ppbfact e1) : restbterm e2
restbterm e                  = [ppboolop And <+> ppbfact e]

-------------------------------
ppbfact (Not e)             = text "not" <+> ppbatom e
ppbfact e                   = ppbatom e

-------------------------------
ppbatom (RelOp rop e1 e2) = sep [ ppnexp e1, pprelop rop, ppnexp e2 ]
ppbatom e                 = ppnexp e

-------------------------------
ppnexp (ArithOp nop e1 e2)  | nop==Add || nop==Sub
                            = ppnexp e1  <+> pparithop nop 
                                         <+> ppnterm e2
ppnexp e                    = ppnterm e

-------------------------------
ppnterm (ArithOp Mul e1 e2) = ppnterm e1 <+> pparithop Mul 
                                         <+> ppnfactH e2
ppnterm e                   = ppnfactH e

-------------------------------
ppnfactH (ArithOp nop e1 e2)  | nop==Div || nop==Mod
                              = ppnfactL e1 <+> pparithop nop 
                                            <+> ppnfactL e2
ppnfactH e                    = ppnfactL e

-------------------------------
ppnfactL (ArithOp Exp e1 e2) = ppnfactL e1 <+> pparithop Exp 
                                           <+> ppatom e2
ppnfactL e                   = ppatom e

-------------------------------
ppatom (Var s)        = text s 
ppatom (Int n)        = text (show n)
ppatom (Bool b)       = text (show b)
ppatom (Color c)      = ppcolor c
ppatom (Dir d)        = ppdir d
ppatom (App fn as)    = ppapply fn (map ppgexp as)
ppatom (OpuestoSym e) = text "-" <+> ppatom e
ppatom (NroBolitas c) = ppapply "nroBolitas" [ppgexp c]
ppatom (HayBolitas c) = ppapply "hayBolitas" [ppgexp c]
ppatom (PuedeMover d) = ppapply "puedeMover" [ppgexp d]
ppatom (Siguiente e)  = ppapply "siguiente"  [ppgexp e]
ppatom (Previo e)     = ppapply "previo"     [ppgexp e]
ppatom (Opuesto d)    = ppapply "opuesto"    [ppgexp d]
ppatom MinBool        = ppapply "minBool"      []
ppatom MaxBool        = ppapply "maxBool"      []
ppatom MinDir         = ppapply "minDir"       []
ppatom MaxDir         = ppapply "maxDir"       []
ppatom MinColor       = ppapply "minColor"     []
ppatom MaxColor       = ppapply "maxColor"     []
ppatom CantFilas      = ppapply "cantFilas"    []
ppatom CantColumnas   = ppapply "cantColumnas" []
ppatom e              = paren (ppgexp e)

ppapply fn ppas = text fn <> tuple ppas

----------------------------
-- Printing definitions
----------------------------
pparithop nop = text (shownop nop)
ppboolop  bop = text (showbop bop)
pprelop   rop = text (showrop rop)

paren d = sep [ text "(" <+> d, text ")" ]

weaktuple [d] = d
weaktuple ds  = tuple ds

tuple []     = text "()"
tuple [d]    = sep [ text "(" <+> d, text ")" ]
tuple (d:ds) = sep ([ text "(" <+> d ] ++ map (text "," <+>) ds ++ [ text ")" ])

ppmaybe ppf Nothing  = []
ppmaybe ppf (Just c) = [ppf c]

