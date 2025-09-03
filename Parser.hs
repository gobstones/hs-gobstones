-- Parser.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: Parser.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
module Parser(
     module BasicParser, module MyPrelude, 
     module ErrorMonad, module Lexer, module Position
   ) 
 where

import BasicParser
import MyPrelude
import ErrorMonad
import Lexer
import Position
