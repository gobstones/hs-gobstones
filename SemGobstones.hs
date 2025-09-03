-- SemGobstones.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: SemGobstones.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
{- 
   PUBLISHING REVISION: 2010.05.02
   REMAINS: 
    - revisit the use of SemGobstonesEnv
    - revisit the use of SemGobstonesMonad
    - revisit the use of MoreMonad
-}
module SemGobstones where

import Control.Monad(liftM)

import MoreMonad(partialLiftM, partialLiftM2)
import SemGobstonesEnvs(defs2envs)
import SemGobstonesMonad
       ( GobstonesM
       , setDefEnvs, setRetVals
       , leerProc, leerFunc
       , pushProc, popProc, pushTablero, popTablero, pushVAEnvs, popVAEnvs
       , getVble, setVbles, setVble, defined, setIndexVble, unsetVble
       , moverCabezal, ponerBolita, sacarBolita
       , getNroBolitas, getHayBolitas, puedeMoverCabezal
       , moverAlOrigen, vaciarTablero, cantFilasTablero, cantColumnasTablero
       , typeerror, selfdestroy
       )
import Babel(babel)
import SourceLang

-- --------------------------------------
-- Gobstones' semantics
-- --------------------------------------
interpGobstones :: Gobstones -> GobstonesM ()
interpGobstones (G defs cs evs) = 
    do setDefEnvs (defs2envs defs)         -- Load definitions into the monad
       pushVAEnvs [] []                    -- Prepare the environment for Main
       interpCmds cs                       -- Executes the body
       rvs <- interpExps (map Var evs)     -- Calculates return values
       setRetVals (zip evs rvs)            -- Set return values

-- --------------------------------------
-- Commands
interpCmds :: GBlock -> GobstonesM ()
interpCmds cs = mapM_ interpCmd cs

interpCmd :: GCmd -> GobstonesM ()
interpCmd IrAlOrigen          = semIrAlOrigen
interpCmd VaciarTablero       = semVaciarTablero
interpCmd (Mover d)           = interpPrim semMover d
interpCmd (Poner c)           = interpPrim semPoner c
interpCmd (Sacar c)           = interpPrim semSacar c
interpCmd (Bloque cs)         = interpCmds cs
interpCmd (SelfDestruct msg)  = semSelfDestruct msg
interpCmd (Call pn es)        = do (as,cs) <- leerProc pn
                                   semCall pn as es cs
interpCmd (Assign vs e)       = interpPrim (semAssign vs)       e
interpCmd (If e cs1 mcs2)     = interpPrim (semIf     cs1 mcs2) e
interpCmd (Case e vcs ow)     = interpPrim (semCase   vcs ow)   e
interpCmd (While e cs)        = semWhile  e   cs
interpCmd (Repeat i l h s cs) = semRepeat i l h s cs
interpCmd _                   = syserror (msgMissingCommandIn "interpCmd")

-- --------------------------------------
-- Expressions 
interpExps :: [GExp] -> GobstonesM [GValue]
interpExps es = mapM interpExp es

interpExp :: GExp -> GobstonesM GValue
interpExp (Var s)            = getVble s
interpExp (Int n)            = return (N n)
interpExp (ArithOp op e1 e2) = semArithOp op (interpExp e1)
                                             (interpExp e2)
interpExp (Bool b)           = return (B b)
interpExp MinBool            = return (B minBound)
interpExp MaxBool            = return (B maxBound)
interpExp (Not e)            = semNot        (interpExp e)
interpExp (BoolOp op e1 e2)  = semBoolOp op  (interpExp e1)
                                             (interpExp e2)
interpExp (RelOp op e1 e2)   = semRelOp op (interpExp e1)
                                           (interpExp e2)
interpExp CantFilas          = semCantFilas
interpExp CantColumnas       = semCantColumnas
interpExp (NroBolitas e)     = interpPrim semNroBolitasColor e
interpExp (HayBolitas e)     = interpPrim semHayBolitasColor e
interpExp (PuedeMover d)     = interpPrim semPuedeMover      d
interpExp (Dir d)            = return (D d)
interpExp MinDir             = return (D minBound)
interpExp MaxDir             = return (D maxBound)
interpExp (Opuesto e)        = interpPrim semOpuesto e
interpExp (OpuestoSym e)     = interpPrim semOpuesto e
interpExp (Color c)          = return (C c)
interpExp MinColor           = return (C minBound)
interpExp MaxColor           = return (C maxBound)
interpExp (Siguiente e)      = interpPrim semSiguiente e
interpExp (Previo e)         = interpPrim semPrevio    e
interpExp (App fn es)        = do (as,cs,rs) <- leerFunc fn
                                  semApp fn as es cs rs
interpExp _                  = syserror (msgMissingExpressionIn "interpExp")

interpPrim :: (GValue -> GobstonesM  a) -> GExp -> GobstonesM a
interpPrim semPrim as   = semPrim =<< interpExp as

-- --------------------------------------
--  Semantic of commands
semMover :: GValue -> GobstonesM ()
semMover (D d) = moverCabezal d
semMover _     = typeerror (msgDirExpectedAt nameMover)

semPoner :: GValue -> GobstonesM ()
semPoner (C c) = ponerBolita c
semPoner _     = typeerror (msgColorExpectedAt namePoner)

semSacar :: GValue -> GobstonesM ()
semSacar (C c) = sacarBolita c
semSacar _     = typeerror (msgColorExpectedAt nameSacar)

semSelfDestruct :: String -> GobstonesM ()
semSelfDestruct msg = selfdestroy (babel "ERROR DE USUARIO - " 
                                         "USER ERROR - " ++ msg)

semIrAlOrigen, semVaciarTablero :: GobstonesM ()
semIrAlOrigen     = moverAlOrigen 
semVaciarTablero  = vaciarTablero

-- Tuples are not first-class citizens, and so, they must be opened at assign
semAssign :: [VbleName] -> GValue -> GobstonesM ()
semAssign vs  (T vals)  = setVbles vs vals
semAssign [v] val       = setVble  v  val
semAssign _   _         = typeerror (babel "Cantidad incorrecta de variables \
                                           \en asignacion"
                                           "Wrong number of variables in \
                                           \assignment")

semIf :: GBlock -> Maybe GBlock -> GValue -> GobstonesM ()
semIf cs1 mcs2 (B cond) = if cond 
                           then interpCmds cs1 
                           else case mcs2 of Nothing  -> return ()
                                             Just cs2 -> interpCmds cs2
semIf _ _ _ = typeerror (babel "Guarda del if no booleana!"
                               "Non-boolean guard in if!")


semWhile :: GExp -> GBlock -> GobstonesM ()
semWhile e cs = interpCmd (If e (cs ++ [While e cs]) Nothing)

semRepeat :: VbleName -> GExp -> GExp -> Maybe GExp -> GBlock -> GobstonesM ()
semRepeat s low high Nothing cs =
  do b <- defined s
     if b then typeerror (msgBadIndex s)
          else do vlow  <- interpExp low
                  vhigh <- interpExp high
                  checkMatchingTypes vlow vhigh
                  mapM_ (\v -> do setIndexVble s v
                                  interpCmds cs) 
                        (enumValues vlow vhigh)              
                  unsetVble s 
   where checkMatchingTypes :: GValue -> GValue -> GobstonesM ()
         checkMatchingTypes (N _) (N _) = return ()
         checkMatchingTypes (D _) (D _) = return ()
         checkMatchingTypes (C _) (C _) = return ()
         checkMatchingTypes (B _) (B _) = return ()
         checkMatchingTypes _     _     = typeerror 
                     (babel "No coinciden los tipos en el rango de " 
                            "Non-matching types in the range of " 
                        ++ nameRepeatWith)

semCase :: [([GValue],GBlock)] -> GBlock -> GValue -> GobstonesM ()
semCase vcs ow v = 
  do checkBranches v vcs
     interpCmds (buscarBranch v vcs)
  where
    buscarBranch v []           = ow
    buscarBranch v ((vs,c):vcs) = if v `elem` vs 
                                   then c 
                                   else buscarBranch v vcs
        
    checkBranches (N _) = checkBranchesWith (checkNat msgAltIsNot)
    checkBranches (D _) = checkBranchesWith (checkDir msgAltIsNot) 
    checkBranches (C _) = checkBranchesWith (checkColor msgAltIsNot) 
    checkBranches (B _) = checkBranchesWith (checkBool msgAltIsNot)
    checkBranches _     = const $
        typeerror (babel "La guarda del case no es de tipo basico!"
                         "Non-basic type guard in case!")
    checkBranchesWith check = mapM_ (\(vs,_) -> checkTypesWith check vs)
    checkTypesWith check vs = mapM_ check vs
                                        
    msgAltIsNot typeName = babel "Alternativa en case no es "
                                 "Alternative in case is not a "
                           ++ typeName

    nameNumType   = babel "numero"    "number"
    nameDirType   = babel "direccion" "direction"
    nameColorType = babel "color"     "color"
    nameBoolType  = babel "booleano"  "boolean"

    checkNat _   (N _) = return ()
    checkNat fmsg _    = typeerror (fmsg nameNumType)

    checkDir _   (D _) = return ()
    checkDir fmsg _    = typeerror (fmsg nameDirType)

    checkColor _   (C _) = return ()
    checkColor fmsg _    = typeerror (fmsg nameColorType)

    checkBool _   (B _) = return ()
    checkBool fmsg _    = typeerror (fmsg nameBoolType)



semCall :: ProcName -> [VbleName] -> [GExp] -> GBlock -> GobstonesM ()
semCall pn as es cs | length as == length es =
   do vs <- interpExps es   -- Calculates arguments
      pushVAEnvs as vs      -- Prepare local environment
      pushProc pn           -- Update call-stack
      interpCmds cs         -- Execute body
      popProc               -- Restore call-stack
      popVAEnvs             -- Delete local environment
semCall pn as es _ = typeerror (msgWrongCall as es pn)

semApp :: FuncName -> [VbleName] -> [GExp] -> GBlock -> [GExp] 
          -> GobstonesM GValue
semApp fn as es cs rs | length as == length es = 
   do vs <- interpExps es      -- Calculates arguments
      pushVAEnvs as vs         -- Prepare local environment
      pushTablero              -- Remember inital board
      pushProc fn              -- Update call-stack
      interpCmds cs            -- Execute body
      es <- interpExps rs      -- Calculate return values
      popProc                  -- Restore call-stack
      popTablero               -- Restore initial board
      popVAEnvs                -- Delete local environment
      return (if length es > 1 then T es else head es)
                               -- Adjust single-tuple to value
semApp fn as es _  _  = typeerror (msgWrongCall as es fn)

-- --------------------------------------
-- Semantics of arithmetic expressions
semArithOp :: ArithOp 
              -> GobstonesM GValue -> GobstonesM GValue -> GobstonesM GValue
semArithOp op m1 m2 = partialLiftM2 (checkArithOp op) (performArithOp op) m1 m2
  where performArithOp Div (N _)  (N 0)  = unsync "ArithOp"
        performArithOp Mod (N _)  (N 0)  = unsync "ArithOp"
        performArithOp op  (N n1) (N n2) = N (arithop op n1 n2)
        performArithOp _   _       _     = unsync "ArithOp"
        
        checkArithOp Div (N _) (N 0) = selfdestroy msgDivisionByZero
        checkArithOp Mod (N _) (N 0) = selfdestroy msgDivisionByZero
        checkArithOp op  (N _) (N _) = return ()
        checkArithOp _  _      _     = typeerror msgNumExpected

semNot :: GobstonesM GValue -> GobstonesM GValue
semNot m1 = partialLiftM checkNot performNot m1
  where performNot (B b) = B (not b)
        performNot _     = unsync "Not"

        checkNot (B _) = return ()
        checkNot _     = typeerror msgBoolExpected

semBoolOp :: BoolOp 
              -> GobstonesM GValue -> GobstonesM GValue -> GobstonesM GValue
semBoolOp op m1 m2 = partialLiftM2 (checkBoolOp op) (performBoolOp op) m1 m2
  where performBoolOp  op (B n1) (B n2) = B (boolop op n1 n2)
        performBoolOp  _  _      _      = unsync "BoolOp"

        checkBoolOp _ (B _) (B _) = return ()
        checkBoolOp _ _     _     = typeerror msgBoolExpected

semRelOp :: RelOp 
              -> GobstonesM GValue -> GobstonesM GValue -> GobstonesM GValue
semRelOp op m1 m2 = partialLiftM2 (checkRelOp op) (performRelOp op) m1 m2
  where performRelOp op (N n1) (N n2) = B (relop op n1 n2)
        performRelOp op (D d1) (D d2) = B (relop op d1 d2)
        performRelOp op (C c1) (C c2) = B (relop op c1 c2)
        performRelOp op (B b1) (B b2) = B (relop op b1 b2)
        performRelOp _  _      _      = unsync "RelOp"

        checkRelOp _ (N _) (N _) = return ()
        checkRelOp _ (D _) (D _) = return ()
        checkRelOp _ (C _) (C _) = return ()
        checkRelOp _ (B _) (B _) = return ()
        checkRelOp _ _     _     = typeerror msgBadRelOp

semNroBolitasColor :: GValue -> GobstonesM GValue
semNroBolitasColor (C c)    = liftM N (getNroBolitas c)
semNroBolitasColor _        = typeerror (msgColorExpectedAt nameNroBolitas)

semHayBolitasColor :: GValue -> GobstonesM GValue
semHayBolitasColor (C c)    = liftM B (getHayBolitas c)
semHayBolitasColor _        = typeerror (msgColorExpectedAt nameHayBolitas)

semCantFilas, semCantColumnas :: GobstonesM GValue
semCantFilas        = do nf <- cantFilasTablero 
                         return (N nf)
semCantColumnas     = do nc <- cantColumnasTablero
                         return (N nc)

semPuedeMover :: GValue -> GobstonesM GValue
semPuedeMover (D d) = liftM B (puedeMoverCabezal d)
semPuedeMover _     = typeerror (msgDirExpectedAt namePuedeMover)

semPrevio :: GValue -> GobstonesM GValue
semPrevio  (D d) = return (D (if d == minBound then maxBound else pred d))
semPrevio  (C c) = return (C (if c == minBound then maxBound else pred c))
semPrevio  (N n) = return (N (n-1))
semPrevio  (B b) = return (B (not b))
semPrevio  _     = typeerror (msgBasicExpectedAt namePrevio)

semSiguiente :: GValue -> GobstonesM GValue
semSiguiente  (D d) = return (D (if d == maxBound then minBound else succ d))
semSiguiente  (C c) = return (C (if c == maxBound then minBound else succ c))
semSiguiente  (N n) = return (N (n+1))
semSiguiente  (B b) = return (B (not b))
semSiguiente  _     = typeerror (msgBasicExpectedAt nameSiguiente)

semOpuesto :: GValue -> GobstonesM GValue
semOpuesto    (D d) = return (D (opu d))
semOpuesto    (N n) = return (N (negate n))
semOpuesto    _     = typeerror (msgBasicExpectedAt nameOpuesto)

-- ------------------------------------
-- Typing auxiliaries
unsync opstr = syserror ("perform"++opstr
                       ++ babel " no esta sincronizado con "
                                " not syncronized with "
                       ++"check"++opstr)

-- -----------------------------------------------------------------
--  Error messages
msgBadIndex s = 
    babel ("No puedo definir un indice " ++ s 
            ++ " pues existe una variable o parametro con ese nombre") 
          ("Cannot define index " ++ s 
            ++ " because there is a variable or parameter with that name")
msgWrongCall as es pn = 
    babel ("No coincide " ++ show as ++ " con " 
                          ++ show es ++ " al invocar " ++ pn)
          ("No coincidence between " ++ show as ++ " and " 
                                     ++ show es ++ " invoking " ++ pn)
msgDivisionByZero = babel "Division por cero!" 
                          "Division by zero!"
msgNumExpected = babel "Las operaciones aritmeticas son sobre numeros!"
                       "Arithmetic operations are over numbers!"
msgBoolExpected = babel "Las operaciones booleanas son sobre booleanos!"
                        "Boolean operations are over booleans!"
msgDirExpectedAt op = 
    babel ("El argumento de " ++ op ++ " no es una direccion!")
          ("Argument of " ++ op ++ " not a direction!")
msgColorExpectedAt op = babel ("El argumento de " ++ op ++ " no es un color!")
                              ("Argument of " ++ op ++ " not a color!")
msgBasicExpectedAt op = babel ("El argumento de " ++ op ++ " no es de tipo basico!")
                              ("Argument of " ++ op ++ " not of a basic type!")
msgBadRelOp = babel "Operacion relacional entre elementos de distintos tipos!"
                    "Relational operation between elements of different types!"
