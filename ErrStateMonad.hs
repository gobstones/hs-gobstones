-- ErrStateMonad.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: ErrStateMonad.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
module ErrStateMonad where

import Control.Monad(MonadPlus(..))
import ErrorMonad(ErrorMonad, Error)

---------------------------------
-- ErrStateTrans Monad
--type ErrStateTrans s a = GenErrStateTrans Error s a
newtype GenErrStateTrans em s a = EST (s -> em (a, s))

unEST (EST f) = f
runST state (EST f) = f state

instance ErrorMonad em => Monad (GenErrStateTrans em s) where
    -- (>>=) :: StateTrans s a -> (a -> StateTrans s b) -> StateTrans s b
    m >>= k  =  EST( \s0 -> do (a, s1) <- unEST m s0
                               unEST (k a) s1
                   )

    -- return :: a -> StateTrans s a
    return a = EST( \s -> return (a, s) )
    fail msg = EST( \s -> fail msg )

instance ErrorMonad em => MonadPlus (GenErrStateTrans em s) where
    mzero = EST ( \s -> mzero)
    (EST f) `mplus` (EST g) = EST (\s -> f s `mplus` g s)

-- Primitives of a state monad
peek f = EST (\s -> return (f s, s))
poke f = EST (\s -> return ((), f s))

