-- Position.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: Position.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
-- Developer: John Hughes <rjmh@chalmers.se>, 1997
-- Developer : Fidel <fidel@unq.edu.ar >, 1999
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
-- This module was (mainly) part of Parselib3, by John Hughes
--
-- I want to consider the way Niklas Rojemo adds positions (toghether with the lexer...)
module Position
  (Position(..)     -- Type to indicate the positions in a file
  , PosList         -- List of elements with positions
  , addPositions    -- Adds positions to a string
  , displayPos      -- Displays the positions in format suitable for reporting errors
  , column          -- Extract the column of a given position
  , pos             -- Extract the position of the next token in a PosList
  )
  where

-------------
-- Positions
-------------
data Position = NoPos                 -- there is no information
              | Pos Int Int String    -- indicates a position within a file
              | EndofFile             -- indicates the end of the file
              deriving (Eq,Ord,Show)

type PosList t = [(Position, t)]
        
-- Adds positional information to every character in a string
--   (behaves lazily, so the addition is made only if neccesary)
addPositions :: String -> PosList Char
addPositions xs = [(Pos i j l,c) 
                  | (l,i) <- zip (lines xs) [1..],
                    let l' = tabs 0 l,
                    (c,j) <- zip (l'++"\n") [1..length l'+1]
                  ]
                  
   -- take the opportunity to force l
tabs k [] = []
tabs k ('\t':cs) | k`mod`8==7 = ' ':tabs(k+1) cs
                 | otherwise  = ' ':tabs(k+1) ('\t':cs)
tabs k (c:cs) = c:tabs(k+1)cs
        
-- Displays a position in human readable form
displayPos :: Position -> String
displayPos EndofFile = "end of file\n"
displayPos (Pos i j l) =
    "line "++show i++":\n"++                                   -- indicates the line;
    l++"\n"++                                                  -- shows the line;
    [if c=='\t' then '\t' else ' ' | c<-take (j-1) l]++"^\n"   -- mark the column with ^.
displayPos NoPos = "unknown position\n"

-- Projects the column in a given position (NoPos has no column)
column :: Position -> Int
column (Pos _ j _) = j
column EndofFile = 0

-- Extracts the current position of a token-list
pos :: PosList t -> Position
pos [] = EndofFile
pos ((p,_):_) = p

