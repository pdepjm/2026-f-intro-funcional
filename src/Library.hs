module Library where
import PdePreludat

doble :: Number -> Number
doble numero = numero + numero

esMayorDeEdad :: Number -> Bool
esMayorDeEdad edad = edad > 18

suma :: Number -> Number -> Number
suma y x = x + y

sumaDeLaLongitud :: String -> Number -> Number
sumaDeLaLongitud palabra numero = length palabra + numero


-- Saber si un numero es copado, 
-- lo cual ocurre si es mayor a 20, o si es par.
esNumeroCopado :: Number -> Bool
esNumeroCopado numero = numero > 20 || even numero


esNumeroSuperCopado :: Number -> Bool
esNumeroSuperCopado numero = numero > 100 && esNumeroCopado numero 



-- Funciones a trozos = Guardas

costoDeEntrada :: Number -> Number
costoDeEntrada edad
    | edad > 18 = edad * 3 -- El chirimbolo " | " se llama "pipe".
    | otherwise = 5


-- Si la hora esta entre las 13 y las 17, el valor es de 0.6
descuentoSegunHora :: Number -> Number
descuentoSegunHora hora
    | hora < 10 = 0.1
    | hora > 13 && hora < 17 = 0.6
    | hora > 18 = 0
    | otherwise = 0.5


tieneMuchaPlata :: Number -> Bool
tieneMuchaPlata plata = plata > 100

-- No hacer esto!!!!!!! aaaa. Lo llamamos "miedo al booleano"
tieneMuchaPlata2 :: Number -> Bool
tieneMuchaPlata2 plata 
    | plata > 100 = True
    | otherwise = False



nivelDeRareza :: String -> Number
nivelDeRareza "Tom" = 900 -- Pattern Matching
nivelDeRareza nombre = length nombre * 2