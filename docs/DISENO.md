# Documento de requisitos y diseño

**Nombre del juego: por definir.** RPG 2D de aventura y restauración ambiental ambientado en el centro de Ambato, Ecuador. Demo para el **18 de enero de 2027**.

> Aviso sobre los datos: todo dato real (historia, fechas, lugares, nombres, hechos culturales) debe verificarse con fuentes confiables antes de usarse en el juego. Ver sección 11.

Cómo se trabaja (ramas, pull requests, tablero): [CONTRIBUTING.md](../CONTRIBUTING.md).

## ¿Dónde encuentro lo que necesito?

| Si tu tarea trata de… | Lee |
|---|---|
| Historia, protagonista, NPC, mundo y sectores | [7. Historia y mundo](#7-historia-y-mundo) |
| Combate en tiempo real y enemigos | [8.2 Combate en tiempo real (hordas)](#82-combate-en-tiempo-real-hordas) |
| Combate por turnos | [8.3 Combate por turnos](#83-combate-por-turnos) |
| Limpieza, restauración, progresión, guardado y economía | [8. Sistemas de juego](#8-sistemas-de-juego) |
| Objetos, ítems y herramientas | [Apéndice A: catálogo de objetos](#apéndice-a-catálogo-de-objetos) |
| Materiales y recetas | [Apéndice B: materiales y botín](#apéndice-b-materiales-y-botín) y [Apéndice C: recetas del Taller de Restauración](#apéndice-c-recetas-del-taller-de-restauración) |
| Clases, armas y habilidades | [8.13 Clases (fase 2)](#813-clases-fase-2) y [Apéndice D: armas, herramientas y habilidades por clase](#apéndice-d-armas-herramientas-y-habilidades-por-clase) |
| Números de balance (vida, daño, experiencia) | [Apéndice E: balance numérico](#apéndice-e-balance-numérico) |
| Misiones, logros y bestiario | [9. Contenido del juego](#9-contenido-del-juego) |
| Menús, controles y diálogos | [10. Interfaz y controles](#10-interfaz-y-controles) |
| Arte: medidas, paleta, nombres y lista | [12. Guía de arte y audio](#12-guía-de-arte-y-audio) y [Apéndice F: lista de arte de la demo](#apéndice-f-lista-de-arte-de-la-demo) |
| Arquitectura técnica | [13. Plataforma y arquitectura técnica](#13-plataforma-y-arquitectura-técnica) |
| Requisito que cita tu tarea (RF, RNF) | [14. Requisitos funcionales y prioridades](#14-requisitos-funcionales-y-prioridades) y [15. Requisitos no funcionales](#15-requisitos-no-funcionales) |

## Equipo

| Persona | Responsabilidad propia |
|---|---|
| Mateo | Aprueba los bocetos y lleva la publicación web. Programa y dibuja. |
| Sebastián | Programa y dibuja. |
| Kerly | Recibe e integra el arte de la diseñadora. Programa y dibuja. |
| Santiago | Programa y dibuja. |
| Tatiana Chicaiza (diseñadora) | Protagonista, tilesets y la mayor parte del arte. |

No hay grupos fijos: los programadores rotan por todas las áreas. El reparto de cada semana está en el tablero.

## 1. Resumen ejecutivo

Este documento reúne, en un solo lugar, todo lo que se ha decidido sobre el videojuego que se va a construir: qué es, qué historia cuenta, cómo se juega, qué contenido tendrá, cómo se hace el arte, con qué tecnología se programa y cómo se organiza el equipo. Está escrito para que una persona que se incorpora sin conocer nada del proyecto pueda entender qué se va a hacer y cuál es su parte.

El juego. Es un RPG 2D de aventura con vista cenital, como un Pokémon clásico, ambientado en el centro de Ambato, Ecuador, en febrero, durante la Fiesta de la Fruta y de las Flores. Al terminar el desfile de la avenida Cevallos, la ciudad se contamina y los objetos, plantas y animales mutan. El jugador recorre sectores reales del centro (avenida, parques, centro comercial, mercados), derrota hordas en tiempo real, enfrenta a mutados especiales, subjefes y jefes en combates por turnos, limpia la ciudad y, cuando es posible, purifica a las criaturas para que se vuelvan compañeras.

Para qué. Promover la carrera de Ingeniería de Software de la FISEI en los colegios, difundir la cultura y el patrimonio de Ambato y generar conciencia ambiental: la contaminación es resultado de los hábitos de todos, no de un villano.

Meta inmediata. Entregar el 18 de enero de 2027 un primer avance jugable (la demo) de 60 a 90 minutos, que se ejecuta en el navegador. Incluye 5 sectores del centro, el combate híbrido, la limpieza con índice de restauración, la economía, el inventario, dos tiendas, misiones, un subjefe, un jefe final y las primeras tarjetas de conocimiento verificadas. Las clases, los demás sectores, el audio y los compañeros equipables quedan para fases siguientes, pero todo el juego ya está diseñado en este documento para que las fases futuras no obliguen a rehacer lo anterior.

Equipo. 4 programadores y 1 diseñadora. Puede sumarse un programador más adelante.

### Cómo leer este documento

| Si tu rol es… | Lee primero | Luego |
|---|---|---|
| Cualquier integrante | 1, 2, 3, 7 | 6 (cómo trabajamos) |
| Programación | 8, 10, 13 | 14, 15 y los apéndices A a E |
| Arte | 7.6, 12 y apéndice F | 8 y 9 (para saber qué hay que dibujar) |
| Historia, guion y contenido | 7, 9, 11 | 8.4 y 10.4 |
| Coordinación | 6, 16 a 20 | 3, 14 |

## 2. Descripción del proyecto

### 2.1 Ficha del proyecto

| Concepto | Definición |
|---|---|
| Nombre | Por definir. El nombre interno actual del repositorio es «guaytambo-dex»; el título público se decide después (ver sección 20). |
| Género | RPG de aventura 2D con combate híbrido: tiempo real contra hordas y por turnos contra mutados especiales, subjefes y jefes. |
| Perspectiva | Cenital inclinada (vista 3/4), como un Pokémon clásico: se ven las fachadas de los edificios. |
| Estilo gráfico | Pixel art, tiles de 16×16 píxeles, pantalla base de 480×270. |
| Plataforma | Navegador web primero. Windows queda como segunda salida. No hay versión móvil por ahora. |
| Motor y lenguaje | Godot 4.7.2 estable (versión estándar, no .NET) y GDScript. |
| Idioma | El juego se muestra en español; el código y los nombres de archivos van en inglés. |
| Público | Estudiantes de colegio y público general. |
| Duración de la demo | De 60 a 90 minutos. |
| Dificultad | Un solo modo, pensado para escolares. Se revisa después de la demo. |
| Entrega de la demo | Lunes 18 de enero de 2027. |

### 2.2 Cuatro pilares de diseño

- Explorar y limpiar. Limpiar la ciudad es tan importante como pelear: se recogen residuos, se trapean manchas, se neutralizan focos de contaminación y se restauran elementos del entorno.
- Combate híbrido. Tiempo real con movimiento libre contra hordas, y turnos al estilo Pokémon contra mutados especiales, subjefes y jefes.
- Cultura de Ambato. Lugares reales, comida típica, personajes y datos verificados que el jugador va coleccionando en una guía turística.
- Conciencia ambiental. Las criaturas no son simples enemigos: son consecuencia de malos hábitos y, cuando es posible, se purifican y se vuelven compañeras.

### 2.3 Referencias de sensación

- Pokémon clásico: exploración, vista del mundo, combate por turnos y obtención de criaturas.
- God of War 3: sensación de contundencia del combate en tiempo real (aplicado a escala 2D).
- Super Mario World: el mapa del menú, un mapa ilustrado completo con nodos y caminos.

## 3. Alcance

### 3.1 Dentro del alcance de la demo (18 de enero de 2027)

- Prólogo del desfile y tutorial por mensajes en pantalla (sin cinemática larga).
- Cinco sectores: Avenida Cevallos, Parque Cevallos, Parque Montalvo, Centro comercial Teófilo López y Mercado Modelo.
- Combate en tiempo real con la escoba contra 7 tipos de hordas.
- Combate por turnos contra 3 mutados especiales, un subjefe (Palomón Gris) y un jefe final de dos fases (Gran Moho).
- Purificación básica con cápsulas (sin clase) y registro de las criaturas obtenidas. Los compañeros se registran pero todavía no se equipan.
- Limpieza (recogedor, trapeador, focos, restauración) con índice de restauración por sector y mapa del menú.
- Economía: Esquirlas de Esencia, materiales y Esquirlas Primordiales (se ganan; se gastan desde la fase 2).
- Inventario por categorías, consumibles (Guaytambos y platos típicos) y dos tiendas: el kiosco de Doña Rosita y la tienda de Jambu.
- 6 misiones principales, 5 secundarias, 12 logros y medallas de lugar.
- Bestiario de 12 fichas y 12 tarjetas de conocimiento verificadas, con una guía turística básica.
- Guardado local, puntos de control y reglas de derrota.
- Protagonista a elección: hombre o mujer.
- Versión web publicada y probada en un portátil de gama básica.

### 3.2 Fuera del alcance de la demo (ya diseñado, se construye después)

- Elección de clase y las 4 clases (Nigromante, Mecanicista, Alquimista, Tecnomante).
- Taller de Restauración, Biblioteca, Casa de Montalvo, Catedral, Mercado Central y Mercado Artesanal.
- Audio (música y efectos). La demo no tiene sonido.
- Vestuarios, ciclo de día y noche, radares y señuelos.
- Compañeros equipables, fatiga, afinidad y mejoras.
- Nuevos distritos, versión de Windows y versión móvil.

### 3.3 Fases

| Fase | Contenido principal | Fecha |
|---|---|---|
| 1. Demo | Lo descrito en 3.1. | 18/01/2027 |
| 2. Clases y centro completo | Las 4 clases, Biblioteca y Taller, 5 sectores restantes, audio, vestuarios, ciclo día y noche, radares. | Por definir según el tiempo disponible |
| 3. Compañeros | Compañeros equipables con fatiga, afinidad y mejoras; Santuario completo. | Por definir |
| 4. Expansión | Nuevos distritos y ciudades, con el mismo mensaje ambiental a mayor escala. Depende de la recepción de la demo. | Por definir |

## 4. Motivadores del proyecto

| Motivador | Por qué importa | Cómo lo cumple el juego |
|---|---|---|
| Promover Ingeniería de Software (FISEI) | Mostrar a estudiantes de colegio lo que se puede crear con la carrera. | Es hecho por estudiantes, se juega gratis en el navegador y tiene créditos visibles. |
| Difundir la cultura de Ambato | Dar a conocer lugares, comida y patrimonio de la ciudad. | Sectores reales, platos típicos, tarjetas de conocimiento y una guía turística. |
| Generar conciencia ambiental | Que los jugadores relacionen los malos hábitos con la contaminación. | Cada mutado nace de un hábito; limpiar y purificar es la forma de avanzar. |
| Aprendizaje del equipo | Trabajar con una metodología profesional (Kanban, Git, revisión de código). | Todo el proyecto se gestiona en GitHub con reuniones semanales. |
| Proyecto que puede crecer | Si hay buena recepción, ampliar a más distritos. | El diseño es modular: sectores y contenido son datos, no código. |

## 5. Situación actual

### 5.1 Qué existe hoy (15/12/2026)

- Repositorio en GitHub con la rama develop como base de trabajo. Último avance: 19/11/2026.
- Proyecto base de Godot 4.7.2 con resolución 480×270, tiles de 16×16 y escalado entero.
- Movimiento del jugador (PR 33): cuatro direcciones, ocho animaciones y origen en los pies.
- Datos de combate (PR 34): estructuras para criaturas y ataques, dos criaturas y ocho ataques de prueba y una escena que valida el combate.
- Documentación: README, CONTRIBUTING, REQUISITOS, ARQUITECTURA y GESTION_PROYECTO.
- Organización en GitHub: plantillas de issues y de pull request, etiquetas, tablero de proyecto, ramas protegidas (main y develop) y una revisión automática del título del PR y del nombre de la rama.
- 26 issues del plan anterior.

### 5.2 Qué se reutiliza y qué se reemplaza

| Elemento | Decisión | Motivo |
|---|---|---|
| Movimiento del jugador | Se reutiliza y se amplía | Falta esquiva, defensa, combo y limpieza. |
| Estructuras de datos de criaturas y ataques | Se reutilizan y se adaptan | Sirven para el combate por turnos; se añaden objetos, enemigos y sectores. |
| Tabla de tipos (×2 y ×0,5) | Se descarta como base | El nuevo combate no se apoya en tipos. |
| Imágenes de combate de 64×64 | Se reemplazan | Los tamaños nuevos son 96, 128 y 160 píxeles (sección 12). |
| Documentos del repositorio | Se reescriben desde este documento | Todavía describen 4 zonas y herramientas ecológicas. |
| Los 26 issues anteriores | Se rehacen | El plan cambió; se crean nuevos issues a partir de la sección 14. |

### 5.3 Qué cambió en el plan

El plan original tenía un equipo de 3 personas, cuatro zonas y un combate por turnos con herramientas ecológicas. En diciembre de 2026, con las vacaciones, se convoca a un grupo de 8 o 9 personas y el diseño cambia a lo que describe este documento: una aventura ambientada en el centro de Ambato con combate híbrido, clases, compañeros, economía y una guía turística. Cambian también la historia, las mecánicas y la fecha de entrega.

## 6. Forma de trabajo propuesta

### 6.1 Principios

- Tablero Kanban en GitHub como única fuente de verdad: todo lo que se hace tiene una tarjeta (issue).
- Ciclo de una semana con reunión semanal.
- Tareas asignadas por semana, no todas de una vez, porque el plan cambia y así nadie queda bloqueado.
- Responsables por área, con dueños claros y revisiones cruzadas.
- La diseñadora no usa GitHub: entrega por Drive y un programador incorpora su arte.

### 6.2 Tablero

El [tablero](https://github.com/orgs/Poke-Guaytambo/projects/1) es la única lista de tareas. Entra en la pestaña **Mis tareas**.

| Columna | Significado |
|---|---|
| Backlog | Planificado, todavía no toca. |
| Listo | Toca esta semana y se puede empezar. |
| En curso | Alguien lo está haciendo. Máximo 2 por persona. |
| En revisión | Hay un pull request esperando revisión. |
| Hecho | Fusionado en develop. Al cerrarse la tarea la tarjeta pasa sola. |

### 6.3 Ritmo semanal

Una reunión de 45 minutos, siempre el mismo día y hora, con esta agenda:

- Demostración (15 min): cada persona muestra lo que terminó.
- Tablero (15 min): se revisan bloqueos y se mueven tarjetas.
- Plan (15 min): se asignan las tareas de la semana siguiente y se anota el arte que se necesita con una semana de anticipación.

### 6.4 Horas de dedicación

- Se pide 8 horas por semana como base y 5 como mínimo. La pregunta correcta es «¿cuántas horas puedes garantizar?».
- Se planifica al 70 % de lo declarado, porque siempre hay semanas con menos tiempo.
- La primera semana cuenta como la mitad (instalación y aprendizaje).
- Lo importante es cumplir lo que se prometió. Quien tenga una mala semana avisa antes y se ajusta.
- La carga de cada semana está en el tablero y en el plan de trabajo.

### 6.5 Flujo de Git

| Elemento | Regla |
|---|---|
| Ramas | main solo para versiones (se fusiona desde develop con merge commit). develop es la rama de integración y la rama por defecto. Cada tarea vive en una rama corta que sale de develop. |
| Nombre de rama | tipo/descripcion-corta, por ejemplo feature/movimiento-esquiva o art/tileset-cevallos. |
| Commits | Conventional Commits en español: tipo(alcance): descripción. Ejemplo: feat(combate): agrega la esquiva. |
| Pull request | El título sigue el mismo formato. Se necesita 1 aprobación y que pase el chequeo «convenciones». Se fusiona con squash (en develop). |
| Protecciones | No se puede subir directo a main ni a develop. No hay force-push ni borrado de esas ramas. |
| Quién revisa | Siempre alguien distinto a quien escribió el cambio. |

### 6.6 Definiciones de «listo»

| Definición | Condiciones |
|---|---|
| Listo para empezar (DoR) | Objetivo claro, criterios de aceptación escritos, dependencias resueltas, arte necesario disponible o con placeholder, tamaño de 3 a 8 horas. |
| Terminado (DoD) | Cumple los criterios, probado en el navegador, sin errores en consola, revisado y aprobado, fusionado en develop y con documentación actualizada si cambió una regla. |

### 6.7 Flujo del arte y de integración

La diseñadora no usa GitHub, Git ni Godot: dibuja en LibreSprite, recibe sus pedidos en un documento y entrega por una carpeta compartida de Drive. Kerly recibe su arte, lo sube al repositorio y mueve las tarjetas. Mateo aprueba los bocetos.

| Carpeta de Drive | Para qué |
|---|---|
| 0_Referencias | Paleta, guía de arte y fotos de referencia. |
| 1_Pedidos | Documento con lo que hay que dibujar cada semana. |
| 2_Bocetos/Semana_N | Bocetos que esperan aprobación. |
| 3_Entregas/Semana_N | PNG final y archivo editable. |
| 4_Integrado | Lo que ya está en el juego. |

#### Dónde vive cada cosa en el repositorio

| Carpeta | Contenido |
|---|---|
| game/ | Proyecto de Godot (escenas y scripts). |
| game/assets/ | PNG y JSON ya exportados; Godot los usa desde aquí. |
| art/templates/ | Archivos base de LibreSprite por tipo: personaje 32×32, tile 16×16, criatura de combate (96, 128 o 160), interfaz. |
| art/sources/ | Archivos editables (.lsprite o .aseprite) de cada asset. |
| art/palettes/ | Paleta global de 87 colores (.hex o .gpl) y, si hace falta, variantes por zona o clase. |
| art/art_guide.md | Guía de arte: contorno, luz, nombres. Resume la sección 12. |
| docs/ | Definición del juego, criterios de «hecho» e instalación. Las carpetas de arte aún no existen. |

#### Reglas propias del arte

- Un solo dueño por asset. Git no puede fusionar dos PNG editados a la vez: cada archivo de arte pertenece a una persona por issue.
- El arte va una semana por delante del código. Mientras llega, el código usa placeholders con el mismo nombre de nodo y de animaciones.
- El contrato de animación manda: cada animación lleva un tag con su nombre exacto (idle, walk_down, attack). El código usa esos nombres; nunca se renombran animaciones en el código para compensar un archivo: el ajuste lo hace quien dibujó.
- Boceto antes del pixel final: se publica en el issue y se espera el visto bueno de la persona líder de arte.

#### Flujo de la diseñadora, paso a paso

| Paso | Qué pasa |
|---|---|
| 1. Ver el pedido | Abre el documento de pedidos en 1_Pedidos: archivos, medidas y fecha. |
| 2. Boceto | Lo sube a 2_Bocetos y avisa por el chat. |
| 3. Aprobación | Mateo lo aprueba o pide cambios. |
| 4. Arte final | Dibuja en LibreSprite con la paleta y los nombres indicados. |
| 5. Entrega | Sube PNG y editable a 3_Entregas. |
| 6. Revisión | Kerly o Sebastián aplican la lista de revisión; si algo falla, lo corrige ella. |
| 7. Subida | Quien recibe abre el pull request, integra y mueve la tarjeta a «Hecho». |

#### Flujo del programador, paso a paso

| Paso | Qué hace |
|---|---|
| 1. Actualizar | Hace git pull de la rama develop. |
| 2. Rama | Crea una rama con el número del issue, por ejemplo feature/12-barra-vida. |
| 3. Placeholders | Desarrolla con un nodo que tiene los mismos nombres y animaciones que la plantilla, sin esperar al arte. |
| 4. Revisar el PR de arte | Abre la rama en Godot y comprueba que las animaciones existan con los nombres del contrato y que la hoja esté bien importada. |
| 5. Si algo no coincide | Comenta en el PR de arte; el ajuste lo hace la diseñadora. |
| 6. Integrar | Conecta el SpriteFrames o el AnimatedSprite2D y reemplaza los placeholders. |
| 7. Probar | Prueba en Godot (y en la versión web) y adjunta una captura al PR y al issue. |
| 8. PR de código | Indica el issue que resuelve y cómo se probó. |
| 9. Revisión | Otra persona del equipo lo revisa; al fusionarse, el issue pasa a «Hecho». |

#### Lista de revisión del arte (para cada PR de arte)

- Tamaño exacto según la plantilla (personajes 32×32, tiles 16×16, criaturas de combate 96, 128 o 160 según la sección 12).
- Colores solo de la paleta de art/palettes/.
- Nombres de animación iguales a los tags de LibreSprite y fotogramas completos según el contrato de animación.
- Punto de origen (pivote) igual al de la plantilla.
- Captura del resultado dentro de Godot.

#### Integración del arte en Godot

- Importación: filtro de textura Nearest y sin mipmaps, para que el pixel art se vea nítido. Se guarda en la configuración del proyecto.
- Archivos .import: se versionan junto con los PNG para que todos importen igual.
- Animaciones: desde la hoja y su JSON se arma un SpriteFrames con un nombre por tag. Hay que comprobar en la versión instalada de LibreSprite que el JSON incluya los tags.
- Renderizador: Compatibility, el más liviano y el que usa la versión web.
- Animación por huesos: si hiciera falta, se hace en Godot con Skeleton2D y Bone2D, no en LibreSprite.

### 6.8 Mensaje de mitad de semana

Además de la reunión semanal (6.3), cada persona escribe en el chat a mitad de semana: qué hizo y qué necesita. Si una tarea se atrasa una semana, se conversa y se reasigna sin conflicto.

#### Resumen del flujo completo

Pedido de arte (issue) → boceto aprobado → fotogramas en LibreSprite con tags → exportar PNG y JSON a game/assets → entregar en Drive → Kerly o Sebastián suben (rama y PR) → revisión con la lista → fusionar en develop → integración en Godot → prueba y captura → versión web semanal → issue en «Hecho».

### 6.9 Cómo empezar (lista para quien se incorpora)

- Programadores: crear una cuenta de GitHub y enviar el usuario al coordinador para ser invitado a la organización.
- Programadores: instalar Godot 4.7.2 estable (versión estándar), instalar Git y clonar el repositorio.
- Diseñadora: instalar LibreSprite (gratuito) y abrir la carpeta de Drive que se le comparta. No necesita GitHub.
- Leer las secciones 1, 2, 3 y 7 de este documento, y las que correspondan a tu rol.
- Abrir «Mis tareas» en el tablero y empezar por lo que está en «Listo».

## 7. Historia y mundo

### 7.1 Ambientación

La historia ocurre en Ambato, provincia de Tungurahua, Ecuador, en febrero, durante la Fiesta de la Fruta y de las Flores. El escenario principal es el desfile por la avenida Cevallos: una ciudad llena de personas, música, comparsas, flores y color, con sus carros alegóricos.

### 7.2 Trama

#### Prólogo: «La última celebración»

El protagonista disfruta del desfile entre la multitud. Ve las comparsas y los carros alegóricos y aprende los controles básicos de movimiento y exploración. Es un tramo corto y guiado, en el que la cámara sigue el desfile; no es una cinemática larga.

#### Escena 2: «La transformación»

Al terminar el desfile, el ambiente cambia: aparecen alteraciones en el suelo, vegetación extraña, objetos que se mueven de forma anormal, basura y contaminación. Surgen las primeras criaturas pequeñas, los mutados base. Un guardián de la avenida, Don Segundo, encuentra al protagonista, le explica que las mutaciones se extienden por toda la ciudad y le entrega su primera herramienta, una escoba. Le aclara que no basta con derrotar a los mutados: hay que limpiar las zonas afectadas. El protagonista recibe la misión de limpiar el sector del centro y dirigirse al Parque Cevallos.

Frase candidata para la primera aparición de Don Segundo: «Lo que estás viendo no apareció de la nada. La ciudad lleva demasiado tiempo acumulando algo que nadie quiso enfrentar. Y ahora todo está empezando a cobrar vida.» Función de la escena: introducir la historia, entregar el arma inicial y orientar al jugador.

#### El nivel: el centro de Ambato

El primer nivel es una sucesión de 10 sectores conectados. Cada uno tiene su propio tipo de contaminación, enemigos, objetivos y recompensas. Al limpiar todos, el centro queda restaurado, se celebra una ceremonia y se desbloquea la guía turística del recorrido.

### 7.3 Causa de la contaminación y mensaje

La causa es el mal uso de todas las personas y los malos hábitos, no un villano. La ciudad acumuló descuido y la fiesta fue la gota que derramó el vaso. El mensaje es que esto no ocurre solo en Ambato, sino en todo el mundo, y que cada persona puede evitarlo.

- La Esencia. Cada lugar tiene una «esencia» viva. Los residuos mal manejados la atrapan y la hacen mutar. Al limpiar, la esencia se libera y vuelve al jugador como Esquirlas de Esencia, que es la moneda del juego.
- Cada mutado nace de un hábito. Un papel tirado se vuelve un Volante Rabioso; comida botada se vuelve un hongo. Las fichas del bestiario lo explican (sección 9.3).
- El Líder Hongo no es un villano: es un síntoma, lo acumulado en el mercado.
- Final de la demo: al purificarlo, el mercado revive y el juego muestra que no fue la ciudad sino todos, que el Centro respira, pero que la ciudad es más grande.

### 7.4 Tono

Cercano y juvenil, con humor ligero, educativo y sin jerga. Los regionalismos ecuatorianos se usan en pequeñas dosis. El juego nunca culpa a un grupo concreto (vendedores, vecinos, turistas): habla siempre de hábitos.

### 7.5 Personajes

#### Protagonista

Al empezar, el jugador elige hombre o mujer y escribe un nombre. No hay más variantes de personaje: la apariencia cambia con vestuarios, que son cosméticos puros (no dan ningún bono) y se desbloquean con logros y al elegir clase (sección 9.2). Los vestuarios llegan en la fase 2.

#### Personajes no jugables (NPC)

| Personaje | Dónde está | Papel | Fase |
|---|---|---|---|
| Don Segundo, guardián de la avenida | Inicio de la avenida Cevallos; después aparece donde empieza cada misión | Es el guía: entrega la escoba y 3 cápsulas básicas, explica la misión general y acompaña el tutorial. Es un cuidador que conoce la avenida desde hace años. | 1 |
| Doña Rosita | Kiosco del Parque Cevallos | Vendedora de comida y objetos básicos. Su catálogo crece con la limpieza del parque. | 1 |
| Jambu (nombre provisional) | Centro comercial Teófilo López | Comerciante principal: compra y vende. Es el primo de un personaje de estilo conocido, pero con diseño propio: un jambato humanoide (el jambato es el sapo que da nombre a Ambato). En distritos futuros aparece con otros colores, como la enfermera Joy en Pokémon. | 1 |
| La bibliotecaria | Biblioteca del centro | Guía de la elección de clase y del Taller de Restauración. | 2 |
| Ciudadanos | Avenida y sectores | Personajes de ambientación (multitud del desfile); se resuelven con variantes de color de pocos sprites. | 1 |

| Cuidado con Jambu: su idea parte de una mascota de un lugar real. No se copia su diseño: el personaje debe tener silueta, proporciones y colores propios, basados en el animal real (el jambato es negro con el vientre anaranjado; confirmar con una foto antes de dibujar). Si algún día se quiere usar el diseño original, hay que pedir permiso por escrito. |
|---|

### 7.6 El mundo

#### Geografía real y posición relativa

Los sectores se ubican como en la realidad. Las posiciones salen de OpenStreetMap y del mapa de referencia del equipo (distancias aproximadas respecto del Parque Montalvo). La ciudad real es muy compacta (todo está a unos 450 metros), por lo que el juego comprime las distancias: conserva el orden y las direcciones, no la escala.

| Sector | Posición real aproximada | Tamaño (tiles) | Cruce | Nivel esperado (demo) | Fase |
|---|---|---|---|---|---|
| 1. Avenida Cevallos | Diagonal de suroeste a noreste. El Parque Cevallos queda en su lado noroeste y el Mercado Modelo a unos 60 m al sureste. | 120×34 | 32 s | 1 a 2 | 1 |
| 2. Parque Cevallos | A unos 270 m al este-noreste del Parque Montalvo, junto a la avenida. | 90×51 | 24 s | 3 a 4 | 1 |
| 3. Parque Montalvo | Extremo suroeste del recorrido. Plaza central del trazado histórico. | 90×51 | 24 s | 5 a 6 | 1 |
| 4. Casa de Montalvo | Esquina noroeste del Parque Montalvo (calles Bolívar y Montalvo). | 90×34 | 24 s | n/a | 2 |
| 5. Biblioteca del centro | Unos 60 m al sur del Parque Montalvo, en el extremo suroeste de la avenida. | 60×34 + interior 30×17 | n/a | n/a | 2 |
| 6. Catedral | Frente al parque, unos 70 m al noreste. | 90×51 | 24 s | n/a | 2 |
| 7. Teófilo López (centro comercial) | Noreste del Parque Cevallos, entre ese parque y el Mercado Modelo, cerca de la avenida. | 90×34 + interior 60×17 | 24 s | 6 a 7 | 1 |
| 8. Mercado Central | Unos 420 m al este del Parque Montalvo; es el más al sur de los tres mercados. | 120×51 | 32 s | n/a | 2 |
| 9. Mercado Artesanal | En el centro de la columna de mercados. | 90×51 | 24 s | n/a | 2 |
| 10. Mercado Modelo | El más al norte de los mercados, unos 470 m al este del Parque Montalvo. | 120×51 | 32 s | 7 a 8 | 1 |

| En el juego completo el Mercado Modelo es el último sector, por lo que su dificultad se reajustará. En la demo se juega con el nivel indicado. |
|---|

#### Orden de recorrido

Juego completo: Avenida Cevallos, Parque Cevallos, Parque Montalvo, Casa de Montalvo, Biblioteca, Catedral, Teófilo López, Mercado Central, Mercado Artesanal y Mercado Modelo.

Demo: Avenida Cevallos, Parque Cevallos, Parque Montalvo, regreso a la Avenida, Teófilo López y Mercado Modelo. No hay atajos ni calle de enlace: el jugador vuelve por la avenida, ya limpia y sin enemigos.

#### Conexiones entre sectores

| Sector | Conecta con |
|---|---|
| Avenida Cevallos | Parque Cevallos, Teófilo López y Catedral (bloqueada en la demo) |
| Parque Cevallos | Avenida Cevallos y Parque Montalvo |
| Parque Montalvo | Avenida Cevallos y, bloqueados en la demo, Casa de Montalvo, Biblioteca y Catedral |
| Teófilo López | Avenida Cevallos, Mercado Modelo y, bloqueado en la demo, Mercado Central |
| Mercados | Central con Artesanal, y Artesanal con Modelo |

Una salida bloqueada se cierra con una barrera de contaminación visible. Las conexiones se guardan como datos (identificador del sector de destino y punto de aparición), de modo que añadir un sector nuevo es editar una tabla y no rehacer los mapas. Propuesta: permitir viajar desde el mapa del menú entre sectores ya visitados que tengan banca, para evitar recorridos repetidos.

#### Escala y recorrido

- Pantalla base de 480×270 píxeles: 30×17 tiles de 16 píxeles.
- El jugador camina a 60 px/s (3,75 tiles por segundo), como en un Pokémon clásico. La meta es cruzar un sector en 25 a 40 segundos.
- Demo: unos 23.500 tiles (alrededor de 46 pantallas). Juego completo: unos 44.400 tiles (alrededor de 87 pantallas), de 4 a 5 minutos de punta a punta.
- Los mapas se pintan directamente en Godot con capas de tiles; no se usa Tiled. Cada sector es una escena separada, para que varias personas puedan trabajar sin pisarse.
- Primero se dibuja un boceto en papel de cada sector con ruta, oleadas, focos y banca.
- Estimación de trabajo de mapeo: de 8 a 12 horas por sector; unas 50 horas para la demo.

#### Dos vistas del mapa

- Mapa del menú (como el de Super Mario World): una sola ilustración de 480×270 que muestra todo el centro con sus 10 nodos conectados por caminos. Los sectores bloqueados se ven en gris. Cada sector tiene una versión gris y una de color, y el color se revela según el porcentaje de restauración.
- Vista de juego (como un Pokémon clásico): cenital inclinada, con fachadas visibles y la cuadrícula de 16 píxeles.

#### Contenido de cada sector

| Sector | Ambiente y enemigos | Mecánica y objetivo | Recompensa |
|---|---|---|---|
| 1. Avenida Cevallos | Introducción. Papeles mutados, residuos animados y pequeñas criaturas. | Tutorial de movimiento, ataque, esquiva y limpieza. Sobrevivir a la primera oleada. | Escoba, recogedor y primeras esquirlas |
| 2. Parque Cevallos | Primera zona de exploración. Hongos pequeños, hojas mutadas y criaturas vegetales. | Explorar, recolectar y limpiar puntos de contaminación. Kiosco de Doña Rosita. | Materiales, primeros consumibles y trapeador |
| 3. Parque Montalvo | Palomas pequeñas y plumas mutadas. Subjefe Palomón Gris (por turnos). | Combate especial por turnos. | Compañero paloma, materiales especiales, mayor detección de objetos |
| 4. Casa de Montalvo | Plumas mutadas. Subjefe Pluma Tintada. | Combate especial por turnos. | Compañero y materiales |
| 5. Biblioteca | Refugio con muy poca contaminación. | Libros y grimorios: se elige la clase. Taller de Restauración. | Clase, vestuario de clase y arma inicial |
| 6. Catedral | Mutaciones de elementos ornamentales, flores y materiales del entorno. Subjefe Coloso de Lodo. | Zona de combate especial. | Compañero y materiales (arcilla, cristal) |
| 7. Teófilo López | Centro comercial, zona de transición. Residuos animados, papeles y hongos. | Primer comercio: tienda de Jambu, compra y venta de materiales. Interior seguro con banca. | Acceso a la tienda y prepara la misión de los mercados |
| 8. Mercado Central | Alimentos mutados, insectos y residuos orgánicos. Subjefe Cangrejo Colosal. | Combate y limpieza orgánica. | Bono de defensa y resistencia |
| 9. Mercado Artesanal | Artesanías mutadas. Subjefe Vasija Hueca. | Combate especial. | Compañero y materiales |
| 10. Mercado Modelo | Hongos pequeños por todo el sector, controlados por su líder. Jefe Gran Moho (Líder Hongo). | Limpiar el mercado y vencer al jefe en dos fases. | Compañero de rango superior, Esquirlas Primordiales, restauración completa del centro, guía turística |

## 8. Sistemas de juego

### 8.1 El bucle de juego

Explorar un sector, limpiar los puntos de contaminación, pelear contra las hordas, enfrentar a los mutados especiales, cobrar esquirlas y materiales, gastarlos en tiendas y mejoras, subir de nivel y avanzar al siguiente sector. El índice de restauración conecta todo con el propósito del juego.

### 8.2 Combate en tiempo real (hordas)

Se usa contra hordas y enemigos básicos, que aparecen poco a poco en el camino. Hay movimiento libre, ataques, esquiva, defensa y limpieza durante el combate.

| Acción | Regla |
|---|---|
| Caminar | 60 px/s. Con la defensa activa baja a 30 px/s. |
| Ataque básico | Combo de 3 golpes con daños ×1, ×1 y ×1,4. El tercero empuja al enemigo 16 px. Ventana de combo de 0,4 s y entrada anticipada de 0,15 s. Alcance: un rectángulo de 24×20 px al frente, activo 0,1 s por golpe. |
| Ataque especial (Barrido giratorio) | 360° con radio de 36 px, daño ×1,8, cuesta 10 de energía, recarga de 3 s. Empuja 24 px. |
| Esquiva | Avanza 48 px en 0,2 s, invulnerable 0,2 s, recarga de 0,8 s. |
| Defensa (mantener) | Reduce 50 % el daño frontal. En los primeros 0,15 s es defensa perfecta: daño 0 y aturde 1 s al atacante cuerpo a cuerpo. Se puede quitar si resulta demasiado compleja. |
| Recibir daño | Retroceso de 12 px e invulnerabilidad de 0,6 s (el personaje parpadea). |
| Energía | Se regenera 1 por segundo, tras 2 s sin usarla. |
| Consumible rápido | Se usa en 0,3 s con las teclas 1, 2 y 3. |

#### Comportamiento de los enemigos

- Estados: reposo con patrulla (radio de 48 px a media velocidad), alerta, persecución, ataque y aturdido.
- Detectan al jugador a 96 px. Abandonan la persecución si se aleja más de 160 px durante 3 s.
- Todo ataque se anuncia con un parpadeo de 0,4 s y luego hay 1,2 s de espera.
- Si un enemigo ve al jugador, alerta a los que estén a menos de 64 px.
- Solo causan daño con sus ataques, no por contacto.

| Enemigo | Comportamiento |
|---|---|
| Volante Rabioso (papel mutado) | Embiste 48 px cada 1,8 s. |
| Basurín (residuo animado) | Lento; golpea en arco. |
| Hongüelo (hongo pequeño) | Estático; lanza una nube de esporas de 24 px de radio cada 3 s que causa el estado Esporas. |
| Hojabrava (hoja mutada) | Veloz, en zigzag, con dos mordiscos rápidos. |
| Zarcillo Voraz (criatura vegetal) | Fijo; látigo en línea de 40 px. |
| Palomín (paloma pequeña) | Vuela en círculo y pica en picada. |
| Plumón (pluma mutada) | Mantiene 80 px de distancia y dispara un proyectil recto cada 2 s. |

La arena `scenes/tests/enemy_test.tscn` se ejecuta con **F6** en Godot y muestra la vida y el estado del Volante Rabioso y el daño recibido por el jugador. El Volante fija la dirección al empezar el aviso, embiste 48 px en 0,2 s si el trayecto está libre y deja un residuo visible al morir.

#### Oleadas

- Se activan al entrar a una zona marcada en el mapa.
- Los enemigos nacen fuera de la cámara, uno cada 0,5 s. Máximo de 8 a la vez en pantalla.
- La siguiente oleada empieza 3 s después de despejar la anterior.
- Tamaño por sector: Cevallos, 3 oleadas de 4, 6 y 8; Parque Cevallos, 2 de 6; Parque Montalvo, 3 de 6 a 8; Teófilo López, 2 de 6 a 8; Mercado Modelo, 4 de 8 a 10.
- Al terminar todas las oleadas de un sector se entrega un Guaytambo fresco.

### 8.3 Combate por turnos

Se usa contra mutados especiales, subjefes y jefes. Se ve al jugador de espaldas y al enemigo de frente, con un menú de acciones. Empieza cuando el jugador toca un mutado o cuando este lo ataca; si el ataque es por la espalda, empieza el enemigo.

- Orden: alternado, siempre primero el jugador. No hay variación aleatoria del daño; hay 6 % de golpe crítico (×1,5).
- Daño: (poder del arma + Poder del jugador) × multiplicador − Defensa del enemigo ÷ 2, con un mínimo de 1.
- IA del enemigo: cada enemigo tiene 2 o 3 ataques con probabilidad fija. Los jefes siguen un ciclo de 3 turnos (básico, básico, fuerte ×1,5) y un mensaje anuncia el golpe fuerte para que el jugador pueda defenderse.
- Resultado: al llegar a 0 de vida, un mutado común se derrota. Un subjefe o jefe se purifica automáticamente y pasa al registro de compañeros.
- Transiciones: un destello de 0,5 s entra y sale del combate.

| Acción | Efecto |
|---|---|
| Atacar | Daño ×1, sin costo. |
| Habilidades | En la demo: Barrido fuerte (×1,8, cuesta 10 de energía). Con clase se suman las habilidades de la clase (sección 8.13). |
| Defender | Reduce 50 % el siguiente daño y recupera 5 de energía. |
| Objetos | Usa un consumible y gasta el turno. |
| Purificar | Solo con el enemigo en 30 % de vida o menos. Antes de tener clase requiere una cápsula (sección 8.12). |
| Huir | Solo de mutados comunes y raros: 70 % de éxito. Si falla, se pierde el turno. No se puede huir de subjefes ni de jefes. |

#### Estados alterados

| Estado | Tiempo real | Por turnos | Origen |
|---|---|---|---|
| Lentitud | −30 % de velocidad durante 6 s | −25 % de daño infligido durante 2 turnos | Charcos y baba |
| Esporas | Daño de 2 % de la vida por segundo durante 8 s | Daño por turno | Hongos |
| Aturdimiento | Sin acciones durante 1,5 s | Pierde el turno | Jefes |
| Contaminado | La energía no se regenera durante 10 s | Sin energía extra | Focos de contaminación |

En la demo los estados duran poco y desaparecen solos; el Antídoto restaurador los quita al instante.

### 8.4 Limpieza e índice de restauración

Limpiar la ciudad no es solo derrotar enemigos. Hay cuatro actividades: eliminar mutaciones, limpiar zonas contaminadas, restaurar el entorno y recuperar distritos.

| Punto de limpieza | Se limpia con | Da |
|---|---|---|
| Residuo suelto (bolsas, latas, papeles) | Recogedor (o la herramienta de clase). Tarda 0,4 s por residuo. | Materiales y 2 esquirlas |
| Mancha o charco | Trapeador. Tarda 1 s. | 5 esquirlas y un material |
| Foco de contaminación (barril, montículo, grieta) | Mantener la herramienta 3 s cerca del foco. El foco emite un pulso cada 2 s (daño 6, radio 40 px) que se esquiva; un golpe quita 1 s de progreso. | 30 esquirlas, mucho índice y a veces un plano |
| Elemento restaurable (jardinera, fuente, banca, árbol seco) | Semillas de restauración o material | Cambio visual e índice |

Los enemigos derrotados dejan un residuo que hay que recoger para obtener su material. Un residuo sin recoger no cuenta para el índice.

#### Índice de restauración

| Factor | Peso |
|---|---|
| Enemigos derrotados o purificados | 30 % |
| Residuos y focos limpiados | 30 % |
| Elementos restaurados | 25 % |
| Misiones secundarias del sector | 15 % |

- Cada sector muestra su porcentaje en el menú de mapa; el del distrito es el promedio de sus sectores.
- El sector cambia de gris a color por etapas, al 25, 50, 75 y 100 %.
- Al 100 % del sector se entregan una medalla de lugar y una tarjeta de conocimiento.
- Al 100 % del distrito se abre la ceremonia de restauración y se desbloquea la guía turística.

#### Puntos de limpieza por sector de la demo

| Sector | Residuos | Manchas | Focos | Restaurables |
|---|---|---|---|---|
| Avenida Cevallos | 12 | 4 | 2 | 2 |
| Parque Cevallos | 20 | 8 | 4 | 8 |
| Parque Montalvo | 20 | 8 | 4 | 6 |
| Teófilo López | 14 | 6 | 3 | 4 |
| Mercado Modelo | 24 | 10 | 5 | 8 |

### 8.5 Progresión del jugador

- Nivel: del 1 al 10 en la demo y hasta el 30 en el juego completo. La subida es automática; no se reparten puntos.
- Experiencia necesaria para pasar del nivel n al siguiente: 50 + 25 × (n − 1).

| Estadística | Fórmula |
|---|---|
| Vida | 100 + 12 × (nivel − 1) |
| Energía | 50 + 4 × (nivel − 1) |
| Poder | 10 + 2 × (nivel − 1) |
| Defensa | 5 + 1,5 × (nivel − 1) |
| Purificación | 5 + 1 × (nivel − 1) |

| Fuente de experiencia | XP |
|---|---|
| Enemigo de horda | 4 a 7 |
| Mutado especial | 40 |
| Subjefe | 150 |
| Jefe | 400 |
| Misión secundaria | 60 |
| Misión principal | 150 |
| Sector al 100 % | 100 |

### 8.6 Derrota y guardado

- Al perder (en tiempo real o por turnos): se reaparece en el último punto de control del sector y se pierde el 10 % de las esquirlas que se llevan encima. No se pierden objetos. El enemigo del combate por turnos se reinicia con la vida completa; los ya derrotados no reaparecen.
- Puntos de control: una banca restaurada por sector. Al activarla recupera vida y energía. Se activa limpiándola, lo que la conecta con la restauración.
- Guardado automático: al entrar a un sector, al derrotar a un jefe y al completar una misión. También se puede guardar a mano en una banca.
- Partidas: 3 espacios, guardados en formato JSON dentro del almacenamiento del navegador. Si el jugador borra los datos del navegador o cambia de computador, pierde la partida; el juego debe avisarlo. Exportar e importar partida queda para más adelante.

### 8.7 Reloj del juego

- Un día de juego dura 24 minutos reales (1 minuto real equivale a 1 hora de juego).
- El reloj solo corre en el mundo; se detiene en menús, diálogos y combates por turnos.
- Demo: hora fija de tarde, sin ciclo de día y noche.
- Fase 2: ciclo con 4 tonos de color (amanecer, día, tarde, noche) sin arte extra. Algunos mutados aparecen solo de noche (20:00 a 05:00).
- La fatiga de los compañeros usa minutos de juego jugados, no el reloj.

### 8.8 Economía

La economía usa cuatro recursos, cada uno con un solo papel, para no tener monedas que cumplan funciones parecidas.

| Recurso | Se obtiene de | Se usa para | Comerciable | Fase |
|---|---|---|---|---|
| Esquirlas de Esencia (moneda) | Hordas, mutados, manchas, focos y misiones | Comprar, vender, y como costo de fabricar y mejorar | Sí | 1 |
| Materiales (13 tipos y el Cristal de contaminación) | Residuos que dejan los mutados y puntos de limpieza | Fabricar y mejorar | Se venden por esquirlas | 1 |
| Fragmentos de Mutación | Subjefes (3 a 5 cada uno) | Recetas avanzadas, mejora de nivel 3 en adelante y mejora de compañeros | No | 2 |
| Esquirlas Primordiales | Jefe de distrito (1 a 2) y logros del distrito | Mejora al nivel 4, recetas especiales y desbloqueos | No | 1 se ganan; 2 se gastan |

- La moneda no ocupa espacio en el inventario; se muestra fija en una esquina.
- Los Fragmentos de Mutación y las Esquirlas Primordiales no cuentan entre los 14 materiales: no salen de residuos ni se venden. Se guardan en la pestaña Materiales (apéndice B).
- Las esquirlas sueltas se recogen solas; los materiales se obtienen recogiendo el residuo.
- Ingresos aproximados en esquirlas: enemigo de horda 3 a 8; mutado especial 40 a 80; subjefe 200; jefe 500; residuo 2; mancha 5; foco 30.

### 8.9 Inventario

El inventario se divide en 7 pestañas: Armas, Herramientas, Equipamiento, Consumibles, Materiales, Planos y Objetos de misión (donde también están los coleccionables). Los compañeros tienen su propio menú, el Santuario.

| Regla | Valor |
|---|---|
| Consumibles y materiales | Se apilan. Cada objeto tiene su tamaño de pila y su máximo de pilas (apéndice A.4). |
| Armas, herramientas, equipo, planos y coleccionables | Únicos: no se apilan. |
| Objetos de misión | No se pueden descartar. |
| Inventario lleno | Lo que no cabe no se vende: se queda en el suelo con el aviso «Inventario lleno», la tienda no deja comprar más y las recompensas caen al suelo. |
| Esquirlas | Máximo de 99.999. |
| Equipado activo | 1 arma y 1 herramienta. La tecla Q cambia entre las herramientas que se tengan. |
| Acceso rápido | 3 casillas de consumibles (teclas 1, 2 y 3). Al llegar a 0, la casilla se vacía. |
| Orden | Automático: por categoría y luego por nombre. |

> **Pendiente de implementar:** los límites por pila. Por ahora el juego usa una sola pila de 99 y vende el exceso al 50 % del precio de venta. Antes de hacer el cambio, revisa el apéndice A.4.

### 8.10 Tiendas

Las tiendas desbloquean su catálogo poco a poco al limpiar su sector; no ofrecen todo desde el comienzo. Ninguna vende armas poderosas.

#### Kiosco de Doña Rosita (Parque Cevallos)

| Parque limpio al | Se desbloquea |
|---|---|
| 0 % | Guaytambo fresco, Empanada de viento, Semillas de restauración |
| 25 % | Bebida divertida, Pan de Ambato, Cápsula básica |
| 50 % | Guaytambo maduro, Llapingachos, Guantes de trabajo |
| 75 % | Mascarilla básica, Botas de goma, Escoba de cerdas firmes (+10 % de eficacia), Cápsula reforzada |
| 100 % | Paquete de 3 Guaytambos con descuento y una tarjeta de conocimiento |

#### Tienda de Jambu (Teófilo López)

| Centro comercial limpio al | Se desbloquea |
|---|---|
| 0 % | Guaytambo fresco y maduro, Esencia purificadora pequeña, Semillas de restauración |
| 25 % | Spray desinfectante, Antídoto restaurador |
| 50 % | Esencia purificadora grande, Chochos con tostado |
| 100 % | Paquete de Esencias con descuento y una tarjeta de conocimiento |

Jambu también compra materiales por esquirlas; en la demo es el único uso de los materiales, porque aún no existe el Taller. En la fase 2 sumará los planos de recetas básicas e intermedias a su catálogo. Jambu no vende cápsulas de captura.

### 8.11 Taller de Restauración (fase 2)

Está en la Biblioteca. El jugador fabrica armas, herramientas, consumibles y mejoras con los materiales que recolecta. Cada receta es un plano que se encuentra o se compra, y no todas existen desde el inicio:

| Tipo de receta | Cuándo se desbloquea | Ejemplos |
|---|---|---|
| Básicas | Al abrir el taller | Esencia purificadora pequeña, Semillas, Cápsula básica, Spray |
| Intermedias | Al avanzar por el centro | Cápsula reforzada, Antídoto, Radar nivel 1, segunda arma de clase |
| Avanzadas | Piden Fragmentos de Mutación (de subjefes) | Cápsula especial, Coraza de caparazón, Máquina de Recuperación |
| Especiales | Al derrotar al jefe del distrito (usan Esquirlas Primordiales) | Radar nivel 3, Guaytambo dorado, Atuendo del Restaurador |

La lista completa con ingredientes y para qué sirve cada receta está en el apéndice C.

#### Mejora de armas y herramientas

Cada arma y herramienta tiene 4 niveles. Los niveles 1 y 4 llevan dibujo propio; el 2 y el 3 se resuelven con recolores y detalles.

| Nivel | Costo | Efecto |
|---|---|---|
| 1 | Base | Versión inicial |
| 2 | 5 materiales afines + 100 esquirlas | +20 % de eficacia |
| 3 | 8 materiales + 1 Fragmento de Mutación + 300 esquirlas | +40 % y mejor alcance o capacidad |
| 4 | 12 materiales + 3 Fragmentos + 1 Esquirla Primordial + 800 esquirlas | Desbloquea la habilidad especial de la herramienta |

### 8.12 Captura y purificación

Las criaturas obtenidas son las únicas que pueden ser compañeras. No todos los mutados se pueden obtener, pero todos los subjefes y jefes sí, siempre que se los venza.

#### Antes de tener clase (la demo)

- La acción Purificar necesita que el enemigo tenga 30 % de vida o menos y una cápsula de contención.
- Probabilidad: P = base + bono de la cápsula + mitad de la Purificación del jugador, con un máximo de 95 %. Base: común 60 %, raro 35 %, especial 15 %. Bono: cápsula básica +0, reforzada +15 y especial +30.
- Don Segundo regala 3 cápsulas básicas. Después se compran en el kiosco, se fabrican en el Taller o se ganan de subjefes.
- Desde que se elige una clase, las cápsulas ya no sirven para capturar (la clase tiene su propio método) y se pueden vender.

#### Con clase (fase 2)

| Clase | Cómo obtiene al mutado |
|---|---|
| Nigromante | Extracción de sombra: con el enemigo en 30 % o menos, gasta 20 de energía. La probabilidad usa la misma fórmula sin cápsula. Si falla, pierde el turno. El compañero es la versión sombría. |
| Mecanicista | Desmontaje: al derrotarlo, el mutado suelta 1 pieza segura, 2 al 50 % y 3 al 25 %. Con 3 piezas del mismo mutado se arma una réplica mecánica en el Taller. |
| Alquimista | Purificación con frasco: con el enemigo en 30 % o menos, gasta un Frasco de purificación (se fabrica en el Taller). Tiene un bono propio de +15 %. |
| Tecnomante | Escaneo y compilación: cada escaneo da 34 % del registro del mutado (se acumula entre combates). Con el 100 % del registro y 3 Circuitos se compila el compañero en la Terminal. |

### 8.13 Clases (fase 2)

En la Biblioteca, hacia el nivel 9 o 10, el jugador elige una de cuatro clases. Hasta ese momento usa herramientas genéricas de limpieza. Cada clase tiene identidad visual propia, pero todas comparten el objetivo de devolverle la vida a la ciudad. Elegir clase cambia cómo se interactúa con el mundo: ante una calle contaminada, cada una la limpia de forma distinta.

| Clase | Colores | Idea | Material afín | Cómo limpia una calle |
|---|---|---|---|---|
| Nigromante | Violeta y negro | Purificación de sombras: absorbe la contaminación y la convierte en energía controlada. Magia y control de áreas. | Cristal de contaminación, Esencia orgánica | Absorbe la esencia contaminante |
| Mecanicista | Naranja y gris metálico | Purificación mecánica: máquinas y dispositivos. Daño constante y limpieza de obstáculos. | Chatarra, Vidrio | Retira los residuos con dispositivos |
| Alquimista | Verde y dorado | Purificación natural: fórmulas y mezclas. Especialista en purificar y debilitar. | Esporas, Fibras, Esencia, Semillas | Neutraliza y restaura la vegetación |
| Tecnomante | Azul y cian | Purificación digital: análisis, hologramas y pulsos. Especialista en debilitar y alterar enemigos. | Circuitos, Vidrio | Reinicia las anomalías digitales |

- Cada clase tiene 3 armas, 3 herramientas, 4 habilidades y 2 piezas de equipo (apéndice D).
- La primera habilidad llega al elegir la clase; las otras en los niveles 14, 18 y 22. El nivel máximo es 30.
- La primera arma llega al elegir la clase, la segunda con una receta intermedia y la tercera con una avanzada.
- En combate por turnos las habilidades cuestan lo mismo en energía, y su recarga en turnos es el tiempo en segundos dividido entre 5.
- Al elegir clase se entrega también un vestuario con los colores de esa clase (sección 9.2).

### 8.14 Compañeros

Los compañeros son bonificadores, no luchan. Se guardan en el Santuario de compañeros, desde donde se consultan, se equipan y se mejoran. En la demo solo se registran; el equipamiento llega en la fase 3.

- Una sola ranura, siempre. Se lleva un compañero equipado a la vez.
- Rarezas: común (mutados básicos), raro (mutados con rasgos especiales), especial (subjefes y criaturas poco frecuentes) y legendario (jefe y criaturas únicas). Los duplicados no hacen nada.
- Bonificaciones: pasiva (siempre activa), de apoyo (se activa sola en ciertas situaciones) y especial (se activa al usar una habilidad). Valor base: común 4 %, raro 7 %, especial 10 %, legendario 14 %. El nivel máximo es 10 y cada nivel suma 5 % de la bonificación.
- Fatiga (0 a 100): sube +10 por cada combate por turnos con él equipado y +1 cada 3 minutos de juego. Con 0 a 49 está descansado (bonificaciones al 100 %); con 50 a 79 está cansado (al 50 %); con 80 a 100 está agotado (sin bonificaciones, hay que cambiarlo).
- Recuperación: si no está equipado, baja 2 puntos por minuto de juego (un agotado tarda unos 50 minutos). La Máquina de Cápsula de Recuperación del Santuario lo recupera al instante por esquirlas (unas 40 por cada 50 puntos).
- Afinidad (0 a 100): sube +1 cada 10 minutos con él equipado y sin estar agotado, y más con la Campana de vínculo. En 25, 50, 75 y 100 mejoran sus ayudas; el multiplicador llega a ×1,5 y los raros o superiores desbloquean una ayuda extra. La afinidad es la razón para no cambiar de compañero todo el tiempo.
- Cristal de mejora: sube el nivel máximo del compañero. No hay evolución.
- Variantes por clase: un mismo mutado da compañeros distintos según la clase (por ejemplo gato sombrío, mecánico, restaurado o digital). Para ahorrar arte se resuelven con un sprite base y paletas y efectos por clase.

| Compañero (fuente) | Rareza | Bonificación |
|---|---|---|
| Hongüelo o Moho Rastrero | Común | Pasiva: +4 % de regeneración de energía |
| Gran Volante | Común | Pasiva: +4 % de esquirlas |
| Hoja Alfa | Raro | Pasiva: +7 % de rapidez al limpiar. Apoyo: recoge un residuo cercano cada 20 s |
| Palomón Gris | Especial | Pasiva: +10 % de radio de detección de objetos. Apoyo: marca materiales cercanos. Especial: al usar una habilidad, los resalta |
| Gran Moho | Legendario | Pasiva: +14 % de Defensa. Apoyo: absorbe un golpe cada 30 s. Especial: al usar una habilidad, suelta una nube que debilita |

### 8.15 Dificultad

Hay un solo modo, balanceado para escolares: puntos de control frecuentes y curación abundante. Si la recepción lo pide, se evaluará añadir un modo fácil más adelante.

## 9. Contenido del juego

### 9.1 Misiones

Misión general: «Restaurar el centro de Ambato». Es el arco de los 10 sectores.

#### Misiones principales de la demo

| Misión | Qué hay que hacer | Recompensa |
|---|---|---|
| 1. La última celebración | Prólogo del desfile y controles básicos. | Comienza la transformación |
| 2. Una escoba para empezar | Hablar con Don Segundo y sobrevivir la primera oleada. | Escoba, recogedor, 3 cápsulas básicas, 50 esquirlas |
| 3. El corazón verde | Limpiar los focos del Parque Cevallos. | Trapeador y acceso al Parque Montalvo |
| 4. Alas torcidas | Vencer al Palomón Gris. | Compañero en el registro, Amuleto protector, tarjeta |
| 5. Camino al comercio | Volver a la avenida, llegar a Teófilo López, conocer a Jambu y limpiar 3 focos. Jambu da la pista de que las esporas vienen del Mercado Modelo. | Acceso a la tienda y al Mercado Modelo |
| 6. Limpiar el Mercado Modelo | Limpiar hordas y focos y vencer al Gran Moho. | Esquirlas Primordiales, Medalla del Mercado Modelo, guía turística |

**Asignación y guía.** La misión 2 empieza al hablar con Don Segundo. Desde ahí, al completar una misión la siguiente se asigna sola y se ve en el panel de misiones. Don Segundo no camina: aparece donde empieza cada misión, antes de salir hacia el destino. Hablar con él da la guía y no es obligatorio para avanzar. Más adelante, si el tiempo alcanza, se pueden añadir puestos de periódicos con noticias opcionales que cambien con la limpieza.

#### Misiones secundarias de la demo

| Misión | Dónde | Qué hay que hacer | Recompensa y razón |
|---|---|---|---|
| Piezas del carro alegórico | Cevallos | Recuperar 3 piezas | Esquirlas y XP; enseña los objetos de misión |
| El jardín del kiosco | Parque Cevallos | Restaurar 3 jardineras con semillas | Guaytambos y tarjeta; enseña a restaurar |
| El monumento a Montalvo | Parque Montalvo | Limpiar el monumento | Tarjeta y medalla de lugar; introduce a Juan Montalvo |
| Papeles perdidos | Cevallos y parques | Hallar 5 hojas con datos curiosos | Un plano; enseña a explorar |
| Puestos a salvo | Mercado Modelo | Limpiar 3 puestos de comida | Llapingachos; introduce el mercado |

Fases 2 y 3 (ya previstas): «Las palabras de Montalvo» (libros en la Casa de Montalvo), «El grimorio olvidado» (Biblioteca), «Campanas silenciadas» (Catedral), «Cadena de suministro» (Teófilo López) y «Sabores en peligro» (Mercado Central).

### 9.2 Logros, medallas y vestuarios

Las medallas son recompensas permanentes, no monedas:

| Tipo | Cuándo se da | Para qué sirve |
|---|---|---|
| Medalla de lugar (una por sector) | Al llegar al 100 % del sector | Pequeño bono permanente en ese sector (por ejemplo +10 % de esquirlas) y la entrada completa en la guía |
| Medalla de distrito (Centro de Ambato) | Al completar los 10 sectores | Desbloquea el siguiente distrito y las recetas especiales |
| Medalla de logro | Al cumplir un reto | Vestuarios, Guaytambo dorado o Cristales de mejora |

Los vestuarios son cosméticos puros: no dan ningún bono. Se dibujan en 2 versiones (cuerpo masculino y femenino) como capa sobre el sprite base, por lo que llegan en la fase 2; en la demo los logros se registran y el vestuario se entrega retroactivamente. Los nombres evitan cualquier connotación que pueda ofender y usan temas de la fiesta y la naturaleza.

| Logro | Condición | Recompensa | Fase |
|---|---|---|---|
| Primera limpieza | Limpiar el primer residuo | Capa de Pétalos | 1 (se entrega en 2) |
| Sobreviviente | Superar la primera oleada sin morir | 50 esquirlas | 1 |
| Manos limpias | Limpiar 100 residuos | Bufanda de Mora | 1 (se entrega en 2) |
| Jardinero | Restaurar 20 elementos | 5 Semillas de restauración | 1 |
| Primer purificado | Purificar un mutado | Registro en el Bestiario | 1 |
| Coleccionista de datos | Reunir todas las tarjetas de un sector | Medalla de lugar | 1 |
| Cazador de plumas | Vencer al Palomón Gris sin recibir daño | Amuleto protector | 1 |
| Cocina ambateña | Probar los 5 platos típicos | Corona de Guaytambo | 1 (se entrega en 2) |
| Sin una mancha | Dejar un sector al 100 % | Guaytambo dorado | 2 |
| Restaurador del Centro | Medalla de distrito | Atuendo del Restaurador | 2 |
| Bestiario completo del centro | Registrar todos los mutados del distrito | Cristal de mejora | 3 |
| Compañero fiel | Llegar a afinidad 100 con un compañero | Cinta del Vínculo | 3 |

Otros vestuarios: Chaqueta del Desfile (misión «Piezas del carro alegórico») y los 4 vestuarios de clase, entregados al elegirla: Túnica Sombría (Nigromante), Traje de Ingeniería (Mecanicista), Manto del Herbolario (Alquimista) y Chaqueta Holográfica (Tecnomante), con los colores de cada clase.

### 9.3 Bestiario

Cada ficha tiene nombre, rareza, el hábito que origina al mutado, un consejo real y un estado (visto o purificado). Máximo 200 caracteres. La ficha se abre al ver al mutado y se completa al purificarlo o derrotarlo. Las fichas no culpan a un grupo: hablan de hábitos. Los nombres son propuestas.

| Mutado | Era | Hábito que lo origina | Fase |
|---|---|---|---|
| Volante Rabioso | Papeles y volantes | Tirar papeles a la calle | 1 |
| Basurín | Bolsas y latas | Dejar envases en el suelo | 1 |
| Hongüelo | Hongo | Comida botada y humedad sin limpiar | 1 |
| Hojabrava | Hoja | Restos de poda en aceras y desagües | 1 |
| Zarcillo Voraz | Enredadera | Áreas verdes descuidadas | 1 |
| Palomín | Paloma | Restos de comida en las plazas | 1 |
| Plumón | Pluma | Ensuciar las plazas | 1 |
| Gran Volante (especial) | Papel gigante | Afiches y folletos desechados | 1 |
| Moho Rastrero (especial) | Hongo grande | Comida podrida en los rincones | 1 |
| Hoja Alfa (raro) | Hoja líder | Hojarasca acumulada | 1 |
| Palomón Gris (subjefe) | Paloma | Alimentar de más a las palomas y dejar basura | 1 |
| Gran Moho (jefe) | Hongo | Desperdicio orgánico acumulado en el mercado | 1 |
| Pluma Tintada (subjefe) | Pluma | Papeles y tinta desechados | 2 |
| Vela Llorona | Vela | Residuos de fiestas y celebraciones | 2 |
| Flor Mustia | Flor | Flores y adornos desechados tras las fiestas | 2 |
| Coloso de Lodo (subjefe) | Barro | Alcantarillas tapadas por basura | 2 |
| Fruta Pasada | Fruta | Alimentos desperdiciados | 2 |
| Moscardón | Insecto | Basura orgánica expuesta | 2 |
| Cangrejo Colosal (subjefe) | Cangrejo | Restos de mariscos mal desechados | 2 |
| Vasija Hueca (subjefe) | Vasija | Envases rotos desechados | 2 |

## 10. Interfaz y controles

### 10.1 Controles

Teclado y mando. Como el juego corre en el navegador, las teclas del menú evitan combinaciones que el navegador usa (por eso el inventario es I, no Tab; se prueba en la semana 1).

| Acción | Teclado | Mando (Xbox / PlayStation) |
|---|---|---|
| Mover | W A S D o flechas | Stick izquierdo |
| Interactuar o confirmar | E o Enter | A / ✕ |
| Ataque | J | X / □ |
| Especial | K | Y / △ |
| Esquiva | Espacio | B / ○ |
| Defensa (mantener) | L | RT / R2 |
| Limpiar | H | RB / R1 |
| Cambiar herramienta | Q | LB / L1 |
| Consumibles rápidos | 1, 2, 3 | Cruceta |
| Inventario | I | Cruceta abajo |
| Mapa | M | Select / Create |
| Pausa | Esc | Start / Options |

Las acciones se definen en el Input Map de Godot con nombres en inglés (move_left, attack, dodge, etc.) para que el teclado y el mando funcionen igual. Los botones del mando aparecen solo si se detecta un mando.

### 10.2 Tutorial por mensajes

No hay un tutorial largo. Cada control aparece una sola vez como un mensaje en pantalla, justo cuando se necesita (mover, interactuar, atacar, esquivar, limpiar, cambiar herramienta, especial y defensa, menú y mapa) y queda consultable en el menú de Ayuda.

### 10.3 Menús

| Menú | Contenido | Fase |
|---|---|---|
| Inventario | Las 7 pestañas descritas en 8.9. | 1 |
| Mapa | Mapa ilustrado con los 10 sectores, el porcentaje de restauración de cada uno y la ubicación del jugador. | 1 |
| Misiones | Principal y secundarias, con su objetivo y estado. | 1 |
| Bestiario | Fichas de los mutados vistos o purificados. | 1 |
| Guía turística | Tarjetas de conocimiento reunidas; en la demo se abre al vencer al jefe. | 1 |
| Configuración | Volumen, controles y tamaño de la pantalla. | 1 |
| Compañeros (Santuario) | Registro de criaturas, y desde la fase 3, equipamiento y mejora. | 1 registro, 3 equipamiento |
| Clase | Habilidades y armas de la clase elegida. | 2 |
| Taller | Recetas y mejoras (solo en el taller de la Biblioteca). | 2 |
| Comercio | Tienda de Doña Rosita y de Jambu. | 1 |

### 10.4 Diálogos

- Cuadro de diálogo de 448×64 píxeles en la parte inferior de la pantalla, con 4 líneas de 12 píxeles.
- Máximo de 3 líneas visibles por cuadro y unos 60 caracteres por línea; máximo de 6 cuadros por conversación.
- Retrato de 48×48 píxeles con 3 expresiones (neutral, contento y preocupado) para los NPC con nombre. Don Segundo suma una cuarta, de duda.
- Los textos están en JSON, un archivo por personaje en `game/resources/dialogs/`, con conversaciones con nombre. Así el contenido no depende de quien programa.
- Las formas según el personaje elegido se escriben `{masculino|femenino}`.
- El cuadro de diálogo se instancia desde `res://scenes/ui/dialog_box.tscn` y usa una capa de interfaz fija (`CanvasLayer`). El método `start_dialog(dialog_path, player, conversation)` inicia la conversación, bloquea al jugador si se proporciona y emite la señal `dialog_finished` al finalizar.
- Para exportar el juego hay que incluir `*.json` en el filtro de archivos que no son recursos de Godot.

Ejemplo (Don Segundo, primera conversación): «Eh, tú, jovencito. ¿Estabas en el desfile? Qué bueno, porque aquí ya no hay nadie. Mira cómo se puso la avenida. Esto no es por casualidad: la ciudad lleva años acumulando descuidos. Toma esta escoba; la vas a necesitar.»

## 11. Contenido cultural y verificación

### 11.1 Tarjetas de conocimiento y guía turística

Cada sector entrega 3 tarjetas al completarse: un dato real sobre el lugar (historia, personaje, comida, costumbre). Se reúnen en la guía turística, que enseña la cultura de Ambato. En la demo hay 4 zonas (Avenida y Parque Cevallos cuentan juntas), es decir, 12 tarjetas, cada una con una ilustración de 128×80 píxeles (por sector) y un máximo de 280 caracteres con la fuente citada.

### 11.2 Regla estricta de verificación

| Ningún dato real entra al juego sin verificar. Esto incluye los datos que aparecen en este documento.<br>Dos fuentes como mínimo: una al menos institucional, académica o publicada (municipio, universidad, libro, museo, medio reconocido).<br>Dos personas: quien redacta no es quien verifica.<br>Tres estados: Borrador, Verificada y Rechazada. Solo las tarjetas «Verificada» pasan al juego.<br>Ante la duda, se omite. No se rellena con un dato dudoso.<br>Revisión final: idealmente por un historiador local o por la municipalidad, antes de publicar.<br>Las fechas y los nombres se vuelven a revisar antes de cada entrega. |
|---|

### 11.3 Ficha de una tarjeta

| Campo | Contenido |
|---|---|
| Identificador | Sector y número, por ejemplo cevallos_01. |
| Título | Hasta 40 caracteres. |
| Texto | Hasta 280 caracteres. |
| Fuente 1 y fuente 2 | Nombre y enlace o referencia. |
| Redactor y verificador | Dos personas distintas. |
| Estado | Borrador, Verificada o Rechazada. |
| Fecha de verificación | Día en que se comprobó. |

### 11.4 Temas candidatos (sin verificar)

Estos temas se investigan primero; ninguno es un dato confirmado.

| Sector | Tema candidato | Estado |
|---|---|---|
| Avenida y Parque Cevallos | Origen de la Fiesta de la Fruta y de las Flores; los carros alegóricos; el parque y el personaje que le da nombre. | Por investigar |
| Parque Montalvo | Juan Montalvo y su obra; el monumento. | Por investigar |
| Teófilo López | Qué es el centro comercial y cómo llegó a ser punto comercial. Falta información y referencia. | Por investigar |
| Mercado Modelo | Los mercados de Ambato y su gastronomía. | Por investigar |
| Nombre de Ambato | La relación con el jambato (fuentes científicas lo apoyan), pero el origen exacto del nombre no está confirmado y no debe afirmarse sin una fuente. | Dudoso: solo con fuente firme |

### 11.5 Datos de los mutados

Los consejos del bestiario son prácticos y comprobables (por ejemplo, qué se hace con los residuos orgánicos). Antes de publicarse, cada consejo se revisa con la misma regla de las dos fuentes.

## 12. Guía de arte y audio

### 12.1 Estilo

- Pixel art con contorno de 1 píxel oscuro (no negro puro) y luz que viene desde arriba a la izquierda.
- Paleta global única de 87 colores, definida por la persona líder de arte en la primera semana. Nadie usa colores fuera de la paleta.
- Lo contaminado se ve apagado y verdoso. Lo restaurado se ve saturado, con los colores de la fiesta. Es el recurso visual central del juego.
- Las imágenes se entregan sin escalar, en PNG con transparencia.
- Los fondos y los edificios de un sector comparten tileset; los edificios se dibujan en piezas para armar fachadas distintas.

### 12.2 Medidas

| Elemento | Tamaño (píxeles) | Notas |
|---|---|---|
| Tile base | 16×16 | Una pantalla tiene 30×17 tiles. |
| Protagonista y NPC | 32×32 | Origen en los pies, personaje centrado y con 1 o 2 píxeles libres arriba. Dos cuerpos (masculino y femenino). La colisión es pequeña y va en los pies, así que pasa por puertas de 16. Antes era 16×32; pasó a 32×32 el 20/12/2026 por el boceto de la diseñadora. |
| Fotograma de ataque del jugador | 48×48 | Incluye el arma. |
| Hordas | 16×16 o 24×24 | Criatura vegetal: 32×32. |
| Mutados especiales (en el mundo) | 32×32 | Una imagen y 2 fotogramas de reposo. |
| Combate por turnos: común y raro | 96×96 | Se mira de frente. |
| Combate por turnos: especial y subjefe | 128×128 |  |
| Combate por turnos: jefe | 160×160 |  |
| Jugador de espaldas (combate) | 96×96 |  |
| Fondos de combate | 480×270 | Uno por tipo de lugar (calle, parque, mercado). |
| Retratos | 48×48 | 3 expresiones. |
| Cuadro de diálogo | 448×64 | Fuente de 8 px (gratuita, con tildes y ñ, licencia abierta tipo OFL). |
| Íconos de objetos | 16×16 | Casilla del inventario de 24×24. |
| Íconos de estado | 8×8 o 16×16 |  |
| Medallas | 32×32 |  |
| Ilustración de guía | 128×80 | Una por sector. |
| Barras (vida, energía) | 64×6 |  |
| Compañero | 16×16 en el mundo; 64×64 en el Santuario |  |
| Mapa del menú | 480×270 | Una ilustración con 10 nodos y versión gris/color por sector. |

#### Escala de edificios y escenario

| Elemento | Tamaño (píxeles) |
|---|---|
| Puerta | 16×32 |
| Ventana | 16×16 |
| Piso de edificio (altura) | 48 |
| Kiosco | 48×48 |
| Casa pequeña | 80×80 |
| Edificio de 2 pisos | 96×112 |
| Casa de Montalvo | 128×112 |
| Biblioteca | 160×128 |
| Mercado (fachada) | 192×112 |
| Catedral (fachada) | 256×192 |
| Altura máxima de un edificio | 192 |
| Puesto de mercado | 32×32 (48×40 con toldo) |
| Árbol | 32×48 o 48×64 |
| Banca o jardinera | 32×16 |
| Poste de luz | 16×48 |
| Fuente | 48×48 |
| Monumento a Montalvo | 48×80 |
| Carro alegórico | 128×80 |
| Residuo suelto | 16×16 |
| Contenedor | 16×24 |

Calles: la avenida Cevallos mide 12 tiles de ancho; una calle normal, de 6 a 8; una acera, 2; un camino de parque, 3; un pasillo de mercado, 4. Los objetos se ordenan por profundidad (Y-sort) con el origen en la base.

### 12.3 Reparto del arte

| Quién | Responsable de |
|---|---|
| Diseñadora | Protagonista, tilesets, jefes, mutados especiales y mapa del menú. |
| Los 4 programadores | Don Segundo, Doña Rosita, Jambu, medallas, íconos, objetos del escenario, interfaz, fondos y parte de los enemigos (el reparto de cada semana está en el tablero). |

### 12.4 Calendario del arte para la demo

| Semana | Entrega de arte |
|---|---|
| 1 | Paleta, protagonista (hombre y mujer) y tileset de la Avenida Cevallos. |
| 2 | Tilesets de los dos parques y de las hordas. |
| 3 | Subjefe, jefe, NPC, fondos de combate y tileset de Teófilo López y del mercado. |
| 4 | Íconos, interfaz y pulido. |

### 12.5 Formato y nombres

- PNG, tiras horizontales de fotogramas (spritesheets), sin escalar.
- Nombres en inglés y snake_case: enemy_paper_walk_01.png, tileset_cevallos.png, icon_guaytambo_fresh.png.
- Un tileset base compartido de unos 150 tiles y unos 60 tiles extra por sector.
- Jambu: sprite de 32×32 y retrato de 48×48.

En la demo, el arte de las 7 hordas, el protagonista y la Avenida es el que pone el estándar: si no está listo, el equipo trabaja con placeholders (figuras simples) y se reemplazan después. Las medidas están en el apéndice F.

### 12.6 Audio

- Demo: sin audio.
- Fase 2 (mínimo): 6 pistas de música, 2 jingles y unos 25 efectos de sonido.
- Solo licencias libres (CC0) o hechas por el equipo (LMMS, BeepBox). Formato .ogg. Tres buses de volumen (música, efectos y voces).
- Todo crédito va en assets/CREDITS.md.

## 13. Plataforma y arquitectura técnica

### 13.1 Plataforma: primero la web

La demo se publica como juego web exportado de Godot. Elegimos la web porque la audiencia son estudiantes de colegio: basta un enlace, sin instalar nada, y el equipo puede enseñarlo desde cualquier computador. Se publica en itch.io o en GitHub Pages. Windows queda como segunda salida y no se hace APK por ahora.

| Consecuencia | Qué hacemos |
|---|---|
| Rendimiento | Renderizador Compatibility, juego liviano (pocas partículas y sprites, sin sombras). |
| Primera semana | Probar la exportación web en un portátil de gama baja antes de seguir. |
| Guardado | Vive en el navegador (IndexedDB) y se puede perder. El juego lo avisa. |
| Audio y foco | Pantalla inicial «Pulsa para empezar», que el navegador exige. |
| Teclas | Evitar combinaciones del navegador (Tab, F5, Ctrl). |
| Móviles | No se soportan: se muestra un aviso. |

### 13.2 Herramientas

| Herramienta | Uso |
|---|---|
| Godot 4.7.2 (estándar) | Motor del juego. |
| GDScript | Lenguaje del juego. |
| Git y GitHub | Código, revisión, tablero y publicación. |
| LibreSprite | Pixel art (gratuito). |
| LMMS o BeepBox | Audio (fase 2). |
| Hoja de cálculo | Textos, tarjetas, catálogo de objetos y balance. |
| OpenStreetMap | Referencia geográfica (si se calca un mapa se cita en los créditos). |

### 13.3 Arquitectura del proyecto

- El proyecto de Godot está en la carpeta game/; la documentación está en docs/.
- Recursos de datos (.tres): criaturas, ataques, objetos, recetas, enemigos y sectores son archivos de datos. Añadir contenido es crear un archivo, no tocar código.
- Las hordas de tiempo real heredan de `scenes/enemies/enemy_base.tscn`. Cada instancia recibe un recurso `EnemyData` y una referencia al jugador. La base gestiona la IA, admite los golpes del jugador en la capa física 3 y emite `defeated` con los datos y la posición al morir. Cada enemigo define su propio ataque.
- El recurso `EnemyData` (`resources/enemy_data.gd`) define las estadísticas, recompensas y ataques de los enemigos de ambos modos de combate. Los datos se guardan en `resources/enemies/` y referencian ataques `MoveData` de `resources/moves/`. Los recursos `CreatureData` del prototipo se conservan sin el campo de tipo, al igual que `MoveData`.
- El recurso `ItemData` (`resources/item_data.gd`) define cada objeto: pestaña, precios y efecto. Los datos se guardan en `resources/items/` y el ícono se toma de `assets/icons/icon_<id>.png`. `Inventory.use()` gasta un consumible y emite `item_used`; el sistema que guarda cada estadística aplica el efecto. El menú es `scenes/ui/inventory.tscn` y los objetos del suelo, `scenes/overworld/item_pickup.tscn`.
- Escenas por sector: cada sector es una escena y se conecta con una tabla de salidas por identificador.
- Señales para comunicar sistemas sin acoplarlos.
- Autoloads (singleton): GameState, QuestManager, Inventory, Economy, Restoration y Save.
- Pantalla base de 480×270 con escalado entero.
- Estructura de carpetas, nombres y convenciones: el código va en inglés; los textos del jugador y los documentos, en español.

### 13.4 Resumen de datos que el juego guarda

- Nivel, experiencia y estadísticas del jugador.
- Inventario, esquirlas, equipo activo y planos.
- Misiones: estado y progreso.
- Sectores: porcentaje de restauración, puntos limpiados y oleadas completadas.
- Bestiario, tarjetas, logros, medallas y registro de compañeros.
- Último punto de control, ajustes y tiempo de juego.

## 14. Requisitos funcionales y prioridades

### 14.1 Prioridades

| Nivel | Prioridad | Significado |
|---|---|---|
| 1 | Crítico | Sin esto no hay demo. |
| 2 | Alto | Mejora mucho la demo; se hace si el tiempo alcanza. |
| 3 | Medio | Deseable en la demo; si no se logra, pasa a la fase 2. |
| 4 | Bajo | Mejora menor. |
| 5 | Futuro | Ya diseñado, para fases posteriores. |

### 14.2 Categorías de requisitos

| Código | Categoría |
|---|---|
| RC1 | Mundo y exploración |
| RC2 | Combate en tiempo real |
| RC3 | Combate por turnos |
| RC4 | Limpieza y restauración |
| RC5 | Economía, inventario y tiendas |
| RC6 | Misiones, historia y diálogos |
| RC7 | Progresión y compañeros |
| RC8 | Interfaz y menús |
| RC9 | Contenido cultural |
| RC10 | Plataforma, guardado y calidad |

### 14.3 Lista de requisitos

| ID | Requisito | Prioridad |
|---|---|---|
| RF1.1 | El jugador se mueve en 4 direcciones con animación y colisiones, y la cámara lo sigue dentro de los límites del sector. | 1 |
| RF1.2 | Cinco sectores jugables con tiles, colisiones y orden por profundidad. | 1 |
| RF1.3 | Transición entre sectores con una tabla de conexiones; las salidas no construidas se bloquean con una barrera. | 1 |
| RF1.4 | Prólogo del desfile, transformación y primera misión. | 2 |
| RF1.5 | Viaje rápido desde el mapa entre sectores visitados. | 4 |
| RF2.1 | Combo de 3 golpes, especial, esquiva y defensa con los valores de 8.2. | 1 |
| RF2.2 | Siete tipos de hordas con su IA y oleadas por sector. | 1 |
| RF2.3 | Daño recibido, retroceso, invulnerabilidad y estados alterados. | 1 |
| RF2.4 | Defensa perfecta. | 4 |
| RF3.1 | Pantalla de combate por turnos con las 6 acciones. | 1 |
| RF3.2 | Tres mutados especiales, un subjefe (Palomón Gris) y un jefe de 2 fases (Gran Moho). | 1 |
| RF3.3 | Purificación con cápsulas, con probabilidad según la regla y registro de la criatura. | 1 |
| RF3.4 | Derrota: reaparece en el punto de control y pierde 10 % de las esquirlas. | 1 |
| RF4.1 | Puntos de limpieza (residuo, mancha, foco, restaurable) con herramientas. | 1 |
| RF4.2 | Índice de restauración por sector con cambio visual por etapas. | 1 |
| RF4.3 | Mapa del menú con porcentajes y sectores bloqueados. | 1 |
| RF4.4 | Puntos de control (bancas) y guardado. | 1 |
| RF5.1 | Cuatro recursos y su obtención. Las Primordiales se ganan pero no se gastan. | 1 |
| RF5.2 | Inventario de 7 pestañas con pilas limitadas por objeto y acceso rápido. | 1 |
| RF5.3 | Kiosco y tienda de Jambu con catálogo que se desbloquea con el porcentaje de limpieza. | 1 |
| RF5.4 | Consumibles con sus efectos y duración. | 1 |
| RF5.5 | Taller de Restauración y recetas. | 5 |
| RF5.6 | Mejora de armas y herramientas a 4 niveles. | 5 |
| RF6.1 | Seis misiones principales y cinco secundarias con seguimiento y recompensas. | 1 |
| RF6.2 | Diálogos con retrato, cargados desde datos. | 1 |
| RF6.3 | Doce logros y medallas de lugar. | 2 |
| RF7.1 | Nivel, experiencia y estadísticas del jugador. | 1 |
| RF7.2 | Santuario con el registro de compañeros (sin equipar). | 2 |
| RF7.3 | Compañeros equipables con fatiga, afinidad y mejora. | 5 |
| RF7.4 | Cuatro clases con armas, herramientas y habilidades. | 5 |
| RF8.1 | Menús de inventario, mapa, misiones, bestiario, guía y configuración. | 1 |
| RF8.2 | Mensajes de tutorial una sola vez y menú de Ayuda. | 1 |
| RF8.3 | Soporte de teclado y mando, con las acciones definidas. | 1 |
| RF9.1 | Bestiario de 12 fichas con consejo real verificado. | 2 |
| RF9.2 | Doce tarjetas verificadas con dos fuentes. | 2 |
| RF10.1 | Exportación web y publicación. | 1 |
| RF10.2 | Tres espacios de guardado con aviso de pérdida. | 2 |
| RF10.3 | Audio mínimo. | 5 |
| RF10.4 | Ciclo de día y noche. | 5 |
| RF10.5 | Vestuarios cosméticos. | 5 |

## 15. Requisitos no funcionales

| ID | Requisito |
|---|---|
| RNF1 | Rendimiento: se ejecuta en un navegador moderno (Chrome, Firefox, Edge) en un portátil básico a 30 FPS o más. |
| RNF2 | Carga: el juego web pesa lo mínimo posible y carga en menos de 15 segundos con una conexión normal. |
| RNF3 | Idioma: todo el texto visible está en español, con tildes y ñ. |
| RNF4 | Accesibilidad: los textos se leen bien con la fuente elegida; no se depende solo del color para transmitir información; el volumen se ajusta. |
| RNF5 | Mantenibilidad: el contenido (criaturas, objetos, sectores) está en archivos de datos, no en código. |
| RNF6 | Calidad del código: convenciones del repositorio, revisión obligatoria y sin errores en la consola. |
| RNF7 | Portabilidad: el mismo proyecto se exporta a la web y a Windows. |
| RNF8 | Veracidad: todo dato cultural está verificado según la sección 11. |
| RNF9 | Licencias: todo recurso externo tiene licencia abierta y figura en los créditos. |
| RNF10 | Edad: el contenido es apto para escolares; el tono no culpa a ningún grupo. |

## 16. Recursos

### 16.1 Personas

| Recurso | Cantidad | Detalle |
|---|---|---|
| Integrantes | 5 | 4 programadores y 1 diseñadora; puede sumarse un programador. |
| Programadores | 4 | Rotan por todas las áreas y también dibujan. |
| Diseñadora gráfica | 1 | Solo arte, sin GitHub. |
| Horas por persona | 5 mínimas, 8 base | Se planifica al 70 %. |
| Capacidad semanal estimada | Unas 32 horas de programación | Se ajusta cuando se confirmen personas y horas. |

### 16.2 Herramientas y servicios (todos gratuitos)

- Godot 4.7.2, Git y GitHub (repositorio público, tablero y automatizaciones).
- LibreSprite y una cuenta de GitHub para el equipo de arte.
- itch.io o GitHub Pages para publicar la versión web.
- Una hoja de cálculo compartida para textos y catálogos.

### 16.3 Estimación de trabajo (para repartir)

| Área | Trabajo | Horas aprox. |
|---|---|---|
| Mapeo | 5 sectores de la demo (unos 23.500 tiles) | 50 |
| Combate | Tiempo real, turnos, IA y estados | 70 a 90 |
| Sistemas | Inventario, economía, tiendas, guardado y misiones | 60 a 80 |
| Interfaz | Menús, diálogos y mapa | 40 a 50 |
| Contenido | Diálogos, tarjetas, bestiario y balance | 40 a 50 |
| Arte | Tilesets, personajes, hordas, jefes, íconos y marcos | Diseñadora y programadores |
| Integración y pruebas | Web, revisión y pruebas con jugadores | 30 a 40 |

Son cifras de referencia, no compromisos. Se afinan cuando se confirmen los integrantes.

## 17. Cronograma, hitos y plazos

Hoy es el 15 de diciembre de 2026 y la entrega es el 18 de enero de 2027: unas 5 semanas, con los feriados de fin de año encima. Por eso se planifica al 70 % y se recorta contenido antes de arriesgar la fecha.

### 17.1 Plan por semanas (propuesta)

| Semana | Fechas | Meta | Entregables clave |
|---|---|---|---|
| 0 | 15 al 21/12 | Arranque | Confirmar equipo; instalar herramientas; crear tablero e issues; probar exportación web; definir la paleta de arte. |
| 1 | 22 al 28/12 | Base | Movimiento completo (esquiva, defensa, combo); avenida con arte provisional; protagonista; tutorial; guardado básico. |
| 2 | 29/12 al 04/01 | Núcleo de combate | Hordas y oleadas; limpieza y puntos de limpieza; inventario; esquirlas; Parque Cevallos. |
| 3 | 05 al 11/01 | Contenido | Combate por turnos, Palomón Gris, Parque Montalvo, tiendas, Teófilo López y misiones. |
| 4 | 12 al 17/01 | Cierre | Mercado Modelo y Gran Moho; índice y mapa; tarjetas verificadas; pruebas; congelar novedades 2 días antes. |
| Entrega | 18/01/2027 | Demo | Versión web publicada, con el equipo mostrando el juego. |

| Las fechas son una propuesta: el calendario definitivo se ajusta con el número real de personas y horas que se confirmen. No se pedirá más de lo que cada persona garantice. |
|---|

### 17.2 Hitos

| Hito | Fecha objetivo | Criterio |
|---|---|---|
| H1: equipo y herramientas | 21/12/2026 | Todos con GitHub, Godot o editor de arte; tablero creado. |
| H2: avenida jugable | 28/12/2026 | Se puede cruzar la avenida, pelear y limpiar con arte provisional. |
| H3: primer sector completo | 04/01/2027 | Parque Cevallos con oleadas, limpieza e índice. |
| H4: combate completo | 11/01/2027 | Turnos, subjefe y Teófilo López funcionando. |
| H5: contenido completo | 15/01/2027 | Mercado Modelo y jefe; congelar nuevas funciones. |
| H6: entrega | 18/01/2027 | Demo publicada y probada. |

### 17.3 Pruebas con jugadores

Una vez la demo está estable, se hacen pruebas con 5 a 10 estudiantes ajenos al proyecto: se observa sin ayudar, se anota dónde se pierden y se corrige la dificultad. Esto puede ocurrir antes de la entrega si el tiempo lo permite, o inmediatamente después.

## 18. Riesgos y supuestos

### 18.1 Supuestos

- Participan 4 programadores y 1 diseñadora, con unas 8 horas por semana (mínimo de 5).
- La diseñadora y los programadores que dibujan entregan arte con una semana de adelanto.
- Godot 4.7.2 exporta a la web con rendimiento aceptable (se verifica en la semana 1).
- El repositorio y las reglas de ramas se mantienen como están.
- Se puede acceder a fuentes confiables (municipio, bibliotecas, historiadores) para las tarjetas.
- La demo es un avance y no el juego completo.

### 18.2 Riesgos

| Riesgo | Probabilidad | Impacto | Respuesta |
|---|---|---|---|
| Falta de tiempo hasta el 18/01 (fiestas) | Alta | Alto | Planificar al 70 %; recortar la lista de prioridad 3 y 4; congelar nuevas funciones 2 días antes. |
| El equipo trabaja menos horas de las prometidas | Media | Alto | Pedir horas garantizadas; reasignar semanalmente; límite de 2 tareas por persona. |
| El arte llega tarde | Media | Alto | Usar placeholders; pedir con una semana de adelanto; paleta fija desde el inicio. |
| La versión web va lenta o falla | Media | Alto | Probar en la semana 1 en un portátil básico; reducir efectos; alternativa: Windows. |
| Conflictos de código | Media | Medio | Escenas por sector, ramas cortas, revisión cruzada. |
| Datos culturales erróneos | Media | Alto | Regla de verificación de la sección 11; omitir ante la duda. |
| Alcance demasiado grande | Alta | Alto | Demo de solo 5 sectores; las clases y el resto, en fases posteriores. |
| Pérdida de partidas en el navegador | Media | Medio | Avisar al jugador; exportar o importar partida más adelante. |
| Problemas legales con el nombre o la mascota | Media | Alto | No usar «Poke» en el título; diseño propio de Jambu; revisar licencias. |
| Dificultad mal ajustada para escolares | Media | Medio | Puntos de control frecuentes y curación abundante; pruebas con estudiantes. |
| Cansancio del equipo y abandono | Media | Alto | Reuniones cortas; reconocer lo hecho; reparto realista. |

### 18.3 Reglas para recortar sin perder la entrega

Si el calendario se aprieta, se recorta en este orden: (1) misiones secundarias, (2) logros y tarjetas extra, (3) el Parque Montalvo reducido a una zona más pequeña, (4) la defensa perfecta y el viaje rápido, (5) el segundo estado alterado. No se recortan: el movimiento, el combate en tiempo real, la limpieza, el jefe final y la versión web.

## 19. Costos y beneficios

### 19.1 Costos

El proyecto no tiene presupuesto de dinero. Todo el software es gratuito y el trabajo es voluntario o académico. El costo real es tiempo del equipo.

| Concepto | Costo |
|---|---|
| Software (Godot, Git, GitHub, editores) | $0 |
| Publicación web (itch.io o GitHub Pages) | $0 |
| Trabajo del equipo | Unas 32 horas semanales de programación |
| Dominio propio o tienda de pago (opcional, más adelante) | Por decidir |

### 19.2 Beneficios

- Una herramienta de promoción de la carrera que los estudiantes de colegio prueban en su navegador.
- Difusión del patrimonio y la gastronomía de Ambato.
- Concienciación ambiental sobre malos hábitos concretos.
- Experiencia real de trabajo en equipo con metodología profesional para todos los integrantes.
- Un portafolio público que sirve para la universidad y para el futuro profesional.
- Una base sólida para ampliar el juego a más distritos si la recepción es buena.

### 19.3 Estados financieros

No aplican: no hay ingresos ni gastos monetarios. Si más adelante se decide vender, aceptar donaciones o auspicios, se agregará una sección financiera.

## 20. Decisiones pendientes

| Tema | Estado |
|---|---|
| Nombre del juego (el actual es provisional; «Poke» puede chocar con una marca registrada). | Por definir |
| Día y hora de la reunión semanal. | Por definir |
| Nombre y diseño final de Jambu, y apariencia del kiosco. | Por definir |
| Información real y referencias de Teófilo López. | Por investigar |
| Recorrido exacto de la avenida Cevallos y calles del centro. | Por hacer |
| Cinemática larga del desfile. | Después de la demo |
| Plan de pruebas con estudiantes. | Por definir |
| Aspectos legales: nombre, mascota, créditos y licencias. | Por revisar |
| Cantidad final de vestuarios y arte del mapa. | Por definir |
| Si se hace un modo fácil. | Después de las pruebas |

## 21. Glosario

| Término | Explicación |
|---|---|
| Afinidad | Nivel de vínculo de un compañero con el jugador (0 a 100); mejora sus bonificaciones. |
| Autoload | Script o escena de Godot que está siempre cargado y es accesible desde cualquier lugar. |
| Banca | Punto de control de un sector; al restaurarla permite guardar y recuperar vida. |
| Bestiario | Registro con la ficha de cada mutado y el hábito que lo originó. |
| Boss, jefe y subjefe | Mutados grandes que se combaten por turnos. Se purifican automáticamente al vencerlos. |
| Cápsula de contención | Objeto que permite purificar y registrar a un mutado antes de tener clase. |
| Compañero | Criatura purificada que da una bonificación al jugador. |
| Compatibility | Renderizador de Godot más liviano y compatible con la web. |
| Conventional Commits | Convención de mensajes de commit: tipo(alcance): descripción. |
| DoD y DoR | Definiciones de «terminado» y de «listo para empezar» de una tarea. |
| Esencia | Fuerza vital de un lugar, atrapada por los residuos. |
| Esquirlas de Esencia | Moneda del juego. |
| Esquirlas Primordiales | Recurso raro que dan los jefes de distrito. |
| Fatiga | Cansancio de un compañero equipado (0 a 100). |
| Foco de contaminación | Punto del escenario que emite pulsos dañinos y que se neutraliza manteniendo la herramienta. |
| Fragmentos de Mutación | Recurso que dan los subjefes. |
| Guaytambo | Fruta similar al durazno; el principal consumible de curación. |
| Horda | Grupo de enemigos básicos que se combaten en tiempo real. |
| Índice de restauración | Porcentaje de limpieza de un sector o distrito. |
| Integrador | Persona que revisa y coloca arte o código en el proyecto cada semana. |
| Jambato | Sapo negro con el vientre anaranjado, relacionado con Ambato. |
| Kanban | Método visual de trabajo con columnas para el flujo de tareas. |
| Mutado | Objeto, planta o animal alterado por la contaminación. |
| Pixel art | Estilo gráfico hecho píxel por píxel. |
| Placeholder | Imagen o sonido provisional que se reemplaza después. |
| Plano | Objeto que contiene una receta del Taller. |
| Pull request (PR) | Solicitud de fusionar una rama en otra para que alguien la revise. |
| Purificación | Convertir a un mutado en compañero. |
| Resource (.tres) | Archivo de datos de Godot. |
| Sector | Cada una de las 10 zonas del centro de Ambato. |
| Spritesheet | Imagen con varios fotogramas de una animación en fila. |
| Tile y tileset | Cuadrado de 16×16 píxeles con el que se construyen los mapas; conjunto de ellos. |
| Vestuario | Cambio cosmético de apariencia, sin bonos. |
| Y-sort | Orden de dibujo por posición vertical, para que los objetos se tapen bien. |

## 22. Referencias

| Nombre | Ubicación |
|---|---|
| Repositorio del proyecto | github.com/Poke-Guaytambo/guaytambo-dex |
| Documentos del repositorio (README, CONTRIBUTING, REQUISITOS, ARQUITECTURA, GESTION_PROYECTO) | Carpeta docs/ del repositorio (desactualizados respecto de este documento) |
| Documentación de Godot 4 | docs.godotengine.org |
| OpenStreetMap (referencia geográfica) | openstreetmap.org (citar en los créditos si se calca el mapa) |
| Estudios sobre el jambato | PeerJ y la Lista Roja de la UICN (por revisar y citar con precisión antes de usar) |
| Referencias de sensación de juego | Pokémon clásico (combate por turnos y mundo), Super Mario World (mapa del menú), God of War 3 (peso del combate) |
| Archivos anteriores del equipo (plan anterior) | Carpeta Poke_Guaytambo (Excel y documentos del plan anterior; no corresponden a este plan) |

## Apéndice A: catálogo de objetos

Todo objeto tiene una razón de existir. Los precios son «compra / venta» en Esquirlas de Esencia; «—» significa que no se compra o no se vende.

### A.1 Consumibles

| Objeto | Efecto | Dónde se obtiene | Compra / venta |
|---|---|---|---|
| Guaytambo fresco | +30 de vida. Fruta parecida al durazno, verde claro. | Kiosco, Jambu, recompensas de oleadas | 20 / 8 |
| Guaytambo maduro | +80 de vida. Naranja rosado. | Kiosco (50 %), Jambu, Taller | 50 / 20 |
| Guaytambo dorado | +200 de vida. Amarillo dorado. | Logro «Sin una mancha» y Taller (especial) | — / 100 |
| Empanada de viento | +25 de vida y +10 % de velocidad durante 3 minutos. | Kiosco | 30 / 12 |
| Bebida divertida | +25 de energía. | Kiosco (25 %) | 25 / 10 |
| Llapingachos | +50 de vida y +10 % de defensa durante 5 minutos. | Kiosco (50 %), misión «Puestos a salvo» | 60 / 25 |
| Pan de Ambato | +20 de vida y +20 de energía. | Kiosco (25 %) | 35 / 14 |
| Chochos con tostado | +10 % de poder durante 5 minutos. | Jambu (50 %) | 45 / 18 |
| Esencia purificadora (pequeña / grande) | Recupera vida y energía (pequeña: 40 y 20; grande: 100 y 50). | Jambu, Taller | 40 / 15; 100 / 40 |
| Antídoto restaurador | Quita todos los estados alterados. | Jambu (25 %), Taller | 45 / 18 |
| Semillas de restauración | Restauran un elemento del escenario. | Kiosco, Jambu, Taller | 15 / 6 |
| Cápsula de contención (básica / reforzada / especial) | Permite purificar un mutado antes de tener clase. Bono: +0 / +15 / +30. Después de elegir clase solo se vende. | Básica: Don Segundo, kiosco, Taller. Reforzada: kiosco (75 %), Taller. Especial: Taller, subjefes | 60 / 20; 150 / 50; Taller |
| Dulce de experiencia | Da experiencia a un compañero. | Misiones y Taller | — / 30 |
| Campana de vínculo | Acelera la afinidad de un compañero. | Logros y misiones | — / 40 |
| Cristal de mejora | Sube el nivel máximo de un compañero. | Logro del bestiario y Taller (avanzada) | — / 150 |
| Radar de mutaciones (nivel 1 a 3) | Muestra mutados raros cercanos. | Taller | — |
| Lupa de anomalías | Revela puntos de limpieza ocultos. | Taller | — |
| Señuelo de esencias | Atrae a un mutado concreto. | Taller | — |
| Paquete de 3 Guaytambos / de Esencias | Descuento por completar el kiosco o la tienda. | Kiosco y Jambu (100 %) | Con descuento |

### A.2 Herramientas genéricas (antes de elegir clase)

| Objeto | Función | Obtención |
|---|---|---|
| Escoba | Arma básica (poder 6). | Don Segundo, misión 2 |
| Recogedor | Recoge residuos sueltos. | Don Segundo, misión 2 |
| Trapeador | Limpia manchas. | Misión 3, Parque Cevallos |
| Spray desinfectante | Elimina esporas en una zona pequeña y las protege 30 s. | Jambu (25 %), Taller. Compra / venta: 55 / 22 |
| Escoba de cerdas firmes | +10 % de eficacia. | Kiosco (75 %) |

### A.3 Equipamiento (2 casillas: prenda y accesorio)

| Pieza | Casilla | Efecto | Obtención |
|---|---|---|---|
| Guantes de trabajo | Accesorio | +5 % de velocidad al limpiar. | Kiosco (50 %) |
| Mascarilla básica | Prenda | Reduce la duración de Esporas. | Kiosco (75 %) |
| Botas de goma | Prenda | Inmunidad a Lentitud por charcos. | Kiosco (75 %) |
| Chaleco reflectante | Prenda | +10 % de defensa. | Taller (intermedia) |
| Mascarilla filtrante | Prenda | Inmunidad a Esporas. | Taller (intermedia) |
| Amuleto protector | Accesorio | +5 % de vida. | Misión «Alas torcidas» |
| Capa de plumas | Prenda | +10 % de esquiva. | Taller (intermedia) |
| Coraza de caparazón | Prenda | +20 % de defensa. | Taller (avanzada) |

### A.4 Límites por pila

Valores iniciales; se ajustan con el balance. Ningún máximo puede ser menor que lo que pida una receta.

| Grupo | Objetos | Por pila × pilas | Máximo |
|---|---|---|---|
| Consumibles comunes | Guaytambo fresco, Semillas de restauración | 20 × 3 | 60 |
| Consumibles normales | Guaytambo maduro, Empanada de viento, Bebida divertida, Pan de Ambato, Llapingachos, Chochos con tostado, Esencia purificadora pequeña, Antídoto restaurador, Cápsula básica | 10 × 3 | 30 |
| Consumibles valiosos | Guaytambo dorado, Esencia purificadora grande, Cápsulas reforzada y especial, Dulce de experiencia, Campana de vínculo, Cristal de mejora, Señuelo de esencias | 5 × 2 | 10 |
| Materiales comunes | Esporas, Fibras, Esencia orgánica, Semillas alteradas, Plumas, Cera, Chatarra, Vidrio, Pulpa de papel, Tinta, Circuitos, Arcilla | 50 × 3 | 150 |
| Materiales y recursos raros | Fragmento de caparazón, Cristal de contaminación, Fragmento de Mutación, Esquirla Primordial | 10 × 2 | 20 |
| Únicos | Armas, herramientas (incluido el Spray desinfectante), equipamiento, planos, Radar de mutaciones, Lupa de anomalías y objetos de misión | 1 | 1 |

- Primero se completa la pila abierta y lo que sobra pasa a otra: con 90 de 99, al recoger 19 quedan 99 y 10.
- Los paquetes de las tiendas no tienen límite propio: entregan los objetos sueltos.

## Apéndice B: materiales y botín

Hay 14 materiales (13 comunes y el Cristal de contaminación). Todos tienen uso en alguna receta del apéndice C. En la demo se venden a Jambu por esquirlas; los precios de venta son de 2 a 12 esquirlas.

| Material | Procede de | Para qué sirve |
|---|---|---|
| Esporas mutadas | Hongos | Antídotos, Spray y habilidades del Alquimista |
| Fibras vegetales | Hojas y plantas mutadas | Semillas, prendas y mejoras |
| Esencia orgánica | Hongos y plantas | Esencias purificadoras y cápsulas |
| Semillas alteradas | Plantas | Semillas de restauración |
| Plumas | Palomas y plumas mutadas | Capa de plumas y señuelos |
| Cera | Velas y residuos | Antídotos y sellos |
| Chatarra metálica | Residuos animados | Armas y piezas del Mecanicista; Máquina de Recuperación |
| Fragmentos de vidrio | Residuos | Lupas, cápsulas reforzadas y habilidades del Tecnomante |
| Pulpa de papel | Papeles mutados | Cápsula básica |
| Tinta alterada | Papeles y volantes | Cápsula básica y planos |
| Circuitos deteriorados | Residuos electrónicos | Máquina de Recuperación y clon del Tecnomante |
| Arcilla | Coloso de Lodo y barro | Cápsula reforzada y cerámica |
| Fragmento de caparazón | Cangrejo Colosal | Coraza de caparazón |
| Cristal de contaminación | Focos de contaminación | Habilidades del Nigromante; cápsulas reforzadas |

Además hay dos recursos especiales, que no cuentan entre los 14 materiales y no se venden:

| Recurso | Procede de | Para qué sirve | Fase |
|---|---|---|---|
| Fragmento de Mutación | Subjefes (3 a 5 cada uno) | Recetas avanzadas, mejoras de nivel 3 en adelante y mejora de compañeros | 2 |
| Esquirla Primordial | Jefe de distrito (1 a 2) y logros del distrito | Mejora al nivel 4, recetas especiales y desbloqueos | Se gana en la 1; se gasta en la 2 |

## Apéndice C: recetas del Taller de Restauración

Fase 2. Cada receta es un plano. Los costos son orientativos y se ajustan con el balance.

| Nivel | Receta | Ingredientes | Para qué sirve |
|---|---|---|---|
| Básica | Esencia purificadora pequeña | 1 Esencia orgánica + 1 Fibra | Curar |
| Básica | Semillas de restauración ×3 | 2 Semillas alteradas + 1 Fibra | Restaurar elementos |
| Básica | Cápsula básica | 2 Pulpa de papel + 1 Tinta + 1 Esencia orgánica + 30 esquirlas | Purificar mutados |
| Básica | Spray desinfectante | 1 Esporas + 1 Esencia orgánica | Eliminar esporas |
| Básica | Guaytambo maduro ×2 | 2 Guaytambos frescos + 1 Semilla | Curar |
| Intermedia | Esencia purificadora grande | 3 Esencia orgánica + 1 Fibra | Curar mucho |
| Intermedia | Antídoto restaurador | 2 Cera + 2 Esencia orgánica | Quitar estados |
| Intermedia | Cápsula reforzada | 2 Arcilla + 1 Vidrio + 1 Cristal de contaminación + 80 esquirlas | Purificar con más probabilidad |
| Intermedia | Radar de mutaciones nivel 1 | 2 Circuitos + 1 Vidrio + 40 esquirlas | Ubicar mutados |
| Intermedia | Lupa de anomalías | 2 Vidrio + 1 Chatarra | Revelar puntos ocultos |
| Intermedia | Chaleco reflectante | 3 Fibras + 1 Chatarra | Equipo |
| Intermedia | Mascarilla filtrante | 2 Fibras + 1 Esporas + 1 Cera | Equipo |
| Intermedia | Capa de plumas | 4 Plumas + 2 Fibras | Equipo |
| Intermedia | Segunda arma de clase | Material afín a la clase + esquirlas | Armas (Martillo reforzado, Orbe de absorción, Lanzador alquímico, Escáner de anomalías) |
| Avanzada | Cápsula especial | 2 Arcilla + 2 Cristal + 1 Fragmento de Mutación + 150 esquirlas | Máxima probabilidad |
| Avanzada | Coraza de caparazón | 4 Fragmentos de caparazón + 2 Chatarra + 1 Fragmento de Mutación | Equipo |
| Avanzada | Radar de mutaciones nivel 2 | 3 Circuitos + 2 Vidrio + 1 Fragmento de Mutación | Mayor alcance |
| Avanzada | Señuelo de esencias | 2 Esencia orgánica + 2 Plumas + 1 Cristal | Atraer a un mutado |
| Avanzada | Cristal de mejora | 3 Fragmentos de Mutación + 1 Cristal + 200 esquirlas | Mejorar compañeros |
| Avanzada | Máquina de Cápsula de Recuperación | 2 Fragmentos de Mutación + 8 Chatarra + 4 Circuitos + 300 esquirlas | Recuperar compañeros cansados |
| Especial | Radar de mutaciones nivel 3 | Esquirla Primordial + 4 Circuitos + 3 Vidrio | Máximo alcance |
| Especial | Guaytambo dorado | 3 Guaytambos maduros + 1 Esquirla Primordial | Curar 200 |
| Especial | Atuendo del Restaurador | Esquirlas Primordiales + materiales variados | Vestuario cosmético |

No existe una receta de cápsula legendaria: los jefes siempre se purifican al derrotarlos.

## Apéndice D: armas, herramientas y habilidades por clase

Fase 2. Habilidades: nombre (energía / recarga en segundos). Cada arma y herramienta tiene 4 niveles.

| Clase | Armas | Herramientas | Habilidades | Equipo | Vestuario |
|---|---|---|---|---|---|
| Nigromante<br>(violeta y negro) | Bastón de absorción, Guadaña espectral, Cadenas de sombra | Orbe de contención, Sello de purificación, Linterna espectral | Absorción (15 / 6), Eco oscuro (20 / 4), Prisión espectral (30 / 12), Campo de contención (35 / 20) | Manto de esencia, Anillo espectral | Túnica Sombría |
| Mecanicista<br>(naranja y gris) | Martillo de impacto, Guantelete mecánico, Cañón de presión | Aspirador industrial, Dron recolector, Taladro de resonancia | Sobrecarga (25 / 20), Torreta de limpieza (30 / 25), Reciclaje instantáneo (15 / 8), Campo magnético (20 / 10) | Mochila de herramientas, Núcleo de sobrecarga | Traje de Ingeniería |
| Alquimista<br>(verde y dorado) | Bastón botánico, Látigo de enredaderas, Lanzador de frascos | Pulverizador purificador, Sembrador de restauración, Alambique portátil | Reacción purificadora (20 / 6), Germinación (30 / 18), Catalizador (25 / 20), Fórmula regenerativa (35 / 25) | Cinturón de frascos, Guantes catalizadores | Manto del Herbolario |
| Tecnomante<br>(azul y cian) | Guantelete de pulsos, Bastón de datos, Emisor de interferencia | Escáner de anomalías, Dron de análisis, Terminal portátil | Sobrescritura (30 / 15), Escaneo profundo (15 / 10), Clon holográfico (25 / 14), Pulso de reinicio (35 / 20) | Visor de análisis, Procesador auxiliar | Chaqueta Holográfica |

Los niveles 1 y 4 se dibujan; el 2 y el 3 son recolores. Las habilidades de cada clase se desbloquean al elegirla y en los niveles 14, 18 y 22.

## Apéndice E: balance numérico

### E.1 Hordas (tiempo real)

| Enemigo | Vida | Daño | Velocidad | XP | Esquirlas |
|---|---|---|---|---|---|
| Volante Rabioso (papel mutado) | 25 | 8 | 80 | 4 | 3 a 5 |
| Basurín (residuo animado) | 35 | 10 | 60 | 5 | 4 a 6 |
| Hongüelo (hongo pequeño) | 30 | 8 + Esporas | 50 (estático) | 5 | 4 a 6 |
| Hojabrava (hoja mutada) | 28 | 8 | 90 | 5 | 4 a 6 |
| Zarcillo Voraz (criatura vegetal) | 50 | 12 | Fija | 7 | 6 a 8 |
| Palomín (paloma pequeña) | 25 | 8 | 110 | 5 | 3 a 5 |
| Plumón (pluma mutada) | 20 | 10 | 70 | 6 | 4 a 6 |

### E.2 Mutados especiales, subjefe y jefe (por turnos)

| Enemigo | Vida | Daño | Defensa | Movimientos |
|---|---|---|---|---|
| Gran Volante (especial) | 70 | 14 | 6 | Embestida, golpe de papel |
| Moho Rastrero (especial) | 90 | 16 | 8 | Esporas, zarpazo |
| Hoja Alfa (raro) | 110 | 18 | 8 | Látigo, zarcillos |
| Palomón Gris (subjefe) | 200 | 22 | 10 | Picotazo, Ráfaga de plumas, Arrullo (aturde 1 turno, 1 de cada 3) |
| Gran Moho, fase 1 (jefe) | 300 | 28 | 12 | Esporas masivas, Embestida |
| Gran Moho, fase 2 (jefe) | 360 | 36 | 14 | Lo anterior y Raíces; despierta con otro color; el jugador recupera 50 % de vida entre fases |

### E.3 Experiencia y esquirlas

Las tablas de experiencia (sección 8.5) y de esquirlas (sección 8.8) son parte del balance. Valores objetivo de nivel: Avenida 1 a 2, Parque Cevallos 3 a 4, Parque Montalvo 5 a 6, Teófilo López 6 a 7, Mercado Modelo 7 a 8. Todos estos números se ajustan con pruebas; se guardan en archivos de datos para poder cambiarlos sin tocar el código.

Los recursos de la demo usan estos valores iniciales cuando el diseño deja pendiente un valor individual.

- Las hordas tienen defensa 0 y los mutados de combate por turnos, velocidad 0. Hongüelo conserva la velocidad de 50 px/s indicada en E.1. Su comportamiento estático se controla en la IA.
- Los ataques usan como potencia inicial el daño base del enemigo correspondiente y una precisión del 100 %. Los multiplicadores, las probabilidades de elección y los estados alterados se aplican en los sistemas de combate.
- Gran Moho utiliza los recursos `boss_mold_phase1.tres` y `boss_mold_phase2.tres`. La recompensa de 400 XP y 500 esquirlas se registra en la segunda fase para otorgarse una sola vez.

## Apéndice F: lista de arte de la demo

Medidas en la sección 12. Esta es la lista mínima que necesita la demo.

| Grupo | Elementos | Responsable |
|---|---|---|
| Paleta | Paleta global de 87 colores | Líder de arte (semana 1) |
| Protagonista | Versiones masculina y femenina: caminar, ataque (48×48), esquiva, defensa, daño, limpiar, derrota, vista de espaldas de combate (96×96) | Principal |
| NPC | Don Segundo, Doña Rosita, Jambu (32×32 y retrato 48×48), ciudadanos del desfile | Programadores |
| Hordas | Los 7 enemigos con caminar, ataque y derrota | Principal y programadores |
| Mutados especiales y jefes | Gran Volante, Moho Rastrero, Hoja Alfa (96×96 o 128×128), Palomón Gris (128×128), Gran Moho (160×160, con dos fases) | Principal |
| Tilesets | Base compartido (unos 150 tiles) más unos 60 por sector; edificios, puestos de mercado, kiosco, árboles, bancas, fuente, monumento de Montalvo | Principal |
| Objetos del escenario | Residuos, manchas, focos, restaurables, carros alegóricos | Programadores |
| Fondos de combate | Calle, parque y mercado (480×270) | Programadores |
| Interfaz | Cuadro de diálogo, barras, marcos de menú, íconos de estado y de objetos, medallas | Programadores |
| Mapa del menú | Ilustración de 480×270 con 10 nodos y versión gris y color | Principal |
| Ilustraciones de guía | Una por sector (128×80) | Por asignar |

| Este documento se actualiza con cada decisión importante. Cualquier cambio de reglas se registra en la tabla de historial de versiones de la portada. |
|---|
