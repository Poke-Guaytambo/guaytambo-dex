# Cómo trabajamos

Antes de empezar lee esto. Qué hay que construir está en [docs/DISENO.md](docs/DISENO.md).

## Ver lo que te toca

Abre el [tablero](https://github.com/orgs/Poke-Guaytambo/projects/1), pestaña **Mis tareas**.

- **Listo:** te toca esta semana. Empieza por aquí.
- **En curso:** lo estás haciendo (máximo 2 a la vez).
- **En revisión:** ya abriste el pull request.
- **Backlog:** es tuyo, pero de una semana siguiente.

Cada tarea dice qué hacer, qué archivos tocar, cómo probarlo y cómo llamar la rama y el pull request. Si necesitas saber algo del juego (un personaje, un ítem, una clase), está en [docs/DISENO.md](docs/DISENO.md).

## Flujo de cada tarea

1. Mueve la tarjeta a **En curso**.
2. `git switch develop` y luego `git pull`.
3. `git switch -c <rama que dice la tarea>`.
4. Haz los cambios y pruébalos en Godot.
5. `git add`, `git commit -m "feat(zona): qué hiciste"` y `git push -u origin <tu rama>`.
6. Abre el pull request hacia `develop` con `Closes #número` y mueve la tarjeta a **En revisión**.
7. Pide revisión a un compañero. Con 1 aprobación, **Squash and merge**. La tarea se cierra y pasa sola a **Hecho**.

## Idioma: inglés por dentro, español por fuera

Para no olvidarlo:

| En **inglés** | En **español** |
|---|---|
| Código: variables, funciones, clases, señales y comentarios | Todo lo que el jugador ve: diálogos, menús, nombres de objetos, mensajes y ayudas |
| Nombres de archivos, carpetas, escenas, nodos, recursos y acciones del Input Map | Documentación, tareas, commits y pull requests |

Los nombres propios no se traducen (`cevallos`, `don_segundo`, `jambu`, `guaytambo`).

Ejemplo: en `recycle.tres` el `id` es `recycle` y el `display_name` es «Reciclar».

Lo mismo vale para los estados y los ids del código (por ejemplo `PENDING`, `IN_PROGRESS`, `COMPLETED`): van en inglés y nunca se muestran tal cual. El texto que ve el jugador sale de una tabla en español.

## Arte

- **Programadores:** las tareas `art:` a tu nombre las dibujas tú y van en tu pull request.
- **Diseñadoras:** no usan GitHub; entregan en una carpeta de Drive. Kerly recibe lo de la diseñadora principal y Sebastián lo de la de apoyo. Mateo aprueba los bocetos.

## Cada semana

Reunión semanal: se muestra lo hecho y las tareas de la semana siguiente pasan a **Listo** con su responsable. Si algo te frena, comenta en la tarea y avisa por el grupo el mismo día.

---

# Reglas técnicas

## 1. Entorno

- **Godot 4.7.2 estable (estándar, no .NET).** Nadie debe abrir ni guardar el proyecto con otra versión.
- Lenguaje: **GDScript**.
- Si se decide subir de versión, se hace en un PR dedicado aprobado por todo el equipo.

## 2. Estándar de ramas

- `main`: solo versiones estables y presentables (una por hito). Recibe cambios únicamente por PR desde `develop`.
- `develop`: rama de integración y rama por defecto. Siempre debe abrir y ejecutarse.
- **Nadie hace push directo a `main` ni a `develop`.**
- Todo cambio se hace en una rama corta creada desde `develop` actualizado y vuelve a `develop` por PR.

Formato: `<tipo>/<descripcion-corta-en-kebab-case>`

| Tipo | Uso | Ejemplo |
|------|-----|---------|
| `feature` | Nueva funcionalidad | `feature/combate-por-turnos` |
| `fix` | Corrección de error | `fix/colision-avenida` |
| `art` | Sprites, tilesets, UI | `art/tileset-cevallos` |
| `audio` | Música y efectos | `audio/sfx-combate` |
| `map` | Mapas | `map/avenida-cevallos` |
| `docs` | Documentación | `docs/arquitectura` |
| `chore` | Configuración, limpieza | `chore/gitignore-godot` |

Para publicar una versión se usa la rama `develop` (o `release/<version>` si hace falta estabilizar) con un PR hacia `main`.

Reglas: una rama = una tarea; vida corta (idealmente pocos días); elimínala tras el merge.

## 3. Commits

Formato [Conventional Commits](https://www.conventionalcommits.org/es/) en español, en imperativo:

```
<tipo>(<alcance>): <descripción>
```

Ejemplos: `feat(combate): agrega selección de acción`, `fix(jugador): corrige colisión con postes`, `art(cevallos): añade tileset de la avenida`.

Commits pequeños y con un solo propósito.

## 4. Pull Requests

1. Actualiza tu rama con `develop` antes de abrir el PR (`git pull --rebase origin develop`).
2. Abre el PR hacia `develop` con título en formato de commit.
3. Descripción mínima: **qué** cambia, **por qué**, **cómo probarlo** y capturas/GIF si es visual.
4. Vincula la tarea o issue correspondiente.
5. Requiere **al menos 1 aprobación** de otro miembro; no apruebes tu propio PR.
6. Debe abrir y ejecutarse en Godot 4.7.2 sin errores ni advertencias nuevas.
7. Merge con **Squash and merge** hacia `develop`; la rama se borra sola.
8. **Versiones:** el PR `develop` → `main` se hace al cerrar un hito, con título `chore(release): <hito>` y se fusiona con **Create a merge commit** (nunca squash, para que `develop` y `main` no diverjan).
9. PRs pequeños (idealmente < 400 líneas modificadas, sin contar assets).

### Checklist del PR

- [ ] Rama y commits siguen el estándar.
- [ ] El proyecto abre y corre en Godot 4.7.2.
- [ ] Sin archivos generados (`.godot/`, builds).
- [ ] Assets con licencia libre y procedencia registrada en `game/assets/CREDITS.md`.
- [ ] Documentación actualizada si cambia la arquitectura.

## 5. Convenciones de Godot

- Archivos y carpetas en `snake_case`; nodos y clases en `PascalCase`; variables y funciones en `snake_case`; constantes en `MAYUSCULAS`.
- Tipado estático en GDScript siempre que sea posible.
- **Evita editar la misma escena (`.tscn`) en paralelo**: coordina en el grupo. Prefiere escenas pequeñas y reutilizables para reducir conflictos.
- No subas `.godot/` ni builds (ver `.gitignore`).
- Todo asset debe ser gratuito o de licencia abierta .
