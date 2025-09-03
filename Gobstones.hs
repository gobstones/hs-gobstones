-- Gobstones.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: Gobstones.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
module Gobstones where

import Monad
import System

import ErrorMonad(onError)
import qualified ErrStateMonad as ErrSM(runST)

import Babel
import SourceLang
import SourceLangParse
import SourceLangPrint

import SemGobstonesMonad
import SemGobstones
import Board

-- Only aplicable in Hugs, and only in faulty versions...
waitThisWhile = 22
        -- This number depends on the speed of the computer, and it is to fix
        -- an error in the way Hugs prints on the screen: when several lines
        -- are sent too fast, it get messy. This number provides a delay.
        -- Low numbers wait a few, and the waiting increases with the number.
        -- The 22 is ok on my machine (that is, 21 still presents the problems)
        -- and it's relatively fast. With a 17 or less it could work on slower
        -- machines. More than 25 is *too* slow.

welcomeStr = concat
             [
              " GGGG  OOO  BBBB   SSSS TTTTT  OOO  N   N EEEEE  SSSS    222       1   222     \n"
             ,"G     O   O B   B S       T   O   O NN  N E     S       2   2     11  2   2    \n"
             ,"G GGG O   O BBBB   SSS    T   O   O N N N EEEE   SSS      22       1    22     \n"
             ,"G   G O   O B   B     S   T   O   O N  NN E         S    2    ..   1   2       \n"
             ," GGGG  OOO  BBBB  SSSS    T    OOO  N   N EEEEE SSSS    22222 ..  111 22222    \n"
             ,"\n"
             ,"Gobstones 2.12\n"
             ,babel "por Fidel y Eduardo, abril 2010\n\n"
                    "by Fidel and Eduardo, April 2010\n\n"
             ]

main = do putStrLn welcomeStr
          giveHelp

giveHelp = babel ayuda help

ayuda = do putStrLn "Para ejecutar un programa Gobstones existen las siguientes variantes:"
           putStrLn "   'ejecutar \"programa\"': ejecuta el programa Gobstones del archivo programa.gbs en un tablero aleatorio"
           putStrLn "   'ejecutarA \"programa\" \"tableroSalida\"': ejecuta el programa y graba el tablero resultante en tableroSalida.gbt"
           putStrLn "   'ejecutarEn \"programa\" \"tableroEntrada\"': ejecuta el programa en el tablero dado por tableroEntrada.gbt"
           putStrLn "   'ejecutarEnA \"programa\" \"tableroEntrada\" \"tableroSalida\"': combina las opciones anteriores"
           putStrLn "Los archivos de programa, con extension .gbs, se ubican en el directorio 'examples'."
           putStrLn "Los archivos de tablero, con extension .gbt, se ubican en el directorio 'examples' y se sobreescriben al grabarlos, si ya existen."

help  = do putStrLn "To exectue a Gobstones program, you may use the following commands:"
           putStrLn "   'run \"program\"': executes a Gobstones program from the file program.gbs in a random board"
           putStrLn "   'runTo \"program\" \"outputBoard\"': executes the program and saves the resulting board in outputBoard.gbt"
           putStrLn "   'runIn \"program\" \"inputBoard\"': executes the program in the board given by inputBoard.gbt"
           putStrLn "   'runInTo \"program\" \"inputBoard\" \"outputBoard\"': combines the previous two optionsc"
           putStrLn "Program files, with extension .gbs, must be placed in the directory 'examples'."
           putStrLn "Board files, with extension .gbt, must be placed in the directory 'examples' and are overwritten when saved, if they already exist."

run     = ejecutar
runTo   = ejecutarA
runIn   = ejecutarEn
runInTo = ejecutarEnA

ejecutar fn = do putStrLn welcomeStr
                 parseNprint fn "" ""

ejecutarA fn ofn  = do putStrLn welcomeStr
                       parseNprint fn "" ofn

ejecutarEn fn ifn  = do putStrLn welcomeStr
                        parseNprint fn ifn ""

ejecutarEnA fn ifn ofn  = do putStrLn welcomeStr
                             parseNprint fn ifn ofn

parseNprint fn ifn ofn = 
  do let fnorig = "examples/" ++ fn ++ ".gbs"
     let fnout  = if null ofn then "" else "examples/" ++ ofn ++ ".gbt"
     let fninp  = if null ifn then "" else "examples/" ++ ifn ++ ".gbt"
     s <- readFile fnorig
     e <- parseGobstones s 
           `onError` \msg -> 
              error (babel "No puedo entender el programa!\n\n"
                           "Cannot parse the program!\n\n"
                     ++ msg
                    )
     putStr "=========================\n"
     putStr (babel "= El programa Gobstones =\n"
                   "= The Gobstones program =\n")
     putStr "=========================\n"
     putStrLn (ppGobstones e)
     -- putStr "======================\n"
     -- putStr (babel "= El tablero inicial ="
     --               "= The initial board  =\n")
     -- putStr "======================\n"
     (posX, posY, board) <- initialBoard fninp
     let initialGState = iniGState posX posY board
     -- putStr (show initialGState)
     -- putStr "\n"
     putStr "================\n"
     putStr (babel "= El resultado =\n"
                   "= The result   =\n")
     putStr "================\n"
     (_, s) <- ErrSM.runST initialGState (interpGobstones e) 
               `onError` error
     writeTablero fnout s
     showTablero waitThisWhile s
