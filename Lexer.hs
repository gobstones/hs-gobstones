-- Lexer.hs v2.12 08/08/2011 by Fidel and Eduardo 
--     (Fidel is Pablo E. Martínez López, fidel@unq.edu.ar)
--     (Eduardo is Eduardo Bonelli, ebonelli@unq.edu.ar)
-- Original: Lexer.hs v2.12 08/08/2011 by Fidel and Eduardo 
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
module Lexer 
 ( Token(..)   -- A type to classify tokens
 , Tokenized, TokenList -- Type synonyms
 , string      -- Given a list of tokens, succeeds iff that 
               --   list is the initial segment
 , word        -- Parses a sequence of letters and digits beginning 
               --   with a letter
 , number      -- Parses a sequence of digits
 , as          -- Invokes the argument parser, and changes the result 
               --   adding symbol information
 , strip       -- Filters all the tokens of a given kind
 , kind        -- Succeeds iff the first token is of a given kind
 , lit         -- Succeeds iff the first token is a given symbol of 
               --   kind Symbol (tokenized input)
 , anyLitOf    -- Succeeds iff the first token is one of the given symbols
 , key         -- Strips the Symbol off the lit
 , skipto      -- Parses until a given parser succeeds
 , lexer       -- A simple lexical analyser for programming languages
 )
 where

import Char
import Position
import BasicParser
import ErrorMonad(Error)

infix  4 `as`

type Tokenized a = (a,Token)
type TokenList s = PosList (Tokenized s)

-- Combinators for lexical analysis
string :: (Eq t, Show t) => [t] -> Parser t [t]
string s = foldr (<:>) (return []) (map literal s)

word, number :: Parser Char String
word = satisfy isAlpha <:> many (satisfy isIdChar)
number = some (satisfy isDigit)

isIdChar c = isAlphaNum c || c `elem` "_'"

-- Combinators for a separate lexical analyser
as :: Parser t a -> sym -> Parser t (Position, (a,sym))
parser `as` t = binM (\p v -> (p, (v,t))) position parser
              
data Token = Symbol | Ident | Numeral | StrConst    | WhiteSpace | Other String | Junk String
             deriving (Eq,Show)

strip :: Eq tok => tok -> [(pos, (a, tok))] -> [(pos, (a, tok))]
strip t' = filter (\(_,(_,t)) -> t/=t')

kind :: (Eq tok, Show tok) => tok -> Parser (a,tok) a
kind t = do (v,t') <- token `withError` (show t ++ " expected!")
            if t==t' 
             then return v 
             else fail (show t ++ " expected!")
             
lit :: (Eq t, Show t) => t -> Parser (t,Token) (t,Token)        
lit s = literal (s,Symbol)

anyLitOf ls = anyOf lit ls `orelse` fail ("Any of " ++ show ls ++ " expected!")

key :: (Eq t, Show t) => t -> Parser (t,Token) t        
key s = return fst $> lit s

skipto :: Parser t a -> Parser t a
skipto p = p `orelse` (return id <* token $> skipto p)

lexer :: [String]           -> [String]                 -> 
         Parser Char String -> (String -> Maybe String)
          -> String -> Error (TokenList String)
lexer symbols keywords comment procIdents = 
   fmap (strip WhiteSpace)                                     .  
   parse (many (lextoken symbols keywords comment procIdents)) . 
   addPositions

lextoken :: [String]           -> [String]                -> 
            Parser Char String -> (String -> Maybe String)
             -> Parser Char (Position,(String,Token))
lextoken symbols keywords comment procIdents = 
  do pos <- position
     (_,t) <- auxlextoken symbols keywords comment procIdents 
     return (pos,t)

auxlextoken symbols keywords comment procIdents = 
       number `as` Numeral
        `orelse`
       (some (satisfy isSpace)) `as` WhiteSpace
        `orelse`
       comment `as` WhiteSpace
        `orelse`
       (anyOf string symbols) `as` Symbol
        `orelse`
       (word >>= \w->
        if (w `elem` keywords) 
         then return w `as` Symbol
         else case procIdents w of
               Just s  -> return w `as` (Other s)
               Nothing -> return w `as` Ident
       )
        `orelse`
       ((return id 
         <* literal '"' 
-- BEGIN: by Fidel
         -- $> many (satisfy (/='"')) <* literal '"') `as` StrConst
         $> uptoStringEnd ) `as` StrConst)
       -- `orelse`
       -- (token >>= \c -> return [c] `as` Junk [c]) 


uptoStringEnd = 
    (do tok <- token
        if (tok=='"')
         then return ""
         else if (tok/='\\')
               then do strcont <- uptoStringEnd
                       return (tok:strcont)
               else do tok2 <- token
                       strcont <- uptoStringEnd
                       addCharesc tok2 strcont
    )

addCharesc 'a'  str = return ('\a' : str)
addCharesc 'b'  str = return ('\b' : str)
addCharesc 'f'  str = return ('\f' : str)
addCharesc 'n'  str = return ('\n' : str)
addCharesc 'r'  str = return ('\r' : str)
addCharesc 't'  str = return ('\t' : str)
addCharesc 'v'  str = return ('\v' : str)
addCharesc '\\' str = return ('\\' : str)
addCharesc '"'  str = return ('"' : str)
addCharesc '\'' str = return ('\'' : str)
addCharesc c    str = error ("No se puede escapar " ++ show c ++ "!")
-- END: by Fidel
