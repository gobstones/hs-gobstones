module Main where

import ParserM
import SourceLang
import SourceLangPrint

welcomeStr = concat
             [
              " GGGG  OOO  BBBB   SSSS TTTTT  OOO  N   N EEEEE  SSSS    222       1    1     \n"
             ,"G     O   O B   B S       T   O   O NN  N E     S       2   2     11   11     \n"
             ,"G GGG O   O BBBB   SSS    T   O   O N N N EEEE   SSS      22       1    1     \n"
             ,"G   G O   O B   B     S   T   O   O N  NN E         S    2    ..   1    1     \n"
             ," GGGG  OOO  BBBB  SSSS    T    OOO  N   N EEEEE SSSS    22222 ..  111  111    \n"
             ,"\n"
             ,"Gobstones 2.11\n"
             ,"by Fidel y Eduardo, marzo 2010\n\n"
             ]

main = do putStrLn welcomeStr
          putStrLn "Para ejecutar un programa Gobstones existen las siguientes variantes:"
          putStrLn "   'ejecutar \"programa\"': ejecuta el programa Gobstones del archivo programa.gbs en un tablero aleatorio"
          putStrLn "   'ejecutarA \"programa\" \"tableroSalida\"': ejecuta el programa y graba el tablero resultante en tableroSalida.gbt"
          putStrLn "   'ejecutarEn \"programa\" \"tableroEntrada\"': ejecuta el programa en el tablero dado por tableroEntrada.gbt"
          putStrLn "   'ejecutarEnA \"programa\" \"tableroEntrada\" \"tableroSalida\"': combina las opciones anteriores"
          putStrLn "Los archivos de programa, con extension .gbs, se ubican en el directorio 'examples'."
          putStrLn "Los archivos de tablero, con extension .gbt, se ubican en el directorio 'examples' y se sobreescriben al grabarlos, si ya existen."

ejl           = do parseNprint "l" "" ""

ejbn           = do parseNprint "batallaNaval" "" ""

ejecutar fn     = do parseNprint fn "" ""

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
     s   <- readFile fnorig
     case parse s 1 of
		ParseOk e -> putStr (ppGobstones e)
		ParseFail s -> putStr s 
     
