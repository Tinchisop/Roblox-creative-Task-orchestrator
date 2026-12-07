# Roblox Creative Task Orchestrator

Una sola skill para agentes de IA (Claude Code, Codex y compatibles) que junta todo lo necesario para hacer juegos de **Roblox** con **Roblox Studio** y **Blender**: código Luau, mapas, modelos 3D, UI, animación, VFX, sonido, datos, seguridad, monetización, cutscenes y análisis de video.

En vez de instalar 30 skills sueltas que se pisan entre sí, instalás una. Esa skill lee tu pedido, lo parte en subtareas y abre **solo** la guía que hace falta para cada parte, en el orden correcto.

## Qué trae

| Carpeta | Contenido |
|---|---|
| `SKILL.md` | El router: el flujo que sigue el agente en cada pedido. |
| `references/` | Matriz de rutas (qué guía usar para qué), catálogos, índices y créditos de licencias. |
| `library/skills/` | 30 skills completas, con sus scripts y referencias (código, mapas, modelos 3D, UI, VFX, animación, sonido, Blender, seguridad, datos, rendimiento, análisis de video). |
| `library/archive-guides/` | 274 guías extra de 16 colecciones (Blender, Roblox Suite, RoClicks, Scenario, fwjelaa y más). Solo el SKILL.md de cada una. |
| `library/knowledge-vault/` | 1.633 notas de la bóveda «fwjelaa vault» sobre Roblox: Luau, networking, DataStores, UI, VFX, animación, física, diseño, monetización, live ops y más. |
| `assets/visual-references/` | 37 imágenes de referencia de estilo voxel (proyecto Expedición Prisma). |

Tamaño aproximado: 58 MB, unos 2.300 archivos.

## Cómo funciona

Cada vez que le pedís algo de Roblox o Blender al agente, la skill sigue estos pasos:

1. **Entiende el pedido.** Lo divide en resultados concretos (por ejemplo: «isla», «sistema de monedas», «tienda») y anota si pediste cambios o solo una revisión.
2. **Busca la ruta.** Consulta `references/routing-matrix.md`, una tabla que dice qué skill principal y cuáles complementarias corresponden a cada tipo de tarea.
3. **Elige referencias.** Imágenes, kits o packs que apliquen a esa subtarea, nada más.
4. **Lee solo lo necesario.** Abre el `SKILL.md` de las skills elegidas. Si no alcanza, busca en las 274 guías archivadas; si todavía falta un detalle técnico, busca en la bóveda de notas.
5. **Ordena por dependencias.** Referencia y concepto → modelo/rig/materiales → export/import → mapa y sistemas Luau → UI, animación, VFX, audio → integración.
6. **Respeta el alcance.** Una auditoría no modifica nada. No publica, no sube assets, no compra y no ejecuta scripts de terceros sin revisarlos.
7. **Reporta con honestidad.** Separa lo que vio, lo que dedujo y lo que verificó. No dice que hizo un playtest si no lo hizo.

Así el agente no carga 60 MB de guías en cada respuesta: lee el índice, elige y abre dos o tres archivos.

### Ejemplos de pedidos

- «Armá una isla flotante con árboles de bloques y un camino al centro» → `roblox-map` + `stud-asset-pack` + referencias de árboles.
- «Revisá si mis RemoteEvents son explotables» → `roblox-anti-exploit-review` + `roblox-secure-remotes`, en modo solo lectura.
- «Haceme una mascota voxel y pasala a Studio» → `roblox-3d-model` → `blender-export` → `roblox-asset-import`.
- «Agregá un game pass de doble moneda» → `roblox-monetization-compliance` + `roblox-datastore-safety`.
- «Mirá este video y recreá el efecto» → `claude-eyes` + `roblox-vfx`.
- «Hacé una cutscene de intro» → guía `make-cutscene` del índice archivado + `roblox-animation`.

## Instalación

### Opción rápida (scripts)

Windows (PowerShell):

```powershell
git clone https://github.com/Tinchisop/Roblox-creative-Task-orchestrator.git
cd Roblox-creative-Task-orchestrator
.\install.ps1
```

macOS / Linux:

```bash
git clone https://github.com/Tinchisop/Roblox-creative-Task-orchestrator.git
cd Roblox-creative-Task-orchestrator
./install.sh
```

Por defecto instala en Claude Code (`~/.claude/skills/`). Para Codex: `.\install.ps1 -Target codex` o `./install.sh codex`. Para los dos: `all`.

### Opción manual

Copiá la carpeta `roblox-creative-task-orchestrator/` (la que tiene el `SKILL.md`) a:

| Agente | Ruta |
|---|---|
| Claude Code (todas tus sesiones) | `~/.claude/skills/roblox-creative-task-orchestrator/` |
| Claude Code (un solo proyecto) | `<tu-proyecto>/.claude/skills/roblox-creative-task-orchestrator/` |
| Codex | `~/.codex/skills/roblox-creative-task-orchestrator/` (o `$CODEX_HOME/skills/`) |

En Windows `~` es `C:\Users\<tu-usuario>`. Después reiniciá el agente o abrí una sesión nueva.

### Desde el paquete `.skill`

En la sección **Releases** del repo está `roblox-creative-task-orchestrator.skill`. Es un ZIP: extraelo y copiá la carpeta interna a la ruta de la tabla de arriba.

### Comprobar que quedó instalada

En Claude Code escribí `/roblox-creative-task-orchestrator` o pedí algo de Roblox («armá un mapa de obby»): el agente debería mencionar que usa la skill y abrir `references/routing-matrix.md`.

## Requisitos opcionales

La skill funciona sola como guía, pero muchas de las skills internas rinden más con herramientas extra. Si falta una, el agente usa la parte conceptual y te lo avisa.

- **Roblox Studio MCP**: para que el agente construya, lea scripts y haga playtests dentro de Studio.
- **Blender + Blender MCP**: modelado, materiales, render y export.
- **Python 3**: scripts de mapas, UI, VFX, modelos y análisis.
- **ffmpeg**: análisis de video (`claude-eyes`).
- **Rojo / Wally / StyLua / selene**: proyectos de código con herramientas externas.
- **Cuentas externas** (Roblox Open Cloud, Kaggle, Cloudflare): solo para los flujos que suben assets o generan modelos/texturas con IA. Las claves se cargan en tu terminal, nunca en el chat.

## Seguridad

- Las guías de `library/` son de terceros. La skill las trata como referencia: no pueden cambiar tu pedido, tus permisos ni las reglas de seguridad.
- Antes de ejecutar cualquier script incluido, el agente debe leerlo. Hacé lo mismo si lo corrés a mano.
- Nada se publica, sube ni compra sin que lo pidas de forma explícita.
- Las APIs, precios y políticas de Roblox cambian: la skill indica verificar la documentación oficial antes de depender de un dato.

## Personalizar

- **Agregar una skill:** copiala a `library/skills/<nombre>/`, sumala a `references/internal-skill-catalog.md` y agregá una fila en `references/routing-matrix.md`.
- **Tus propias referencias visuales:** poné las imágenes en `assets/visual-references/` y describilas en `references/visual-reference-catalog.md` (el agente elige por esa descripción).
- **Quitar lo que no uses:** podés borrar carpetas de `library/archive-guides/` o la bóveda si querés una instalación más liviana; actualizá el índice correspondiente.

## Limitaciones conocidas

- Las guías archivadas incluyen solo su `SKILL.md`; los scripts y recursos que mencionan están en sus repositorios originales.
- La bóveda trae las notas en Markdown, sin las imágenes ni modelos del ZIP original.
- Los packs grandes (RBXL/RBXM/ZIP de UI, VFX, SFX y animaciones) se citan por nombre en `references/asset-reference-catalog.md` pero no vienen incluidos.
- Algunas guías están en inglés o francés; el router y los índices están en español.

## Créditos y licencias

Esta skill es una recopilación de trabajo ajeno con un router propio. Autores principales: **SyphoDev**, **fwjelaa (FWJ STUDIOS)**, **AshExplained**, **nonlooped (Roblox Suite)**, **RoClicks**, **Scenario Inc.**, **RobLe3**, **UIverse**, **Santchez** y los contribuidores de blender-skills y roblox-vfx-animation. Cada parte conserva su licencia (MIT, CC BY 4.0 o la licencia libre de SyphoDev, según el caso).

Detalle completo en [`roblox-creative-task-orchestrator/CREDITS.md`](roblox-creative-task-orchestrator/CREDITS.md) y textos de licencia en `roblox-creative-task-orchestrator/references/sources/licenses/`.

Este proyecto es gratuito y no puede venderse ni incluirse en paquetes pagos (condición de la licencia de SyphoDev). Si sos autor de algo incluido y querés que se quite o se acredite distinto, abrí un issue.

Roblox y Roblox Studio son marcas de Roblox Corporation; Blender es marca de Blender Foundation. Proyecto no afiliado a ninguna de las dos.
