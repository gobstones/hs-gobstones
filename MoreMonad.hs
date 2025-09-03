-- MoreMonad.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: MoreMonad.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
--
-- This module was (mainly) part of Parselib3, by John Hughes
--
module MoreMonad
 ( --module Monad
   using, (<@)                   -- the flipped version of fmap
 , binM                          -- lifting of a given binary operation
 , anyOf                         -- a multiple orelse
 , ($>)                          -- lifting of functional application to monad M
 , ($>>)                         -- flip (>>=)
 , doM, (<*), (*>), pairM, (<*>) -- pairing and selection of one component
 , consM, (<:>)                  -- lifting of list operations to monad M
 , replicateM                    -- lifting of replicate
 , MonadOption(..)               -- option
 , many, some                    -- repetition
 , lassoc, strictlassoc
 , rassoc, noassoc               -- For binary operations
 , sepBy                         -- for lists
 , liftM, liftM2, liftM3, liftM4
 , partialLiftM, partialLiftM2
 )
 where

import Monad
import MyPrelude(strictfoldl)

-- ------------------------------------------------
-- Lifting of pure partial operations
--   * checkOp fails if precondition of Op is not met
--   * performOp performs the operation Op over the values calculated
partialLiftM :: Monad m => (a -> m ())
                -> (a -> b) -> m a -> m b
partialLiftM checkOp performOp m1 =
    do v1 <- m1
       checkOp v1 
       let v = performOp v1
       return v

partialLiftM2 :: Monad m => (a -> b -> m ()) 
                 -> (a -> b -> c) -> m a -> m b -> m c
partialLiftM2 checkOp performOp m1 m2 =
    do v1 <- m1
       v2 <- m2
       checkOp v1 v2
       let v = performOp v1 v2
       return v

-------------
-- Operations useful in any monad
-------------

infixl 8 $>>, $>, <*, `doM`, *>
infixr 6 <:>, `consM`, <*>, `pairM`

fmb $>> ma = do a <- ma; fmb a

anyOf :: MonadPlus m => (a -> m b) -> [a] -> m b
anyOf f = foldr mplus mzero . map f

using, (<@) :: Monad m => m a -> (a -> b) -> m b
using m f = liftM f m
(<@) = using

binM :: Monad m => (a -> b -> c) -> m a -> m b -> m c
binM = liftM2

($>) :: Monad m => m (a->b) -> m a -> m b
($>) = ap

doM, (<*) :: Monad m => m a -> m b -> m a
doM = binM const
(<*) = doM

(*>) :: Monad m => m a -> m b -> m b
(*>) = (>>)

pairM, (<*>) :: Monad m => m a -> m b -> m (a,b)
pairM = binM (\x y -> (x,y))
(<*>) = pairM

replicateM 0 m = return []
replicateM n m = do a  <- m
                    as <- replicateM (n-1) m
                    return (a:as)

consM, (<:>) :: Monad m => m a -> m [a] -> m [a]
consM = binM (:)
(<:>) = consM

-------------
-- A new kind of alternative, and some functions depending on it
-------------
class MonadPlus m => MonadOption m where
  option :: m a -> a -> m a 
  
  option m a = m `mplus` return a
  
many, some :: MonadOption m => m a -> m [a]  
many p = some p `option` []
some p = p <:> many p

-- This parser is not recursive due to left-recursion
lassoc, strictlassoc :: MonadOption m => m (a->a->a) -> m a -> m a 
lassoc op e = do v <- e
                 opws <- many (op <*> e)
                 return (foldl (\u (oper,w)->u `oper` w) v opws)
strictlassoc op e = do v <- e
                       opws <- many (op <*> e)
                       return (strictfoldl (\u (oper,w) -> u `oper` w) v opws)

                 
rassoc :: MonadOption m => m (a->a->a) -> m a -> m a 
rassoc op e = do v <- e
                 (op $> return v $> rassoc op e) `option` v
              
noassoc :: MonadOption m => m (a->a->a) -> m a -> m a 
noassoc op e = do v <- e
                  (op $> return v $> e) `option` v

sepBy :: MonadOption m => m a -> m b -> m [a]               
p `sepBy` s = (consM p (many (return id <* s $> p))) `option` []

