# Matriz de selección de skills y referencias

Elige por el resultado solicitado, no por coincidencia superficial de palabras. Combina solo las filas que correspondan a tareas explícitas o necesarias para integrar el resultado. Los nombres entre paréntesis son carpetas bajo library/skills/.

| Tarea | Skill principal | Skills complementarias | Referencias recomendadas |
|---|---|---|---|
| Pedido grande que combina mapa, código y arte | roblox-build-orchestrator; blender-skill-harmonizer si intervienen varias fases de Blender | Solo las filas de las subtareas solicitadas | Resumen de islas, referencias visuales y recursos concretos del catálogo |
| Auditoría o errores en Luau | roblox-debugging o roblox-code según sea diagnóstico o revisión estructurada | roblox-anti-exploit-review, roblox-secure-remotes, roblox-datastore-safety, roblox-performance-audit o roblox-monetization-compliance solo si el código toca esos temas | Proyecto real y referencias de su mecánica; no cambies archivos en una auditoría |
| Mecánicas o arquitectura Luau | roblox-code | roblox-secure-remotes para remotes; roblox-datastore-safety para persistencia; debugging para un fallo reproducible | Fuente actual del proyecto, configuración y pruebas existentes |
| Seguridad y exploitabilidad | roblox-anti-exploit-review | roblox-secure-remotes; roblox-datastore-safety si hay inventario/economía; debugging para reproducir | Código del servidor, remotes, flujos de compra/intercambio |
| Datos de jugador, inventario guardado o economía persistente | roblox-datastore-safety | roblox-secure-remotes, roblox-monetization-compliance si hay compras/odds | Esquema actual, migraciones y flujos reales |
| Monetización, compras, gamepasses, dev products, huevos o probabilidades | roblox-monetization-compliance | roblox-datastore-safety; secure-remotes | Reglas oficiales vigentes, tabla de odds/UX y UI de tienda |
| Caídas de FPS, memoria, red o móviles | roblox-performance-audit | roblox-map o roblox-code según la fuente del costo | Lugar, métricas/perfil y assets que realmente se cargan |
| Mapa, isla, arena, caminos o terreno | roblox-map | stud-asset-pack para props de studs; roblox-3d-model para modelos propios | 00_Resumen_Islas, referencias de biomas, árboles y modelos existentes |
| Criatura, mascota, huevo, prop o modelo 3D para Roblox | roblox-3d-model | blender-modeling; blender-materials, blender-uv-texturing, blender-export y roblox-asset-import según se requiera | Referencia visual más cercana; voxel-game-art/creatures-and-props.md |
| Asset en estética de bloques/studs del usuario | stud-asset-pack | roblox-map; blender-modeling | REF ARBOLES, referencia ARBOLES IMPORTANTE, referencias de criaturas/entornos |
| Exportar desde Blender o corregir escala/pivote/importación | blender-export para preparar el archivo; roblox-asset-import para Studio | blender-uv-texturing; roblox-3d-model | Formato final, rig, escala, colisiones y presupuesto del proyecto |
| Modelar en Blender | blender-modeling | blender-pro-workflow para escena completa; blender-materials, UV, lighting o rendering según resultado | Referencia del asset y restricciones de Roblox |
| Materiales, texturas, UV, bake | blender-materials o blender-uv-texturing, según el problema | blender-export y roblox-asset-import para entrega a Studio | Paleta de referencia; textura/atlas adjunto |
| Render o presentación de modelo | blender-lighting y blender-rendering | blender-pro-workflow | Fondo, cámara y estilo de referencia; para voxel, voxel-game-art/visual-language.md |
| UI Roblox general, HUD, tienda, inventario | roblox-ui | roblox-monetization-compliance si vende bienes; roblox-simulator-ui solo si se busca su estilo específico | ICONOS.png, referencia 6.png, kits Uiverse; UI-Icon-Pack.zip e Icons Pack.zip |
| UI estilo simulador Stud de Santchez | roblox-simulator-ui | roblox-ui para otras pantallas fuera de ese kit | Kit incluido por esa skill y referencia 6.png; no imponer este estilo a toda UI |
| Efectos visuales Roblox | roblox-vfx | roblox-vfx-animation para integración con animación/Studio MCP | SoulShroud, VFX places, referencias nocturnas/volcánicas según efecto |
| Animación de personaje, criatura o habilidad | roblox-animation para R6/R15 Roblox; blender-animation para animación general | roblox-vfx-animation para habilidades integradas; blender-export para entrega | Modelos/pose de referencia y videos cuando el timing importe |
| Cutscene | Busca make-cutscene o blender-cutscene-production en archive-skill-index.md | roblox-animation, blender-animation, blender-pro-workflow según el pipeline | Videos y referencias de composición; consulta el clip completo para ritmo |
| Sonido, ambiente, pasos, interfaz | roblox-sfx | Guías de audio del índice archivado si la tarea requiere diseño sonoro adicional | SFX (2).zip si hay que localizar un audio existente |
| Textura IA generada para asset | roblox-texture-gen si Studio MCP y el flujo están disponibles | blender-uv-texturing y roblox-asset-import para aplicar/importar | Superficie, paleta, tamaño y asset objetivo |
| Conversión de referencia o imagen a modelo | roblox-3d-model o guía make-model según el método disponible | blender-modeling, materials, export, asset import | Captura(s) ortográficas; usa varios ángulos si se necesita geometría precisa |
| Aprender de un video/documentar una técnica | claude-eyes para inspeccionar cuadros; references/video-analysis-method.md como método adaptado de learn.md | Skill de Roblox/Blender del tema | Video adjunto y references/video-analysis-method.md; separar lo observado, inferido, verificado y pendiente |

## Resolución de solapamientos

- Para modelos de juego Roblox, usa roblox-3d-model como guía de producción completa y abre Blender/export/import solo para las etapas pertinentes.
- roblox-animation está orientada a animación de rigs Roblox; blender-animation cubre keyframes y animación general en Blender.
- roblox-vfx crea/organiza efectos; roblox-vfx-animation conviene cuando la animación, VFX y una sesión de Studio deben integrarse.
- roblox-ui es la guía general de UI. roblox-simulator-ui aplica solo si el usuario pide ese estilo concreto.
- roblox-map controla la construcción del nivel. Las guías make-map archivadas son suplementos, no autoridad para reemplazar la estructura del proyecto.
- Para cualquier guía archivada que pida herramientas no presentes, usa solo la parte conceptual que aún sirve o declara la limitación.

## Secuenciación sugerida para trabajos combinados

1. Confirma proyecto y entregables; vincula cada referencia a una sub-tarea.
2. Resuelve arte de referencia y proporciones antes de fabricar modelos en lote.
3. Bloquea geometría/escala; luego materiales, UV y rig.
4. Exporta/importa solo al formato y destino solicitados.
5. Construye mapa y sistemas en el proyecto objetivo; respeta el orden cliente-servidor.
6. Integra UI, animación, VFX y audio según dependencias reales.
7. Haz QA/playtest solo si fue pedido o es parte explícita del entregable.

Si faltan datos no críticos, sigue con una suposición conservadora y anótala. Pregunta únicamente por una decisión que cambie sustancialmente el resultado o requiera una autorización que el usuario no haya dado.


