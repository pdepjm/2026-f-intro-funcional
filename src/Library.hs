module Library where
import PdePreludat

doble :: Number -> Number
doble nro = nro * 2

suma :: Number -> Number -> Number
suma nro1 nro2 = nro1 + nro2

longitud :: String -> Number
longitud palabra = length palabra

esGrande :: Number -> Bool
esGrande numero = numero > 10

esCopado :: Number -> Bool
esCopado numero = even numero || esGrande numero

esBuenisimo :: Number -> Bool
esBuenisimo numero = numero < 100 && esCopado numero


--GUARDAS
costoDeEntrada :: Number -> Number
costoDeEntrada edad | edad >= 18 = edad * 3
                    | edad < 6 = 90
                    | otherwise = 5

{-
Dada una hora a la que se realiza una compra, quiero conocer el porcentaje de descuento que me realizan.
Hasta las 10 hay descuento de 10%
Después de las 18 no hay descuento (es 0%)
En cualquier otra hora, el descuento es de 5%
-}

descuento :: Number -> Number
descuento hora | hora < 10 = 10
               | hora > 18 = 0
               | otherwise = 5

tieneMuchaPlata :: Number -> Bool
tieneMuchaPlata plata = plata > 100

-- No hacer esto!!!!!!! aaaa. Lo llamamos "miedo al booleano"
tieneMuchaPlata2 :: Number -> Bool
tieneMuchaPlata2 plata 
    | plata > 100 = True
    | otherwise = False

{-
Dado una palabra, calcular su nivel de rareza, que es el doble de su longitud. 
En particular, el nivel de rareza del nombre “Tom” es 900 :)
-}

{-
rarezaDe :: String -> Number
rarezaDe nombre | nombre == "Tom" = 900
                | otherwise = doble (longitud nombre)
-}


--Pattern Matching 
rareza2De :: String -> Number -> Number
rareza2De "Tom" 6 = 900
rareza2De "Diana" _ = 9999
rareza2De nombre edad = doble (longitud nombre) + edad