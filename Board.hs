-- Board.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: Board.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
module Board where

import Char(toLower)
import List(intersperse, genericLength, genericDrop, genericTake)
import Random(randomR, getStdRandom)

import ErrorMonad(Error, onError)
import Parser( TokenList, Parser, Tokenized, eof, parse, key, Token(..)
             , kind, lassoc, lexer, orelse, (<*), string, skipto, literal
             , many, ($>)
             )
import Babel
import SourceLang
import SemGobstonesMonad

msgWrongLinesInGBT = babel "Incorrecta cantidad de lineas en archivo .gbt"
                           "Wrong number of lines in .gbt file"
msgWrongColsInGBT = babel "Incorrecta cantidad de columnas en archivo .gbt"
                          "Wrong number of columns in .gbt file"
msgNoParseGBT = babel "No puedo entender el archivo de tablero!\n\n"
                      "Cannot parse the board file!\n\n"

-- -------------------------------------
--  Board's internal representation 
-- -------------------------------------
emptyBoardList = []

list2board :: [(Pos,Celda)] -> Tablero
list2board bs = \(x,y) -> case lookup (x,y) bs of
                            Nothing   -> (0,0,0,0)
                            Just cell -> cell

alterar :: Pos -> Celda -> [(Pos,Celda)] -> [(Pos,Celda)]
alterar _     (0,0,0,0)  bs                = bs
alterar (c,f) ncell      []                = [((c,f),ncell)]
alterar (c,f) ncell      (((x,y),cell):bs) =
  if (c,f) == (x,y)
   then ((x,y),juntar ncell cell) : bs
   else ((x,y),cell) : alterar (c,f) ncell bs

juntar :: Celda -> Celda -> Celda
juntar (v1,a1,r1,n1) (v2,a2,r2,n2) = (v1+v2,a1+a2,r1+r2,n1+n2)

--------------------------------------------------------------
-- Reads or generates an initial board
--------------------------------------------------------------
initialBoard :: String -> IO (Integer,Integer,Tablero)
initialBoard "" = 
  do posX <- getStdRandom (randomR (0,ncValue-1))
     posY <- getStdRandom (randomR (0,nfValue-1))
     board <- genRandomBoard
     return (posX, posY, board)
initialBoard ifn = readTablero ifn 

genRandomBoard :: IO Tablero
genRandomBoard = 

  do nonemptycells <- getStdRandom (randomR (0,ncValue*nfValue))
     bs <- genRandomBoardCells nonemptycells emptyBoardList
     return (list2board bs)

genRandomBoardCells 0  bs = return bs
genRandomBoardCells nc bs =
  do bs'  <- genRandomBoardCells (nc-1) bs
     posX <- getStdRandom (randomR (0,ncValue-1))
     posY <- getStdRandom (randomR (0,nfValue-1))
     nVerde <- getStdRandom (randomR (0,999))
     nRojo  <- getStdRandom (randomR (0,999))
     nAzul  <- getStdRandom (randomR (0,999))
     nNegro <- getStdRandom (randomR (0,999))
     return (alterar (posX,posY) (ponerC (sesgar nVerde) Verde $
                                  ponerC (sesgar nRojo)  Rojo  $
                                  ponerC (sesgar nAzul)  Azul  $
                                  ponerC (sesgar nNegro) Negro (0,0,0,0)) bs')

sesgar n = if       n < 650
            then 0
            else if n < 800
            then 1
            else if n < 900
            then 2
            else if n < 950
            then 3
            else if n < 970
            then 4
            else n-970+4

-- [(650,0) -- 65% generates 0
-- ,(800,1) -- 15% generates 1
-- ,(900,2) -- 10% generates 2
-- ,(950,3) --  5% generates 3
-- ,(970,4) --  2% generates 4
            --  3% generates in between 5 and 30
-- ]

--------------------------------------------------------------
-- Reads a Gobstones board from a file
--------------------------------------------------------------
readTablero :: String -> IO (Integer,Integer,Tablero)
readTablero fn =
  do boardStr <- readFile fn
     bstrs <- parseStringList boardStr
                `onError` \e -> error (msgNoParseGBT ++ e)
     posX <- getStdRandom (randomR (0,ncValue-1))
     posY <- getStdRandom (randomR (0,nfValue-1))
     strs2board bstrs posX posY

strs2board bstrs posX posY = 
  if length bstrs >= 2
   then strs2nextRow (tail (reverse (tail bstrs))) posX posY emptyBoardList 0
   else readerror msgWrongLinesInGBT

strs2nextRow [_]                x y b _   = return (x,y,list2board b)
strs2nextRow (_:l1:l2:l3:bstrs) x y b fth =
  do (x1,y1,b1) <- str2cells l1 fth x y b
     (x2,y2,b2) <- str2cells l2 fth x1 y1 b1
     (x3,y3,b3) <- str2cells l3 fth x2 y2 b2
     strs2nextRow bstrs x3 y3 b3 (fth+1)
strs2nextRow _                  _ _ _ _   = readerror msgWrongLinesInGBT

str2cells (_:_:_:_:_:line) fth x y b = str2nextCell line fth 0 x y b
    --    "    |"   or 
    --    "  n |"   or
    --    "    X"   or
    --    "  n X"
str2cells _                _   _ _ _ = readerror msgWrongColsInGBT

str2nextCell [_,_,_]                              _   _   cx cy b = return (cx,cy,b)
    --       "   "   or
    --       " n "
str2nextCell (c1:c2:c3:c4:c5:c6:c7:c8:c9:hs:line) fth cth cx cy b =
    --        "         |"    or
    --        "         X" 
    do b' <- considerar cth fth [c1,c2,c3,c4,c5,c6,c7,c8,c9] b
       let (cx',cy') = if hs == 'X' then (cth,fth) else (cx,cy)
                                      -- It reads the X on the right
       str2nextCell line fth (cth+1) cx' cy' b'
str2nextCell xs         _  _   _  _  _ = readerror msgWrongColsInGBT

considerar cth fth xs b =
     do cns <- parseCellLine xs
                 `onError` \e -> error (msgNoParseGBT ++ e)
        let stones = foldr (uncurry agregar) (0,0,0,0) cns
        return (alterar (cth,fth) stones b)

agregar 0 _     c = c
agregar n color c = ponerC n color c

--------------------------------------------------------------
-- Writes a Gobstones board on a file
--------------------------------------------------------------
addLine line ""  = show line ++ "\n"
addLine line str = show line ++ ",\n" ++ str
printList xs = "[\n" ++ foldr addLine "" xs ++ "]"

writeTablero filename gstate =
   let (cx,cy,t,nfil,ncol,_) = extractTablero gstate
   in if null filename
        then return ()
        else writeFile filename (printList (tableroLines cx cy t ncol nfil))
    
------------------------------------------------------------------
-- Muestra un estado de Gobstones como un string
------------------------------------------------------------------
instance Show StGobstones where
  show gstate = let (cx,cy,t,ncol,nfil,rvals) = extractTablero gstate
                    tls = stateLines cx cy t ncol nfil rvals
                 in concat tls

extractTablero gstate = let (cx,cy) = currPos gstate
                            t       = tablero gstate
                            nfil    = nFilas  gstate
                            ncol    = nCols   gstate
                            rvals   = retVals gstate
                         in (cx, cy, t, ncol, nfil, rvals)

showTablero wait gstate = let (cx,cy,t,ncol,nfil,rvals) = extractTablero gstate
                              tls = stateLines cx cy t ncol nfil rvals
                           in do showTableroLines wait tls

--showTableroLines wait ls = putStr (concat (intersperse "\n" ls))
showTableroLines wait [] = return ()
showTableroLines wait ls = let (ls1,ls2) = splitAt 4 ls
                               l = concat (intersperse "\n" ls1)
                            in showTableroLine wait l ls2
showTableroLines wait (l:ls) = showTableroLine wait l ls

showTableroLine wait l ls = do --putStr l; getLine
                               putStrLn l
                               x <- return (hacerHuevo (fibonacci wait))
                               if x == 1 then showTableroLines wait ls else showTableroLines wait ls

hacerHuevo 0 = 1
hacerHuevo _ = 1

fibonacci 0 = 1
fibonacci 1 = 1
fibonacci n = fibonacci (n-1) + fibonacci (n-2)

stateLines cx cy t ncol nfil vbles = 
      variablesLines vbles  
   ++ tableroLines cx cy t ncol nfil

tableroLines cx cy t ncol nfil  = 
      [ babel "\nTablero" "\nBoard" ] 
   ++ tablero2drawing cx cy t ncol nfil

variablesLines [] = []
variablesLines vbles = 
      [ babel "Valores de retorno" "Return values"]
   ++ map (\(x,val) -> x ++ " -> " ++ showValue val ++ "") vbles

--------------------------------------------------------------
-- It shows a board as a string to be printed
--------------------------------------------------------------
tablero2drawing cx cy t ncol nfil = 
  let ponerCasillas = 
        [ 
          let celda = t (x,y)
              nVerde = cantidadC Verde celda
              nAzul  = cantidadC Azul  celda
              nRojo  = cantidadC Rojo  celda
              nNegro = cantidadC Negro celda
           in   setCantColor nVerde Verde y x
              . setCantColor nAzul  Azul  y x
              . setCantColor nRojo  Rojo  y x
              . setCantColor nNegro Negro y x
        | x <- [0..ncol-1], y <- [0..nfil-1] 
        ]
      strBoard = foldr ($) tableroDraw ponerCasillas
    in setCabezal cy cx strBoard

tableroDraw =
 [  "         0         1         2         3         4         5         6         7         8        "  --     
  , "    +---------+---------+---------+---------+---------+---------+---------+---------+---------+   "  --     
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 02 8
  , "  8 |         |         |         |         |         |         |         |         |         | 8 "  -- 03 8
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 04 8
  , "    +---------+---------+---------+---------+---------+---------+---------+---------+---------+   "  --     
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 06 7
  , "  7 |         |         |         |         |         |         |         |         |         | 7 "  -- 07 7
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 08 7
  , "    +---------+---------+---------+---------+---------+---------+---------+---------+---------+   "  --     
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 10 6
  , "  6 |         |         |         |         |         |         |         |         |         | 6 "  -- 11 6
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 12 6
  , "    +---------+---------+---------+---------+---------+---------+---------+---------+---------+   "  --     
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 14 5
  , "  5 |         |         |         |         |         |         |         |         |         | 5 "  -- 15 5
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 16 5
  , "    +---------+---------+---------+---------+---------+---------+---------+---------+---------+   "  --     
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 18 4
  , "  4 |         |         |         |         |         |         |         |         |         | 4 "  -- 19 4
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 20 4
  , "    +---------+---------+---------+---------+---------+---------+---------+---------+---------+   "  --     
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 22 3
  , "  3 |         |         |         |         |         |         |         |         |         | 3 "  -- 23 3
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 24 3
  , "    +---------+---------+---------+---------+---------+---------+---------+---------+---------+   "  --     
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 26 2
  , "  2 |         |         |         |         |         |         |         |         |         | 2 "  -- 27 2
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 28 2
  , "    +---------+---------+---------+---------+---------+---------+---------+---------+---------+   "  --     
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 30 1
  , "  1 |         |         |         |         |         |         |         |         |         | 1 "  -- 31 1
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 32 1
  , "    +---------+---------+---------+---------+---------+---------+---------+---------+---------+   "  --     
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 34 0
  , "  0 |         |         |         |         |         |         |         |         |         | 0 "  -- 35 0
  , "    |         |         |         |         |         |         |         |         |         |   "  -- 36 0
  , "    +---------+---------+---------+---------+---------+---------+---------+---------+---------+   "  --     
  , "         0         1         2         3         4         5         6         7         8        "  --     
   --          1111111111222222222233333333334444444444555555555566666666667777777777888888888899999          
 ] --01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234          

baseX fila    = 4*(nfValue - fila - 1)+1 
baseXColor color fila    = baseX fila + offsetV color + 1
baseY columna = 10*columna + 4 

baseYColor :: Color -> Integer -> Integer
baseYColor color columna = baseY columna - offsetH color + 8

offsetV Rojo  = 2
offsetV Verde = 2
offsetV Azul  = 0
offsetV Negro = 0

offsetH Rojo  = 0
offsetH Verde = 4
offsetH Azul  = 0
offsetH Negro = 4

setCabezal fila columna =
  let bX = baseX fila
      bY = baseY columna 
      cabezalH = sustituir (bY+1) "XXXXXXXXX"
      cabezalY1 = sustituir bY "X"
      cabezalY2 = sustituir (bY+10) "X"
   in reemplazar cabezalH bX        .
        reemplazar cabezalH (bX+4)  .
        reemplazar cabezalY1 (bX+1) .
        reemplazar cabezalY2 (bX+1) .
        reemplazar cabezalY1 (bX+2) .
        reemplazar cabezalY2 (bX+2) .
        reemplazar cabezalY1 (bX+3) .
        reemplazar cabezalY2 (bX+3)

setCantColor :: Integer -> Color -> Integer -> Integer -> [String] -> [String]
setCantColor 0 _ _ _ = id
setCantColor n color fila columna =
 let str = showEn 2 n ++ showColorLetter color
  in reemplazar (sustituir (baseYColor color columna - genericLength str + 1) str)
                (baseXColor color fila) 

reemplazar f 0 (x:xs) = f x : xs
reemplazar f n (x:xs) = x : reemplazar f (n-1) xs

sustituir :: Integer -> [a] -> [a] -> [a]
sustituir n ys xs = genericTake n xs ++ ys ++ genericDrop (genericLength ys + n) xs

showEn i n | n<=9   = spaces (i-1) ++ show n
showEn i n | n<=99  = spaces (i-2) ++ show n
showEn i n | n<=999 = spaces (i-3) ++ show n
showEn _ _ = showerror (babel "No se pueden colocar mas de 999 bolitas de\
                               \un mismo color en este tablero."
                              "Cannot put more than 999 stones of the same\
                               \color on this board.")

spaces i = [ ' ' | i <- [1..i]]

--------------------------------------------------------------
-- A small parser for a list of strings
--------------------------------------------------------------
parseStringList :: String -> Error [String]
parseStringList str = do lt <- basiclexer str
                         parse (do bstrs <- strList; eof; return bstrs) lt

strList = do key "["
             strs <- lassoc (do key ","; return (++)) (do str <- kind StrConst; return [str])
             key "]"
             return strs

basiclexer :: String -> Error (TokenList String)
basiclexer = lexer ["[","]",","] [] commentSL (const Nothing)

commentSL :: Parser Char String
commentSL = (string "--" <* skipto (literal '\n'))
             `orelse`
            (string "{-" <* skipto (string "-}"))
             `orelse`
            (string "//" <* skipto (literal '\n'))
             `orelse`
            (string "/*" <* skipto (string "*/"))

--------------------------------------------------------------
-- It parses the content of a cell
--------------------------------------------------------------
parseCellLine :: String -> Error [(Integer,Color)]
parseCellLine str = do lt <- linelexer str
                       parse (do ncs <- parseStones; eof; return ncs) lt

parseStones = many (do n <- parseNumber; c <- parseColor; return (n,c))

parseNumber :: Parser (Tokenized String) Integer
parseNumber = return read $> kind Numeral

parseColor = (do key nameLetterRojo; return Rojo)
             `orelse`
             (do key nameLetterAzul; return Azul)
             `orelse`
             (do key nameLetterVerde; return Verde)
             `orelse`
             (do key nameLetterNegro; return Negro)
             `orelse`
             (do key (map toLower nameLetterRojo); return Rojo)
             `orelse`
             (do key (map toLower nameLetterAzul); return Azul)
             `orelse`
             (do key (map toLower nameLetterVerde); return Verde)
             `orelse`
             (do key (map toLower nameLetterNegro); return Negro)

linelexer :: String -> Error (TokenList String)
linelexer = lexer letterColors [] commentCL (const Nothing)

letterColors = letterColorsUpper ++ map (map toLower) letterColorsUpper
letterColorsUpper = map showColorLetter [Azul .. Verde]

commentCL :: Parser Char String
commentCL = string " "
