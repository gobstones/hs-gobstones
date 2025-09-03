-- ErrorMonad.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: ErrorMonad.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
module ErrorMonad         -- Parser is a superset of Error
  ( ErrorMonad(..) 
        -- onError               -- Main, SemGobstonesMonad, Board
        -- combineErrors         -- BasicParser
  , Error(..)             -- BasicParser (extensive pattern matching)
                          -- ErrStateMonad (monad ops)
                          -- Lexer (from parsing)
                          -- SemGobstonesEnv(monad ops)
  )
 where

import Control.Monad(MonadPlus)

{-
-- -----------------------
-- The error monad.
-- -----------------------
-- Provides
--   * success, a synonim for return
--   * raise, to signal a recoverable error
--   * combineErrors, to combine two errors into one
--   * value, a partial function to extract success value
--   * foldError, to process an error generically
--   * onError, to work with errors inside a monad
     -- In monad m, you wrote
     --    do someComputationIn_m
     --       successValue <- anErrorValue `onError` \msg -> handlerIn_m msg
     --       moreComputationIn_m successValue
-- Minimal implementation (raise, combineErrors, foldError)
-}
class (MonadPlus em) => ErrorMonad em where
  success :: a -> em a
  raise :: String -> em a
  combineErrors :: em a -> em a -> em a
  
  foldError :: em a -> (String -> b) -> (a -> b) -> b
  value :: em a -> a
  
  onError       :: Monad m => em a -> (String -> m a) -> m a

  success = return
  value   errval   = foldError errval error id
  onError errval f = foldError errval f return

-- -- ---------------------------------
-- -- Maybes are errors
-- instance ErrorMonad Maybe where
  -- raise _ = mzero
  -- foldError Nothing err _ = err "Nothing"
  -- foldError (Just a) _ f = f a

  -- combineErrors Nothing     _   = Nothing
  -- combineErrors (Success _) err = err

-- -------------------------------------
-- A particular type for errors
--    * fail is not recoverable with mplus
--    * raise is a verbose mzero
--    * raised errors can accumulate with combineErrors
data Error a = FatalError String | Error String | Success a 
               deriving (Eq, Show, Read)

instance Functor Error where
   fmap f (Success a)    = Success (f a)
   fmap _ (Error e)      = Error e
   fmap _ (FatalError e) = FatalError e

instance Monad Error where 
   (Success x)    >>= k   = k x
   (Error e)      >>= _   = Error e
   (FatalError e) >>= _   = FatalError e
   return                 = Success
   fail s                 = FatalError s

instance MonadPlus Error where
   mzero                     = Error ""
   (FatalError e) `mplus` _  = FatalError e
   (Error _)      `mplus` ys = ys
   xs             `mplus` _  = xs

instance ErrorMonad Error where
  raise msg = Error msg

  foldError (Error e)      err _ = err e
  foldError (FatalError e) err _ = err e
  foldError (Success a)    _   f = f a

  combineErrors (Error msg)         (Error msg1) = Error (msg ++ " or " ++ msg1)
  combineErrors (Error msg)         _            = Error msg
  combineErrors emsg@(FatalError _) _            = emsg
  combineErrors (Success _)         emsg         = emsg

