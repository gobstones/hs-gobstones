-- SemGobstonesEnvs.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: SemGobstonesEnvs.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
    Reimplement as mappings!
-}
module SemGobstonesEnvs where

import List

import Babel(babel)
import ErrorMonad(Error)
import ErrStateMonad
import SourceLang

type Name = String

----------------------------
-- Basic operations on environment components

-- Association funtions name -> value
type EnvF a = Name -> Error a

emptyEnvF :: EnvF a
emptyEnvF = \x -> notInitialized x

notInitialized x = fail (babel ("'" ++ x ++ "' sin inicializar!") 
                               ("'" ++ x ++ "' without initialization!"))

mkEnvF :: [Name] -> [a] -> EnvF a
mkEnvF []     []     = emptyEnvF
mkEnvF (x:xs) (v:vs) =
   let envf = mkEnvF xs vs
    in envf `seq`
       \y -> if x==y then return v else envf y

extendEnvF env x v y = if x==y then return v else env y
shrinkEnvF env x y = if x==y then notInitialized x else env y

-- Operations over domains
addDom :: Name -> [Name] -> [Name]
addDom x []           = [x]
addDom x (dom@(y:ys)) = if x==y then dom else y : addDom x ys

-- Basic operations over environments
data Env a  = Env [Name] (EnvF a) [Name]

type VbleEnv = Env GValue
type ProcEnv = Env ([VbleName], GBlock)
type FuncEnv = Env ([VbleName], GBlock, [GExp])

inDom :: Name -> Env a -> Bool
inDom x (Env dom _   _)  = x `elem` dom

get :: Name -> Env a -> Error a
get x   (Env _   env _)  = env x

putRO :: Name -> a -> Env a -> Error (Env a)
putRO x v (Env dom env ro) = return (Env (addDom x dom) 
                                         (extendEnvF env x v)
                                         (addDom x ro))

put :: Name -> a -> Env a -> Error (Env a)
put x v (Env dom env ro) = if x `elem` ro
                            then fail (babel ("'" ++ x ++ "' no se puede asignar!") 
                                             ("'" ++ x ++ "' cannot be assigned!"))
                            else return (Env (addDom x dom) 
                                             (extendEnvF env x v) ro)

forcePut :: Name -> a -> Env a -> Env a
forcePut x v (Env dom env ro) = Env (addDom x dom) 
                                    (extendEnvF env x v) ro

unput :: Name -> Env a -> Error (Env a)
unput x (Env dom env ro) = return (Env (dom\\[x]) 
                                       (shrinkEnvF env x)
                                       (ro\\[x]))

emptyEnv :: Env a
emptyEnv = Env [] emptyEnvF []

readonlyEnv :: [Name] -> [a] -> Env a
readonlyEnv xs vs = Env xs (mkEnvF xs vs) xs

defs2envs :: [ GMacro ] -> (ProcEnv, FuncEnv)
defs2envs [] = (emptyEnv, emptyEnv)
defs2envs (Proc pn vs cs : defs) =
   let (penv, fenv) = defs2envs defs 
       newpenv      = forcePut pn (vs,cs) penv
    in (newpenv, fenv)
defs2envs (Func fn vs cs rs : defs) =
   let (penv, fenv) = defs2envs defs 
       newfenv      = forcePut fn (vs,cs,rs) fenv
    in (penv, newfenv)

