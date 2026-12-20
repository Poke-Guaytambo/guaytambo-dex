# Guía de color

Documento de referencia para la paleta global del juego (`art/palettes/global.gpl`). Explica qué es cada color, para qué sirve y por qué se eligió. Complementa la sección 12 del documento de diseño.

**Total: 87 colores** en tres grupos: contaminación (31), restaurado (32) y desfile (24). Todos los valores de esta guía se tomaron del archivo `global.gpl` entregado, no de una estimación.

## 1. Cómo leer las fichas

Cada color se describe con tres sistemas de medida:

- **N.º:** posición del color dentro de `global.gpl` (de 1 a 87), para encontrarlo rápido en la paleta de LibreSprite.
- **HEX:** código hexadecimal de seis cifras (`#RRGGBB`), el formato de color más usado en CSS.
- **RGB:** cantidad de rojo, verde y azul (0 a 255). Es el espacio sRGB.
- **HSL:** *matiz* (H), *saturación* (S) y *luminosidad* (L). El matiz es un ángulo sobre el círculo cromático (por ejemplo, el verde sRGB está en 120°). El modelo HSL fue propuesto por Joblove y Greenberg en 1978 y hoy está definido en la especificación CSS Color del W3C [12].

Términos usados en esta guía:

| Término | Significado |
|---|---|
| Matiz | El «color» en sentido estricto: verde, rojo, azul, etc. |
| Saturación | Qué tan intenso o apagado es el color (0 % es gris, 100 % es color puro). |
| Luminosidad | Qué tan claro u oscuro es (0 % negro, 100 % blanco). |
| Rampa tonal | Serie de tonos del mismo color, de la sombra a la luz. |
| Contorno | Línea de 1 px que rodea cada sprite. |
| Acento | Color intenso que se usa en pocas zonas para atraer la vista. |
| Neutro | Color casi sin saturación: gris, blanco humo o beige muy suave. |

## 2. Lógica general de la paleta

El juego cuenta una transformación: una ciudad contaminada que el jugador restaura. La paleta se diseñó para que **esa transformación se vea sin necesidad de texto**. Para lograrlo, los tres grupos se separan sobre todo por su **saturación**, es decir, por cuánta «vida» tiene el color:

| Grupo | Colores | Saturación media | Luminosidad media | Qué comunica |
|---|---|---|---|---|
| Contaminación | 31 | 18 % | 39 % | Apagado, sucio, enfermo |
| Restaurado | 32 | 38 % | 55 % | Ciudad sana y natural |
| Desfile | 24 | 63 % | 41 % | Fiesta y celebración |

Los números salen de calcular el HSL de cada color del archivo `global.gpl`. La saturación crece de un grupo al siguiente, y esa progresión es el recurso visual central del juego.

Reglas derivadas de esa lógica:

1. Un objeto contaminado usa **solo** colores del grupo de contaminación.
2. Al limpiarlo, el objeto pasa a colores del grupo de restaurado, conservando su forma y su distribución de luces y sombras.
3. Los colores de desfile se reservan para el prólogo, los carros alegóricos y los elementos festivos. Pueden aparecer como acento sobre objetos restaurados, nunca sobre objetos contaminados.
4. Los grupos de contaminación y restaurado comparten familias de matiz (verdes, grises, tierras) a propósito: así el jugador reconoce el mismo objeto antes y después de limpiarlo.

## 3. Colores de contaminación

Grupo de colores apagados que representa el aire, el agua y las superficies degradadas después de la contaminación. Es el estado inicial de todos los sectores.

**Por qué se eligieron:**

- Saturación media baja (≈ 18 %): el color casi desaparece, lo que transmite pérdida de vida.
- Dominan los verdes oliva y los grises: se asocian con moho, lodo, concreto sucio y smog.
- Hay verdes azulados muy apagados para el agua estancada y la niebla.
- Los marrones y el rojo óxido marcan residuos, manchas y zonas de peligro.
- La luminosidad media es 39 %, menor que la del grupo restaurado (55 %): el mundo contaminado se ve más oscuro y pesado.

### Verdes de moho y musgo

Verdes apagados. Evocan moho, lodo y vegetación enferma. Rango real: matiz 57°–136°, saturación 8 %–59 %, luminosidad 14 %–73 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 1 | `#1F2A22` | 31, 42, 34 | 136°, 15 %, 14 % | verde abeto oscuro | contorno y sombra profunda |
| 4 | `#51594C` | 81, 89, 76 | 97°, 8 %, 32 % | verde grisáceo | superficies enmohecidas |
| 12 | `#2F3E32` | 47, 62, 50 | 132°, 14 %, 21 % | verde bosque sucio | sombra de follaje |
| 23 | `#435530` | 67, 85, 48 | 89°, 28 %, 26 % | verde musgo | follaje en sombra |
| 34 | `#5C6F47` | 92, 111, 71 | 88°, 22 %, 36 % | verde oliva | follaje medio |
| 45 | `#56604E` | 86, 96, 78 | 93°, 10 %, 34 % | verde lodo | tono medio de moho |
| 48 | `#838D6B` | 131, 141, 107 | 78°, 14 %, 49 % | verde salvia sucio | follaje claro |
| 56 | `#93A05E` | 147, 160, 94 | 72°, 26 %, 50 % | verde moho | luz media de plantas |
| 67 | `#B1B97A` | 177, 185, 122 | 68°, 31 %, 60 % | verde lima apagado | luz de plantas |
| 69 | `#57592E` | 87, 89, 46 | 63°, 32 %, 26 % | verde oliva oscuro | hojas secas, algas |
| 78 | `#CFD2A2` | 207, 210, 162 | 64°, 35 %, 73 % | verde ceniza | luz máxima verdosa |
| 80 | `#716D1D` | 113, 109, 29 | 57°, 59 %, 28 % | verde cieno | lodo, mancha viscosa |

### Verdes azulados: agua estancada y niebla

Verdes con componente azul y muy baja saturación. Evocan agua sin movimiento, humedad y neblina. Rango real: matiz 96°–165°, saturación 10 %–19 %, luminosidad 30 %–83 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 3 | `#3F5B54` | 63, 91, 84 | 165°, 18 %, 30 % | verde pizarra | agua estancada oscura |
| 14 | `#5F8077` | 95, 128, 119 | 164°, 15 %, 44 % | jade apagado | agua estancada |
| 15 | `#B6BFB0` | 182, 191, 176 | 96°, 10 %, 72 % | gris salvia | superficies húmedas claras |
| 25 | `#8DA89A` | 141, 168, 154 | 149°, 13 %, 61 % | verde niebla | neblina, vapor |
| 26 | `#CCDCCD` | 204, 220, 205 | 124°, 19 %, 83 % | verde humo | luz de niebla y smog |

### Grises sucios: asfalto, concreto y smog

Grises casi neutros con ligera deriva cálida o verdosa. Evocan asfalto, concreto y aire contaminado. Rango real: matiz 240°–108°, saturación 3 %–15 %, luminosidad 14 %–68 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 2 | `#2B2B2E` | 43, 43, 46 | 240°, 3 %, 17 % | gris carbón | asfalto, sombra |
| 13 | `#44443F` | 68, 68, 63 | 60°, 4 %, 26 % | gris grafito cálido | concreto oscuro |
| 24 | `#5E5D52` | 94, 93, 82 | 55°, 7 %, 35 % | gris pardo | concreto |
| 35 | `#7B7966` | 123, 121, 102 | 54°, 9 %, 44 % | gris topo | muros sucios |
| 46 | `#9A9783` | 154, 151, 131 | 52°, 10 %, 56 % | gris arena sucia | concreto claro |
| 57 | `#B9B5A0` | 185, 181, 160 | 50°, 15 %, 68 % | gris humo | luz de muros y smog |
| 58 | `#212026` | 33, 32, 38 | 250°, 9 %, 14 % | gris antracita | sombra máxima de objetos |
| 70 | `#454944` | 69, 73, 68 | 108°, 4 %, 28 % | gris grafito | metal sucio |

### Tierra y óxido

Marrones y rojos terrosos. Evocan barro, óxido, residuos y manchas. Rango real: matiz 335°–34°, saturación 5 %–45 %, luminosidad 20 %–48 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 36 | `#45323A` | 69, 50, 58 | 335°, 16 %, 23 % | ciruela sucia | manchas, sombra tóxica |
| 37 | `#595044` | 89, 80, 68 | 34°, 13 %, 31 % | pardo umbra | suelo húmedo |
| 47 | `#82757A` | 130, 117, 122 | 337°, 5 %, 48 % | gris malva | residuos, plástico viejo |
| 59 | `#4A1F1C` | 74, 31, 28 | 4°, 45 %, 20 % | rojo óxido oscuro | óxido, mancha de peligro |
| 68 | `#6B4F3A` | 107, 79, 58 | 26°, 30 %, 32 % | marrón barro | barro, madera podrida |
| 79 | `#8A6A47` | 138, 106, 71 | 31°, 32 %, 41 % | ocre apagado | tierra clara |

## 4. Colores de restaurado

Grupo de colores de una ciudad sana: vegetación, agua limpia, madera, piedra y luz cálida. Es el estado al que llega cada sector al limpiarse.

**Por qué se eligieron:**

- Saturación media intermedia (≈ 38 %): se ve claramente más vivo que lo contaminado, pero sigue siendo natural y legible.
- Los verdes recuperan un matiz franco de vegetación sana (80°–135°).
- Aparecen azules y aguamarinas que en el grupo de contaminación no existen: el cielo y el agua se «recuperan».
- Los marrones y beige representan materiales de la arquitectura del centro: madera, adobe, teja y piedra.
- Los dos acentos de brillo (`#C4E31C` y `#DEE600`) tienen luminosidad 50 % y 45 %, y saturación 78 % y 100 %. Se reservan para destellos al limpiar un punto, de modo que el cambio llame la atención.
- Los neutros claros ofrecen luz y brillos sin usar blanco puro: el color más claro de la paleta es `#F0F0F0`.

### Verdes vivos

Verdes de vegetación sana, con saturación media o alta. Rango real: matiz 80°–135°, saturación 23 %–54 %, luminosidad 19 %–69 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 16 | `#1C4426` | 28, 68, 38 | 135°, 42 %, 19 % | verde bosque | contorno y sombra de plantas |
| 27 | `#4E9439` | 78, 148, 57 | 106°, 44 %, 40 % | verde hoja | follaje medio |
| 38 | `#B8DA84` | 184, 218, 132 | 84°, 54 %, 69 % | verde brote | luz de follaje |
| 71 | `#55613D` | 85, 97, 61 | 80°, 23 %, 31 % | verde olivo | arbustos, sombra de pasto |

### Acentos de brillo

Colores de luminosidad y saturación altas. Se usan en pocas zonas para marcar la limpieza. Rango real: matiz 62°–69°, saturación 78 %–100 %, luminosidad 45 %–50 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 60 | `#C4E31C` | 196, 227, 28 | 69°, 78 %, 50 % | verde chartreuse | destello de limpieza, brotes |
| 82 | `#DEE600` | 222, 230, 0 | 62°, 100 %, 45 % | amarillo chartreuse | destello de limpieza, efectos |

### Agua y cielo

Azules y verdes azulados: agua limpia y cielo despejado. Rango real: matiz 169°–218°, saturación 40 %–70 %, luminosidad 28 %–69 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 5 | `#5996C2` | 89, 150, 194 | 205°, 46 %, 55 % | azul cielo | cielo, vidrio |
| 17 | `#167B75` | 22, 123, 117 | 176°, 70 %, 28 % | verde azulado | agua limpia oscura |
| 49 | `#8DD1C5` | 141, 209, 197 | 169°, 42 %, 69 % | aguamarina | agua limpia clara |
| 83 | `#869FCB` | 134, 159, 203 | 218°, 40 %, 66 % | azul pervinca | cielo claro, reflejos |

### Amarillos y dorados

Amarillos cálidos: luz solar, paja y metales. Rango real: matiz 37°–49°, saturación 55 %–75 %, luminosidad 41 %–74 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 6 | `#EBD373` | 235, 211, 115 | 48°, 75 %, 69 % | amarillo paja | luz cálida |
| 39 | `#EBC88E` | 235, 200, 142 | 37°, 70 %, 74 % | trigo | luz sobre madera y adobe |
| 63 | `#A37B2F` | 163, 123, 47 | 39°, 55 %, 41 % | ocre dorado | detalles metálicos |
| 84 | `#A38D2F` | 163, 141, 47 | 49°, 55 %, 41 % | oro viejo | bronce, detalles |

### Madera, tierra y adobe

Marrones y beige: materiales de una ciudad sana. Rango real: matiz 13°–41°, saturación 16 %–63 %, luminosidad 23 %–67 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 8 | `#603A16` | 96, 58, 22 | 29°, 63 %, 23 % | nogal | madera oscura |
| 19 | `#876343` | 135, 99, 67 | 28°, 34 %, 40 % | canela | madera media |
| 28 | `#967957` | 150, 121, 87 | 32°, 27 %, 46 % | arena oscura | madera clara, tierra |
| 29 | `#B09D84` | 176, 157, 132 | 34°, 22 %, 60 % | beige | muros |
| 30 | `#614D42` | 97, 77, 66 | 21°, 19 %, 32 % | umbra | sombra de madera |
| 40 | `#B28E5F` | 178, 142, 95 | 34°, 35 %, 54 % | tostado | adobe |
| 51 | `#A48D82` | 164, 141, 130 | 19°, 16 %, 58 % | pardo rosado | piedra cálida |
| 61 | `#C4B492` | 196, 180, 146 | 41°, 30 %, 67 % | arena | luz sobre muros |
| 62 | `#997B57` | 153, 123, 87 | 33°, 27 %, 47 % | café con leche | adobe en sombra |
| 74 | `#A3492F` | 163, 73, 47 | 13°, 55 %, 41 % | terracota | tejas |

### Neutros claros

Blancos y grises casi sin saturación: piedra, muros encalados y brillos. Rango real: matiz 206°–180°, saturación 0 %–44 %, luminosidad 47 %–94 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 7 | `#F0F0F0` | 240, 240, 240 | 0°, 0 %, 94 % | blanco humo | brillos, nieve, cal |
| 18 | `#BABABA` | 186, 186, 186 | 0°, 0 %, 73 % | gris plata | metal limpio |
| 41 | `#AFB3B6` | 175, 179, 182 | 206°, 5 %, 70 % | gris azulado | piedra fría |
| 50 | `#A5B5B5` | 165, 181, 181 | 180°, 10 %, 68 % | gris pizarra claro | pizarra, sombra fría |
| 52 | `#787678` | 120, 118, 120 | 300°, 1 %, 47 % | pizarra | sombra de piedra |
| 72 | `#EEE5D3` | 238, 229, 211 | 40°, 44 %, 88 % | marfil | muros claros, papel |
| 73 | `#C0BAB0` | 192, 186, 176 | 37°, 11 %, 72 % | gris piedra | piedra |
| 81 | `#D5DAD3` | 213, 218, 211 | 103°, 9 %, 84 % | gris perla | piedra clara |

## 5. Colores de desfile

Grupo de colores festivos que remite a la Fiesta de la Fruta y de las Flores de Ambato. El juego empieza con el desfile de la avenida Cevallos y la contaminación llega justo después, por eso estos colores representan lo que se perdió y lo que se quiere recuperar.

**Por qué se eligieron:**

- Saturación media más alta de la paleta (≈ 63 %): es el grupo con los rojos, magentas y naranjas más intensos.
- Cubre cada familia de matiz: rojo, naranja, amarillo, verde, azul y violeta. Esa variedad es la que se ve en las flores, las frutas y los adornos de un desfile.
- Los rojos y verdes se relacionan con la bandera de Ambato y de la provincia (ver sección 7).
- Los verdes de follaje son más amarillentos (matiz 71°–79°) que los verdes vivos del grupo restaurado (80°–135°): así se distingue el follaje decorativo de los carros del follaje del paisaje.

### Magentas y rosas

Flores de jardín como claveles y rosas. Rango real: matiz 328°–331°, saturación 55 %–68 %, luminosidad 39 %–54 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 9 | `#A82062` | 168, 32, 98 | 331°, 68 %, 39 % | magenta frambuesa | flores oscuras, telas |
| 21 | `#CA478D` | 202, 71, 141 | 328°, 55 %, 54 % | rosa fucsia | flores, adornos |

### Rojos

Frutas rojas y la franja roja de la bandera provincial. Rango real: matiz 351°–2°, saturación 80 %–100 %, luminosidad 17 %–38 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 32 | `#5A0A15` | 90, 10, 21 | 352°, 80 %, 20 % | burdeos | mora, sombra de rojos |
| 66 | `#560300` | 86, 3, 0 | 2°, 100 %, 17 % | rojo oscuro | sombra profunda de rojos |
| 77 | `#B70B25` | 183, 11, 37 | 351°, 89 %, 38 % | rojo carmesí | fruta, adornos, bandera |
| 87 | `#710805` | 113, 8, 5 | 2°, 92 %, 23 % | caoba | sombra de rojos |

### Naranjas

Frutas de pulpa naranja, adornos y luz de fiesta. Rango real: matiz 17°–36°, saturación 82 %–97 %, luminosidad 35 %–60 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 20 | `#AB4E11` | 171, 78, 17 | 24°, 82 %, 37 % | siena | adornos, sombra de naranjas |
| 42 | `#A8380A` | 168, 56, 10 | 17°, 89 %, 35 % | naranja óxido | adornos |
| 44 | `#FCAD37` | 252, 173, 55 | 36°, 97 %, 60 % | naranja durazno | fruta, luz festiva |
| 55 | `#C35604` | 195, 86, 4 | 26°, 96 %, 39 % | naranja calabaza | adornos, fruta |

### Amarillos y dorados

Frutas amarillas, luces y dorados. Rango real: matiz 47°–52°, saturación 74 %–76 %, luminosidad 41 %–58 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 31 | `#E1BB34` | 225, 187, 52 | 47°, 74 %, 54 % | dorado | adornos metálicos, luz |
| 65 | `#E3CD46` | 227, 205, 70 | 52°, 74 %, 58 % | amarillo canario | luz, flores amarillas |
| 76 | `#B99719` | 185, 151, 25 | 47°, 76 %, 41 % | mostaza | sombra de amarillos |

### Verdes de follaje

Follaje que decora los carros alegóricos. Rango real: matiz 71°–79°, saturación 23 %–61 %, luminosidad 17 %–67 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 11 | `#5A6626` | 90, 102, 38 | 71°, 46 %, 27 % | oliva | follaje de carros |
| 22 | `#8EAF3A` | 142, 175, 58 | 77°, 50 %, 46 % | verde manzana | manzana, follaje |
| 33 | `#384611` | 56, 70, 17 | 76°, 61 %, 17 % | oliva oscuro | sombra de follaje |
| 86 | `#B3BF99` | 179, 191, 153 | 79°, 23 %, 67 % | salvia claro | luz de follaje |

### Azules y violetas

Flores, telas y sombras frías de fiesta. Rango real: matiz 221°–260°, saturación 41 %–48 %, luminosidad 20 %–56 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 43 | `#2B1B4C` | 43, 27, 76 | 260°, 48 %, 20 % | berenjena | contorno y sombra festiva |
| 53 | `#3C5EA8` | 60, 94, 168 | 221°, 47 %, 45 % | azul cobalto | telas, flores |
| 54 | `#322158` | 50, 33, 88 | 259°, 45 %, 24 % | violeta oscuro | sombra violeta de fiesta |
| 64 | `#617ABD` | 97, 122, 189 | 224°, 41 %, 56 % | pervinca | flores, luz fría |
| 75 | `#212459` | 33, 36, 89 | 237°, 46 %, 24 % | índigo | sombra azul |

### Neutros cálidos

Beiges y grises con deriva rosada: telas y adornos suaves. Rango real: matiz 5°–19°, saturación 11 %–21 %, luminosidad 56 %–80 %.

| N.º | HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|---|
| 10 | `#A78677` | 167, 134, 119 | 19°, 21 %, 56 % | beige rosado | telas, piel de adornos |
| 85 | `#D1C7C6` | 209, 199, 198 | 5°, 11 %, 80 % | gris perla rosado | luz suave |

## 6. Contornos, sombras y luz

**Contorno.** Cada sprite lleva un contorno de 1 px, oscuro y nunca negro puro. Cada grupo tiene el suyo:

| Grupo | Contorno | N.º | HSL |
|---|---|---|---|
| Contaminación | `#1F2A22` | 1 | 136°, 15 %, 14 % |
| Restaurado | `#1C4426` | 16 | 135°, 42 %, 19 % |
| Desfile | `#2B1B4C` | 43 | 260°, 48 %, 20 % |

Los tres son oscuros pero conservan matiz (verde o violeta), por eso no se confunden con negro puro y se integran mejor con los colores de relleno. La paleta no incluye `#000000` ni `#FFFFFF`.

**Luz.** Viene desde arriba a la izquierda. En cada rampa, el tono más claro va en el borde superior izquierdo y el más oscuro en el borde inferior derecho.

**Rampas de ejemplo** (de sombra a luz):

| Rampa | Colores | Luminosidad (L) |
|---|---|---|
| Verde contaminado | `#1F2A22` → `#435530` → `#93A05E` → `#CFD2A2` | 14 % → 26 % → 50 % → 73 % |
| Verde restaurado | `#1C4426` → `#4E9439` → `#B8DA84` | 19 % → 40 % → 69 % |
| Madera restaurada | `#603A16` → `#876343` → `#B28E5F` → `#C4B492` | 23 % → 40 % → 54 % → 67 % |
| Rojo de desfile | `#560300` → `#710805` → `#B70B25` | 17 % → 23 % → 38 % |
| Azul de desfile | `#212459` → `#3C5EA8` → `#617ABD` | 24 % → 45 % → 56 % |

Dentro de cada rampa la luminosidad sube de forma ordenada, que es lo que permite leer el volumen del objeto.

## 7. Origen cultural de los colores de desfile

Importante: **no existe una paleta oficial publicada de la Fiesta de la Fruta y de las Flores.** Los valores hexadecimales son una decisión artística del equipo. Lo que respaldan las fuentes son los **motivos** que inspiran los colores (frutas, flores, adornos y símbolos locales), no los códigos.

| Dato verificado | Cómo se refleja en la paleta | Fuente |
|---|---|---|
| La fiesta nació el 17 de febrero de 1951, tras el terremoto del 5 de agosto de 1949, como muestra de entusiasmo de los ambateños. | El juego trata de una ciudad que se reconstruye: la paleta pasa de lo dañado a lo restaurado. | [1] |
| Los carros alegóricos del desfile son multicolores y se elaboran con productos naturales. | Rango completo de matices en el grupo de desfile. | [2] |
| Las frutas más representativas de la zona incluyen pera, claudia, manzana, durazno y uvilla; la provincia también destaca en mora, fresa y frutilla. | Rojos, naranjas, amarillos y verdes de fruta. | [3] [4] |
| La manzana de la zona es verde con zonas rojizas donde le da el sol; la pera uvilla tiene pulpa amarilla. | Verde manzana `#8EAF3A`, rojo carmesí `#B70B25` y amarillo canario `#E3CD46`. | [5] |
| Entre las flores de Ambato se mencionan crisantemos, claveles, gladiolos y nardos, y la ciudad recibió el nombre de «Tierra de las flores y las frutas». | Magentas, rosas, violetas y rojos. | [6] |
| En el desfile se adornaron personas y edificios con claudias, peras, duraznos, capulíes, rosas y flores. | Uso de los colores de desfile como decoración sobre edificios y personajes. | [7] |
| La bandera usada por Ambato y la provincia de Tungurahua tiene tres franjas horizontales: roja, verde y roja. Según el sitio provincial citado por Flags of the World, el rojo simboliza el carácter obstinado de su gente y el verde, la felicidad y el color de los campos. | Rojo carmesí `#B70B25` en el grupo de desfile y verde hoja `#4E9439` en el de restaurado, como pareja de identidad local. | [8] [9] |

Las correspondencias entre color y fruta o flor son una interpretación artística. Las fuentes confirman qué frutas y flores existen y se usan en la fiesta; no fijan su tono exacto en el juego.

## 8. Accesibilidad

El documento de diseño exige que el juego no dependa solo del color para transmitir información (RNF4). Esto coincide con el criterio 1.4.1 «Uso del color» de las pautas WCAG del W3C, que pide no usar el color como único medio visual para comunicar información. Además, WCAG 2.1 (criterio 1.4.11) pide al menos 3:1 de contraste entre elementos gráficos importantes y los colores adyacentes [10] [11].

Aplicación en el juego:

- Los estados importantes (peligro, objeto limpiable, objeto restaurado) también se distinguen con forma, ícono o animación, no solo con color.
- El contorno ayuda a separar el sprite del fondo, pero **no basta por sí solo con los tonos medios**. Contraste de cada contorno contra los colores de su propio grupo (WCAG pide al menos 3:1 para elementos gráficos):

| Contorno | Colores del grupo con 3:1 o más | Más claro contra el contorno | Más difícil de separar |
|---|---|---|---|
| `#1F2A22` (Contaminación) | 12 de 31 | `#CCDCCD` (10.4:1) | `#2B2B2E` (1.1:1) |
| `#1C4426` (Restaurado) | 20 de 32 | `#F0F0F0` (9.7:1) | `#603A16` (1.1:1) |
| `#2B1B4C` (Desfile) | 11 de 24 | `#E3CD46` (9.6:1) | `#560300` (1.0:1) |

Por eso, cuando un relleno oscuro o medio quede pegado a su contorno, se separa con una luz en el borde superior izquierdo o con un tono más claro de la rampa, no con el contorno solamente. La relación de contraste se calcula con la fórmula de luminancia relativa de WCAG 2.

## 9. Reglas de uso

1. Usar solo los colores de esta guía. Ningún color fuera de `global.gpl`.
2. Contorno de 1 px con el color indicado para el grupo del objeto.
3. No usar blanco puro (`#FFFFFF`) ni negro puro (`#000000`): no están en la paleta.
4. Los acentos de brillo (`#C4E31C`, `#DEE600`) se usan en pocas zonas por pantalla.
5. Los colores de desfile no se usan en objetos contaminados.
6. Si falta un color para un caso real, se propone en el issue y se agrega a la paleta; nadie lo añade por su cuenta.

## 10. Archivos y nombres

- **Formato:** PNG, en tiras horizontales de fotogramas (spritesheets), sin escalar. El editable va en `art/sources/` y la paleta en `art/palettes/`.
- **Nombres:** en inglés y en `snake_case` (minúsculas, palabras separadas por guion bajo, sin espacios ni tildes). Ejemplos: `enemy_paper_walk_01.png`, `tileset_cevallos.png`, `icon_guaytambo_fresh.png`.
- **Nombres propios:** no se traducen (`cevallos`, `don_segundo`, `jambu`, `guaytambo`).
- **Animaciones:** cada animación lleva un tag con su nombre exacto (`idle`, `walk_down`, `attack`). El código usa esos nombres y nunca se renombran en el código: el ajuste lo hace quien dibujó.
- **Paleta:** `art/palettes/global.png` es una vista de referencia en cuadrícula de 11×8 muestras (88 casillas para 87 colores; uno se repite). La paleta real es `global.gpl`.
- **Qué va en español:** solo lo que ve el jugador. Los nombres de archivo siempre van en inglés.

Las medidas de cada tipo de arte están en `docs/DISENO.md`, sección 12.2.

## 11. Fuentes

- [1] Contexto histórico de la Fiesta de la Fruta y de las Flores y el diseño de los carros alegóricos. PUCE Ambato, 2017. <https://repositorio.puce.edu.ec/handle/123456789/7865>
- [2] El Universo. «Identidad e historia ambateña en el desfile», 16/02/2015. <https://www.eluniverso.com/vida-estilo/2015/02/16/nota/4560971/identidad-e-historia-ambatena-desfile>
- [3] Portal Frutícola. «Ecuador: las peras, manzanas y mandarinas en apogeo», 29/02/2012. <https://www.portalfruticola.com/noticias/2012/02/29/ecuador-las-peras-manzanas-y-mandarinas-en-apogeo/>
- [4] Portal Frutícola. Producción frutícola de Tungurahua. <https://www.portalfruticola.com/?p=17370>
- [5] El Comercio. «Cuatro frutas de temporada». <https://www.elcomercio.com/actualidad/negocios/cuatro-frutas-de-temporada.html>
- [6] El Telégrafo. «Ambateños se resisten a la desaparición de sus flores y sus frutas». <https://www.eltelegrafo.com.ec/noticias/informacion-general/220/ambatenos-se-resisten-a-la-desaparicion-de-sus-flores-y-sus-frutas>
- [7] El Comercio. «Sierra: feriado de Carnaval, desfiles y alegorías». <https://www.elcomercio.com/actualidad/sierra-feriado-carnaval-desfiles-alegorias/>
- [8] Flags of the World. Ambato Canton (Tungurahua, Ecuador). Incluye el decreto municipal sobre símbolos cívicos del 26/01/2004. <https://flagspot.net/Flags/ec-t-amb.html>
- [9] Flags of the World. Tungurahua Province. Cita el sitio web oficial de la provincia. <https://fotw.info/FLAGS/ec-t.html>
- [10] W3C. Understanding Success Criterion 1.4.1: Use of Color (WCAG 2.1). <https://www.w3.org/WAI/WCAG21/Understanding/Use-of-Color.html>
- [11] W3C. Understanding Success Criterion 1.4.11: Non-text Contrast (WCAG 2.2). <https://w3.org/WAI/WCAG22/Understanding/non-text-contrast>
- [12] W3C. CSS Color Module Level 4 (hue como ángulo del círculo cromático; HSL). Modelo HSL original: G. H. Joblove y D. Greenberg, «Color spaces for computer graphics», ACM SIGGRAPH Computer Graphics 12(3), 1978. <https://www.w3.org/TR/css-color-4/>
