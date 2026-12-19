# Guía de color

Documento de referencia para la paleta global del juego (`art/palettes/global.gpl`). Explica qué color es cada uno, para qué sirve y por qué se eligió. Complementa la sección 12 del documento de diseño.

**Total: 87 colores** en tres grupos: contaminación (31), restaurado (32) y desfile (24).

## 1. Cómo leer las fichas

Cada color se describe con tres sistemas de medida:

- **HEX:** código hexadecimal que se usa en LibreSprite y en el archivo `.gpl`.
- **RGB:** cantidad de rojo, verde y azul (0 a 255).
- **HSL:** *matiz* (H, en grados de 0° a 360° sobre el círculo cromático), *saturación* (S, de 0 % gris a 100 % color puro) y *luminosidad* (L, de 0 % negro a 100 % blanco). Es el modelo definido en la especificación CSS Color del W3C.

Términos usados en esta guía:

| Término | Significado |
|---|---|
| Matiz | El «color» en sentido estricto: verde, rojo, azul, etc. |
| Saturación | Qué tan intenso o apagado es el color. |
| Luminosidad | Qué tan claro u oscuro es. |
| Rampa tonal | Serie de tonos del mismo color, de la sombra a la luz. |
| Contorno | Línea de 1 px que rodea cada sprite. |
| Acento | Color intenso que se usa en pocas zonas para atraer la vista. |

## 2. Lógica general de la paleta

El juego cuenta una transformación: una ciudad contaminada que el jugador restaura. La paleta se diseñó para que **esa transformación se vea sin necesidad de texto**. Para lograrlo, los tres grupos se separan sobre todo por su **saturación**, es decir, por cuánta «vida» tiene el color:

| Grupo | Colores | Saturación media | Luminosidad media | Qué comunica |
|---|---|---|---|---|
| Contaminación | 31 | 17 % | 40 % | Apagado, sucio, enfermo |
| Restaurado | 32 | 35 % | 55 % | Ciudad sana y natural |
| Desfile | 24 | 56 % | 42 % | Fiesta y celebración |

Los números salen de calcular el HSL de cada color de este documento. La saturación crece de un grupo al siguiente, y esa progresión es el recurso visual central del juego.

Reglas derivadas de esa lógica:

1. Un objeto contaminado usa **solo** colores del grupo de contaminación.
2. Al limpiarlo, el objeto pasa a colores del grupo de restaurado, conservando su forma y su distribución de luces y sombras.
3. Los colores de desfile se reservan para el prólogo, los carros alegóricos y los elementos festivos. Pueden aparecer como acento sobre objetos restaurados, nunca sobre objetos contaminados.
4. Los grupos contaminación y restaurado comparten familias de matiz (verdes, grises, tierras) a propósito: así el jugador reconoce el mismo objeto antes y después de limpiarlo.

## 3. Colores de contaminación

Grupo de colores apagados que representa el aire, el agua y las superficies degradadas después de la contaminación. Es el estado inicial de todos los sectores.

**Por qué se eligieron:**

- Saturación media baja (≈ 17 %): el color casi desaparece, lo que transmite pérdida de vida.
- Dominan los verdes oliva y los grises: se asocian con moho, lodo, concreto sucio y smog.
- Hay verdes azulados muy apagados para el agua estancada y la niebla.
- Los marrones y el rojo óxido marcan residuos, manchas y zonas de peligro.
- La luminosidad es baja en general, así que el mundo contaminado se ve más oscuro y pesado que el restaurado.

### Verdes de moho y musgo

Verdes apagados con matiz entre 58° y 132°. Evocan moho, lodo y vegetación enferma.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#263028` | 38, 48, 40 | 132°, 12 %, 17 % | verde abeto oscuro | contorno y sombra profunda |
| `#354237` | 53, 66, 55 | 129°, 11 %, 23 % | verde bosque sucio | sombra de follaje |
| `#485834` | 72, 88, 52 | 87°, 26 %, 27 % | verde musgo | follaje en sombra |
| `#5F704A` | 95, 112, 74 | 87°, 20 %, 36 % | verde oliva | follaje medio |
| `#596251` | 89, 98, 81 | 92°, 9 %, 35 % | verde lodo | tono medio de moho |
| `#545B4F` | 84, 91, 79 | 95°, 7 %, 33 % | verde grisáceo | superficies enmohecidas |
| `#595B32` | 89, 91, 50 | 63°, 29 %, 28 % | verde oliva oscuro | hojas secas, algas |
| `#716E21` | 113, 110, 33 | 58°, 55 %, 29 % | verde cieno | lodo, mancha viscosa |
| `#848D6C` | 132, 141, 108 | 76°, 13 %, 49 % | verde salvia sucio | follaje claro |
| `#93A05F` | 147, 160, 95 | 72°, 25 %, 50 % | verde moho | luz media de plantas |
| `#B0B97A` | 176, 185, 122 | 69°, 31 %, 60 % | verde lima apagado | luz de plantas |
| `#CED2A1` | 206, 210, 161 | 65°, 35 %, 73 % | verde ceniza | luz máxima verdosa |

### Verdes azulados: agua estancada y niebla

Verdes con componente azul (matiz 96°–164°) y muy baja saturación. Evocan agua sin movimiento, humedad y neblina.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#465D57` | 70, 93, 87 | 164°, 14 %, 32 % | verde pizarra | agua estancada oscura |
| `#648178` | 100, 129, 120 | 161°, 13 %, 45 % | jade apagado | agua estancada |
| `#90A89A` | 144, 168, 154 | 145°, 12 %, 61 % | verde niebla | neblina, vapor |
| `#CDDCCC` | 205, 220, 204 | 116°, 19 %, 83 % | verde humo | luz de niebla y smog |
| `#B6BFB0` | 182, 191, 176 | 96°, 10 %, 72 % | gris salvia | superficies húmedas claras |

### Grises sucios: asfalto, concreto y smog

Grises casi neutros (saturación de 3 % a 14 %) con ligera deriva cálida o verdosa. Evocan asfalto, concreto y aire contaminado.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#313134` | 49, 49, 52 | 240°, 3 %, 20 % | gris carbón | asfalto, sombra |
| `#28272C` | 40, 39, 44 | 252°, 6 %, 16 % | gris antracita | sombra máxima de objetos |
| `#484843` | 72, 72, 67 | 60°, 4 %, 27 % | gris grafito cálido | concreto oscuro |
| `#494C48` | 73, 76, 72 | 105°, 3 %, 29 % | gris grafito | metal sucio |
| `#605F55` | 96, 95, 85 | 55°, 6 %, 35 % | gris pardo | concreto |
| `#7C7A68` | 124, 122, 104 | 54°, 9 %, 45 % | gris topo | muros sucios |
| `#9A9784` | 154, 151, 132 | 52°, 10 %, 56 % | gris arena sucia | concreto claro |
| `#B8B5A0` | 184, 181, 160 | 53°, 14 %, 67 % | gris humo | luz de muros y smog |

### Tierra y óxido

Marrones y rojos terrosos (matiz 4°–36° y 330°–335°). Evocan barro, óxido, residuos y manchas.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#5A5348` | 90, 83, 72 | 37°, 11 %, 32 % | pardo umbra | suelo húmedo |
| `#6A523E` | 106, 82, 62 | 27°, 26 %, 33 % | marrón barro | barro, madera podrida |
| `#886C4A` | 136, 108, 74 | 33°, 30 %, 41 % | ocre apagado | tierra clara |
| `#4B2623` | 75, 38, 35 | 4°, 36 %, 22 % | rojo óxido oscuro | óxido, mancha de peligro |
| `#47373F` | 71, 55, 63 | 330°, 13 %, 25 % | ciruela sucia | manchas, sombra tóxica |
| `#82767B` | 130, 118, 123 | 335°, 5 %, 49 % | gris malva | residuos, plástico viejo |

## 4. Colores de restaurado

Grupo de colores de una ciudad sana: vegetación, agua limpia, madera, piedra y luz cálida. Es el estado al que llega cada sector al limpiarse.

**Por qué se eligieron:**

- Saturación media intermedia (≈ 35 %): se ve claramente más vivo que lo contaminado, pero sigue siendo natural y legible.
- Los verdes vuelven a tener un matiz franco de vegetación sana (≈ 100°).
- Aparecen azules y aguamarinas que en el grupo de contaminación no existen: el cielo y el agua se «recuperan».
- Los marrones y beige representan materiales reales de la arquitectura del centro: madera, adobe, teja y piedra.
- Los dos acentos chartreuse (saturación 100 %) son los únicos colores casi fluorescentes de la paleta. Se reservan para destellos al limpiar un punto, de modo que el cambio llame la atención.
- Los neutros claros ofrecen luz y brillos sin usar blanco puro (el más claro es `#F0F0F0`).

### Verdes vivos

Verdes de vegetación sana (matiz 79°–126°), con saturación media-alta.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#28472B` | 40, 71, 43 | 126°, 28 %, 22 % | verde bosque | contorno y sombra de plantas |
| `#57943A` | 87, 148, 58 | 101°, 44 %, 40 % | verde hoja | follaje medio |
| `#B9D983` | 185, 217, 131 | 82°, 53 %, 68 % | verde brote | luz de follaje |
| `#586341` | 88, 99, 65 | 79°, 21 %, 32 % | verde olivo | arbustos, sombra de pasto |

### Acentos de brillo

Únicos colores con saturación del 100 % de toda la paleta (matiz 62°–68°). Se usan en pocas zonas para marcar la limpieza.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#C4E200` | 196, 226, 0 | 68°, 100 %, 44 % | verde chartreuse | destello de limpieza, brotes |
| `#DCE500` | 220, 229, 0 | 62°, 100 %, 45 % | amarillo chartreuse | destello de limpieza, efectos |

### Agua y cielo

Azules y verdes azulados (matiz 168°–221°). Agua limpia y cielo despejado.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#327C76` | 50, 124, 118 | 175°, 43 %, 34 % | verde azulado | agua limpia oscura |
| `#95D0C4` | 149, 208, 196 | 168°, 39 %, 70 % | aguamarina | agua limpia clara |
| `#6696C2` | 102, 150, 194 | 209°, 43 %, 58 % | azul cielo | cielo, vidrio |
| `#8B9FCB` | 139, 159, 203 | 221°, 38 %, 67 % | azul pervinca | cielo claro, reflejos |

### Amarillos y dorados

Amarillos cálidos de matiz 39°–50°. Luz solar, paja y metales.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#E7D372` | 231, 211, 114 | 50°, 71 %, 68 % | amarillo paja | luz cálida |
| `#E7C88E` | 231, 200, 142 | 39°, 65 %, 73 % | trigo | luz sobre madera y adobe |
| `#9F7C32` | 159, 124, 50 | 41°, 52 %, 41 % | ocre dorado | detalles metálicos |
| `#A08E31` | 160, 142, 49 | 50°, 53 %, 41 % | oro viejo | bronce, detalles |

### Madera, tierra y adobe

Marrones y beige de matiz 15°–43° con saturación de 14 % a 52 %. Materiales de una ciudad sana.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#5F3F1E` | 95, 63, 30 | 30°, 52 %, 25 % | nogal | madera oscura |
| `#846546` | 132, 101, 70 | 30°, 31 %, 40 % | canela | madera media |
| `#937A59` | 147, 122, 89 | 34°, 25 %, 46 % | arena oscura | madera clara, tierra |
| `#967C59` | 150, 124, 89 | 34°, 26 %, 47 % | café con leche | adobe en sombra |
| `#AE8F60` | 174, 143, 96 | 36°, 32 %, 53 % | tostado | adobe |
| `#AE9D84` | 174, 157, 132 | 36°, 21 %, 60 % | beige | muros |
| `#C2B492` | 194, 180, 146 | 43°, 28 %, 67 % | arena | luz sobre muros |
| `#615146` | 97, 81, 70 | 24°, 16 %, 33 % | umbra | sombra de madera |
| `#A28E83` | 162, 142, 131 | 21°, 14 %, 57 % | pardo rosado | piedra cálida |
| `#9D4E34` | 157, 78, 52 | 15°, 50 %, 41 % | terracota | tejas |

### Neutros claros

Blancos y grises casi sin saturación. Piedra, muros encalados y brillos.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#F0F0F0` | 240, 240, 240 | 0°, 0 %, 94 % | blanco humo | brillos, nieve, cal |
| `#EDE5D2` | 237, 229, 210 | 42°, 43 %, 88 % | marfil | muros claros, papel |
| `#D5DAD3` | 213, 218, 211 | 103°, 9 %, 84 % | gris perla | piedra clara |
| `#BABABA` | 186, 186, 186 | 0°, 0 %, 73 % | gris plata | metal limpio |
| `#BFBAB0` | 191, 186, 176 | 40°, 10 %, 72 % | gris piedra | piedra |
| `#AFB3B6` | 175, 179, 182 | 206°, 5 %, 70 % | gris azulado | piedra fría |
| `#A7B5B5` | 167, 181, 181 | 180°, 9 %, 68 % | gris pizarra claro | pizarra, sombra fría |
| `#797779` | 121, 119, 121 | 300°, 1 %, 47 % | pizarra | sombra de piedra |

## 5. Colores de desfile

Grupo de colores festivos que remite a la Fiesta de la Fruta y de las Flores de Ambato. El juego empieza con el desfile de la avenida Cevallos y la contaminación llega justo después, por eso estos colores son el recuerdo de lo que se perdió y lo que se quiere recuperar.

**Por qué se eligieron:**

- Saturación media más alta de la paleta (≈ 56 %): es el único grupo con rojos, magentas y naranjas intensos.
- Cubre cada familia de matiz: rojo, naranja, amarillo, verde, azul y violeta. Esa variedad es la que se ve en las flores, las frutas y los adornos de un desfile.
- Los rojos y verdes de este grupo se relacionan con la bandera de Ambato y de la provincia (ver sección 7).
- Los verdes son más amarillentos (matiz 72°–79°) que los del grupo de restaurado: así se distingue el follaje decorativo de los carros del follaje del paisaje.

### Magentas y rosas

Matiz 327°–331°. Flores de jardín como claveles y rosas.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#A22C65` | 162, 44, 101 | 331°, 57 %, 40 % | magenta frambuesa | flores oscuras, telas |
| `#C34E8F` | 195, 78, 143 | 327°, 49 %, 54 % | rosa fucsia | flores, adornos |

### Rojos

Matiz 353°–10° (rojo carmesí a caoba). Frutas rojas y la franja roja de la bandera provincial.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#AF1F2C` | 175, 31, 44 | 355°, 70 %, 40 % | rojo carmesí | fruta, adornos, bandera |
| `#6E170F` | 110, 23, 15 | 5°, 76 %, 25 % | caoba | sombra de rojos |
| `#59161E` | 89, 22, 30 | 353°, 60 %, 22 % | burdeos | mora, sombra de rojos |
| `#551003` | 85, 16, 3 | 10°, 93 %, 17 % | rojo oscuro | sombra profunda de rojos |

### Naranjas

Matiz 19°–37°. Frutas de pulpa naranja y cálida, adornos y luz de fiesta.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#A55318` | 165, 83, 24 | 25°, 75 %, 37 % | siena | adornos, sombra de naranjas |
| `#A13F13` | 161, 63, 19 | 19°, 79 %, 35 % | naranja óxido | adornos |
| `#BB5B0A` | 187, 91, 10 | 27°, 90 %, 39 % | naranja calabaza | adornos, fruta |
| `#F5AE38` | 245, 174, 56 | 37°, 90 %, 59 % | naranja durazno | fruta, luz festiva |

### Amarillos y dorados

Matiz 48°–53°. Frutas amarillas, luces y dorados.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#DCBB34` | 220, 187, 52 | 48°, 71 %, 53 % | dorado | adornos metálicos, luz |
| `#DFCD45` | 223, 205, 69 | 53°, 71 %, 57 % | amarillo canario | luz, flores amarillas |
| `#B59819` | 181, 152, 25 | 49°, 76 %, 40 % | mostaza | sombra de amarillos |

### Verdes de follaje

Matiz 72°–79°. Follaje que decora los carros alegóricos.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#5C682A` | 92, 104, 42 | 72°, 42 %, 29 % | oliva | follaje de carros |
| `#90AE3A` | 144, 174, 58 | 76°, 50 %, 45 % | verde manzana | manzana, follaje |
| `#3D4918` | 61, 73, 24 | 75°, 51 %, 19 % | oliva oscuro | sombra de follaje |
| `#B3BF99` | 179, 191, 153 | 79°, 23 %, 67 % | salvia claro | luz de follaje |

### Azules y violetas

Matiz 226°–259°. Flores, telas y sombras frías de fiesta.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#4960A9` | 73, 96, 169 | 226°, 40 %, 47 % | azul cobalto | telas, flores |
| `#697BBE` | 105, 123, 190 | 227°, 40 %, 58 % | pervinca | flores, luz fría |
| `#2A2B5C` | 42, 43, 92 | 239°, 37 %, 26 % | índigo | sombra azul |
| `#312350` | 49, 35, 80 | 259°, 39 %, 23 % | berenjena | contorno y sombra festiva |
| `#644CA6` | 100, 76, 166 | 256°, 37 %, 47 % | amatista | flores, telas |

### Neutros cálidos

Beiges y grises con deriva rosada. Telas y adornos suaves.

| HEX | RGB | HSL | Nombre | Uso |
|---|---|---|---|---|
| `#A48778` | 164, 135, 120 | 20°, 19 %, 56 % | beige rosado | telas, piel de adornos |
| `#D0C7C6` | 208, 199, 198 | 6°, 10 %, 80 % | gris perla rosado | luz suave |

## 6. Contornos, sombras y luz

**Contorno.** Cada sprite lleva un contorno de 1 px, oscuro y nunca negro puro. Cada grupo tiene el suyo:

| Grupo | Contorno | HSL |
|---|---|---|
| Contaminación | `#263028` | 132°, 12 %, 17 % |
| Restaurado | `#28472B` | 126°, 28 %, 22 % |
| Desfile | `#312350` | 259°, 39 %, 23 % |

Los tres son oscuros pero conservan matiz (verde o violeta), por eso no se confunden con negro puro y se integran mejor con los colores de relleno.

**Luz.** Viene desde arriba a la izquierda. En cada rampa, el tono más claro va en el borde superior izquierdo y el más oscuro en el borde inferior derecho.

**Rampas de ejemplo** (de sombra a luz):

| Rampa | Colores | Luminosidad (L) |
|---|---|---|
| Verde contaminado | `#263028` → `#485834` → `#93A05F` → `#CED2A1` | 17 % → 27 % → 50 % → 73 % |
| Verde restaurado | `#28472B` → `#57943A` → `#B9D983` | 22 % → 40 % → 68 % |
| Madera restaurada | `#5F3F1E` → `#846546` → `#AE8F60` → `#C2B492` | 25 % → 40 % → 53 % → 67 % |
| Rojo de desfile | `#551003` → `#6E170F` → `#AF1F2C` | 17 % → 25 % → 40 % |
| Violeta de desfile | `#312350` → `#644CA6` → `#697BBE` | 23 % → 47 % → 58 % |

Dentro de cada rampa la luminosidad sube de forma ordenada, que es lo que permite leer el volumen del objeto.

## 7. Origen cultural de los colores de desfile

Importante: **no existe una paleta oficial publicada de la Fiesta de la Fruta y de las Flores.** Los valores hexadecimales son una decisión artística del equipo. Lo que respaldan las fuentes son los **motivos** que inspiran los colores (frutas, flores, adornos y símbolos locales), no los códigos.

| Dato verificado | Cómo se refleja en la paleta | Fuente |
|---|---|---|
| La fiesta nació el 17 de febrero de 1951, tras el terremoto del 5 de agosto de 1949, como muestra de entusiasmo de los ambateños. | El juego trata de una ciudad que se reconstruye: la paleta pasa de lo dañado a lo restaurado. | [1] |
| Los carros alegóricos del desfile son multicolores y se elaboran con productos naturales. | Rango completo de matices en el grupo de desfile. | [2] |
| Las frutas más representativas de la zona incluyen pera, claudia, manzana, durazno y uvilla; la provincia también destaca en mora, fresa y frutilla. | Rojos, naranjas, amarillos y verdes de fruta. | [3] [4] |
| La manzana de la zona es verde con zonas rojizas donde le da el sol; la pera uvilla tiene pulpa amarilla. | Verde manzana `#90AE3A`, rojo carmesí `#AF1F2C` y amarillo canario `#DFCD45`. | [5] |
| Entre las flores de Ambato se mencionan crisantemos, claveles, gladiolos y nardos, y la ciudad recibió el nombre de «Tierra de las flores y las frutas». | Magentas, rosas, violetas y rojos. | [6] |
| En el desfile se adornaron personas y edificios con claudias, peras, duraznos, capulíes, rosas y flores. | Uso de los colores de desfile como decoración sobre edificios y personajes. | [7] |
| La bandera usada por Ambato y la provincia de Tungurahua tiene tres franjas horizontales: roja, verde y roja. Según el sitio provincial citado por Flags of the World, el rojo simboliza el carácter obstinado de su gente y el verde, la felicidad y el color de los campos. | Rojo carmesí `#AF1F2C` en el grupo de desfile y verde hoja `#57943A` en el de restaurado, como pareja de identidad local. | [8] [9] |

Las correspondencias entre color y fruta o flor son una interpretación artística. Las fuentes confirman qué frutas y flores existen y se usan en la fiesta; no fijan su tono exacto en el juego.

## 8. Accesibilidad

El documento de diseño exige que el juego no dependa solo del color para transmitir información (RNF4). Esto coincide con el criterio 1.4.1 «Uso del color» de las pautas WCAG del W3C, que pide no usar el color como único medio visual para comunicar información. Además, WCAG 2.1 (criterio 1.4.11) pide al menos 3:1 de contraste entre elementos gráficos importantes y los colores adyacentes [10] [11].

Aplicación en el juego:

- Los estados importantes (peligro, objeto limpiable, objeto restaurado) también se distinguen con forma, ícono o animación, no solo con color.
- El contorno ayuda a separar el sprite del fondo, pero **no basta por sí solo con los tonos medios**. Contraste de cada contorno contra los colores de su propio grupo (WCAG pide al menos 3:1 para elementos gráficos):

| Contorno | Colores del grupo con 3:1 o más | Más claro contra el contorno | Más difícil de separar |
|---|---|---|---|
| `#263028` (Contaminación) | 12 de 31 | `#CDDCCC` (9.6:1) | `#4B2623` (1.0:1) |
| `#28472B` (Restaurado) | 20 de 32 | `#F0F0F0` (9.1:1) | `#5F3F1E` (1.1:1) |
| `#312350` (Desfile) | 11 de 24 | `#DFCD45` (8.7:1) | `#551003` (1.0:1) |

Por eso, cuando un relleno oscuro o medio quede pegado a su contorno, se separa con una luz en el borde superior izquierdo o con un tono de la rampa más claro, no con el contorno solamente.

La relación de contraste se calcula con la fórmula de luminancia relativa de WCAG 2.

## 9. Reglas de uso

1. Usar solo los colores de esta guía. Ningún color fuera de `global.gpl`.
2. Contorno de 1 px con el color indicado para el grupo del objeto.
3. No usar blanco puro (`#FFFFFF`) ni negro puro (`#000000`): no están en la paleta.
4. Los acentos chartreuse (`#C4E200`, `#DCE500`) se usan en pocas zonas por pantalla.
5. Los colores de desfile no se usan en objetos contaminados.
6. Si falta un color para un caso real, se propone en el issue y se agrega a la paleta; nadie lo añade por su cuenta.

## 10. Fuentes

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
- [12] W3C. CSS Color Module (modelo HSL). <https://www.w3.org/TR/css-color-4/>
