-- SemGobstonesMonad.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: SemGobstonesMonad.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
module SemGobstonesMonad where

import Monad(when)
import ErrorMonad(Error, onError)
import ErrStateMonad(GenErrStateTrans, peek, poke)
import Babel
import SourceLang
import SemGobstonesEnvs

debug x = do putStr (show x); putStr "\n"

nfValue, ncValue :: Integer
nfValue = 9
ncValue = 9

type Pos = (Integer,Integer)
        -- (column,row)
type Tablero = Pos -> Celda
emptyBoard = \_ -> emptyC

data StGobstones = StG { nFilas, nCols :: Integer
                       , tablero       :: Tablero
                       , currPos       :: Pos
                       , currEnv       :: VbleEnv
                       , boardStack    :: [(Tablero, Pos)]
                       , envStack      :: [VbleEnv]
                       , procStack     :: [String]
                       , procEnv       :: ProcEnv
                       , funcEnv       :: FuncEnv
                       , retVals       :: [(VbleName,GValue)]
                       }

iniGState posX posY board = 
   StG { nFilas     = nfValue
       , nCols      = ncValue
       , tablero    = board
       , currPos    = (posX,posY)
       , currEnv    = syserror (babel "Ambiente de variables no definido!"
                                      "Undefined variable environment!")
       , boardStack = []
       , envStack   = [] 
       , procStack  = [nameMain] 
       , procEnv    = syserror (babel "Ambiente de procedimientos no definido!"
                                      "Undefined procedure environment!")
       , funcEnv    = syserror (babel "Ambiente de funciones no definido!"
                                      "Undefined function environment!")
       , retVals    = []
       }

type GobstonesM a = GenErrStateTrans Error StGobstones a

{-
setDefEnvs :: (ProcEnv, FuncEnv) -> GobstonesM ()
leerProc   :: ProcName -> GobstonesM ([VbleName],GBlock)
leerFunc   :: FuncName -> GobstonesM ([VbleName],GBlock,[GExp])
pushVAEnvs :: [VbleName] -> [GValue] -> GobstonesM ()
popVAEnvs  :: GobstonesM ()
setVbles   :: [VbleName] -> [GValue] -> GobstonesM ()
setVble    :: VbleName -> GValue -> GobstonesM ()
getVble    :: VbleName -> GobstonesM GValue
setRetVals :: [GValue] -> GobstonesM ()

sacarBolita         :: Color -> GobstonesM ()
ponerBolita         :: Color -> GobstonesM ()
getNroBolitas       :: Color -> GobstonesM Integer
getHayBolitas       :: Color -> GobstonesM Bool
puedeMoverCabezal   :: Dir   -> GobstonesM Bool
moverCabezal        :: Dir   -> GobstonesM ()
cantFilasTablero    :: GobstonesM Integer
cantColumnasTablero :: GobstonesM Integer
-}

-- Funciones de tablero
modifyTablero t p newc gstate = 
   gstate { tablero =  \q -> if q == p then newc else t q }

-- Primitivas especificas acceso al state
setRetVals :: [(VbleName,GValue)] -> GobstonesM ()
setRetVals rvs = poke (\gstate -> gstate { retVals = rvs })

setDefEnvs :: (ProcEnv, FuncEnv) -> GobstonesM ()
setDefEnvs (penv,fenv) = poke (\gstate ->
                                gstate { procEnv = penv, funcEnv = fenv })

leerProc   :: ProcName -> GobstonesM ([VbleName],GBlock)
leerProc pn = do penv <- peek procEnv
                 get pn penv `onError` selfdestroy

leerFunc   :: FuncName -> GobstonesM ([VbleName],GBlock,[GExp])
leerFunc fn = do fenv <- peek funcEnv
                 get fn fenv `onError` selfdestroy

pushTablero :: GobstonesM ()
pushTablero = do t  <- peek tablero
                 cp <- peek currPos
                 es <- peek boardStack 
                 poke (\gstate ->
                        gstate { boardStack = (t,cp):es })

popTablero  :: GobstonesM ()
popTablero = do ((t,cp):es) <- peek boardStack
                poke (\gstate -> gstate { tablero = t
                                        , currPos = cp
                                        , boardStack = es })

pushVAEnvs :: [VbleName] -> [GValue] -> GobstonesM ()
pushVAEnvs xs vs = do e  <- peek currEnv
                      es <- peek envStack 
-- %%%%%%%%%%%%%%%%%%%%
-- AGREGAR A LA VERSION FINAL EN sourceforge!! 
--  Necesario para que no se puedan pasar tuplas como parametro
                      when (any isTuple vs) 
                           (typeerror (babel "Las tuplas no son valores"
                                             "Tuples are not values"
                                      ))
-- %%%%%%%%%%%%%%%%%%%%
                      poke (\gstate ->
                             gstate { currEnv  = readonlyEnv xs vs
                                    , envStack = e:es 
                                    })

popVAEnvs  :: GobstonesM ()
popVAEnvs = do (e:es) <- peek envStack
               poke (\gstate -> gstate { currEnv = e, envStack = es })

pushProc :: String -> GobstonesM ()
pushProc name = do pstack <- peek procStack
                   poke (\gstate -> 
                          gstate { procStack = name:pstack })

popProc :: GobstonesM ()
popProc = do pstack <- peek procStack
             poke (\gstate -> 
                    gstate { procStack = tail pstack })

setVbles   :: [VbleName] -> [GValue] -> GobstonesM ()
setVbles []     []     = return ()
setVbles (x:xs) (v:vs) = do setVble  x  v
                            setVbles xs vs
setVbles _      _      = 
        selfdestroy (babel "Asignacion con diferente cantidad de argumentos"
                           "Different number of arguments in assignment")

setVble :: VbleName -> GValue -> GobstonesM ()
setVble x val = do env <- peek currEnv
                   newenv <- put x val env `onError` selfdestroy
                   poke (\gstate -> gstate { currEnv = newenv })
     
setIndexVble :: VbleName -> GValue -> GobstonesM ()
setIndexVble x val = do env <- peek currEnv
                        newenv <- putRO x val env `onError` selfdestroy
                        poke (\gstate -> gstate { currEnv = newenv })

unsetVble :: VbleName -> GobstonesM ()
unsetVble x = do env <- peek currEnv
                 newenv <- unput x env `onError` selfdestroy
                 poke (\gstate -> gstate { currEnv = newenv })

getVble :: VbleName -> GobstonesM GValue
getVble x = do env <- peek currEnv
               get x env `onError` selfdestroy

defined :: VbleName -> GobstonesM Bool
defined x = do env <- peek currEnv
               return (inDom x env)

-- Board Primitives
sacarBolita :: Color -> GobstonesM ()
sacarBolita c = do t    <- peek tablero
                   p    <- peek currPos
                   newc <- sacarC c (t p)
                   poke (modifyTablero t p newc)

ponerBolita :: Color -> GobstonesM ()
ponerBolita c = do t    <- peek tablero
                   p    <- peek currPos
                   newc <- return (ponerC 1 c (t p))
                   poke (modifyTablero t p newc)

getNroBolitas :: Color -> GobstonesM Integer
getNroBolitas c = do t <- peek tablero
                     p <- peek currPos
                     return (cantidadC c (t p))

getHayBolitas :: Color -> GobstonesM Bool
getHayBolitas c  = do n <- getNroBolitas c
                      return (n>0)

puedeMoverCabezal :: Dir   -> GobstonesM Bool
puedeMoverCabezal d =
  do p    <- peek currPos
     nfil <- peek nFilas
     ncol <- peek nCols
     return (puedeMoverDir p 1 d nfil ncol)

moverCabezal :: Dir   -> GobstonesM ()
moverCabezal d = 
  do p    <- peek currPos
     nfil <- peek nFilas
     ncol <- peek nCols
     newp <- moverDir p 1 d nfil ncol
     poke (\gstate -> gstate { currPos = newp }) 

moverAlOrigen :: GobstonesM ()
moverAlOrigen = poke (\gstate -> gstate { currPos = (0,0) }) 

vaciarTablero :: GobstonesM ()
vaciarTablero = poke (\gstate -> gstate { tablero = emptyBoard }) 

cantFilasTablero :: GobstonesM Integer
cantFilasTablero    = peek nFilas

cantColumnasTablero :: GobstonesM Integer
cantColumnasTablero = peek nCols

-- Semanticsa of directions
puedeMoverDir (_,y) i Norte nfil _    = y + i < nfil
puedeMoverDir (x,_) i Este  _    ncol = x + i < ncol
puedeMoverDir (_,y) i Sur   _    _    = y - i >= 0
puedeMoverDir (x,_) i Oeste _    _    = x - i >= 0

moverDir (x,y) i Norte nfil _ =
   let y' = y+i 
    in if y' < nfil 
        then return (x,y') 
        else selfdestroy msgOutOfBounds
moverDir (x,y) i Este  _ ncol =
   let x' = x+i 
    in if x' < ncol 
        then return (x',y) 
        else selfdestroy msgOutOfBounds
moverDir (x,y) i Sur   _ _ = 
   let y' = y-i 
    in if y' >= 0 
        then return (x,y') 
        else selfdestroy msgOutOfBounds
moverDir (x,y) i Oeste _ _ = 
   let x' = x-i 
    in if x' >= 0 
        then return (x',y) 
        else selfdestroy msgOutOfBounds

-- Semantics of cells
type Celda = (Integer,Integer,Integer,Integer)

emptyC :: Celda
emptyC = (0,0,0,0)

ponerC :: Integer -> Color -> Celda -> Celda
ponerC b Verde (v,a,r,n) = (v+b,a,r,n)
ponerC b Azul  (v,a,r,n) = (v,a+b,r,n)
ponerC b Rojo  (v,a,r,n) = (v,a,r+b,n)
ponerC b Negro (v,a,r,n) = (v,a,r,n+b)

sacarC Verde (v,a,r,n) | v>0 = return (v-1,a,r,n)
sacarC Azul  (v,a,r,n) | a>0 = return (v,a-1,r,n)
sacarC Rojo  (v,a,r,n) | r>0 = return (v,a,r-1,n)
sacarC Negro (v,a,r,n) | n>0 = return (v,a,r,n-1)
sacarC _ _ = selfdestroy (babel "No hay bolitas para sacar!"
                                "No stones to take!")

cantidadC Verde (v,_,_,_) = v
cantidadC Azul  (_,a,_,_) = a
cantidadC Rojo  (_,_,r,_) = r
cantidadC Negro (_,_,_,n) = n

-- Errors
selfdestroy :: String -> GobstonesM a
selfdestroy msg =
  do pstack <- peek procStack
     fail ("\n"
          ++"BBB   OOO   OOO  M   M  !! !!\n"
          ++"B  B O   O O   O MM MM  !! !!\n"
          ++"BBB  O   O O   O M M M  !! !!\n"
          ++"B  B O   O O   O M   M       \n"
          ++"BBB   OOO   OOO  M   M  !! !!\n"
          ++babel "Autodestruccion en " 
                  "Self destruction in " ++ head pstack ++ ".\n"
          ++babel "Pila de ejecucion: "
                  "Call-stack: " ++ show pstack ++ "\n"
          ++babel "Causa: "
                  "Cause: " ++ msg
           )

typeerror msg = selfdestroy (babel "ERROR DE TIPO! "
                                   "TYPE ERROR! " ++ msg)

msgOutOfBounds = babel "Caiste fuera del tablero!"
                       "Off board!"
