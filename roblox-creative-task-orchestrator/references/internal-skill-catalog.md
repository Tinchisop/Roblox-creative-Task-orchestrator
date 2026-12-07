# Skills independientes incluidas

Las carpetas bajo library/skills/ contienen 30 guías autocontenidas: los 29 paquetes .skill aportados y claude-eyes extraída de claude-eyes-v1.zip. Abre el SKILL.md de una carpeta solo cuando la matriz indique que aporta al pedido. Sus references/scripts locales forman parte de esa copia; no ejecutes scripts ni dependencias externas sin inspeccionarlos y verificar que aplican.

## Orquestación

- roblox-build-orchestrator: coordina fases de producción de un juego Roblox.
- blender-skill-harmonizer: ordena handoffs y resuelve interferencias entre skills de Blender.
- roblox-blender: flujo integrado de Roblox Studio y Blender.

## Código y sistemas Roblox

- roblox-code: implementación Luau, arquitectura, configuración y revisión del flujo de construcción.
- roblox-debugging: reproducir, aislar y verificar fallos.
- roblox-secure-remotes: validación y límites de RemoteEvents/RemoteFunctions.
- roblox-anti-exploit-review: análisis defensivo de vectores de abuso.
- roblox-datastore-safety: persistencia, sesiones, guardado, migraciones y recuperación.
- roblox-monetization-compliance: compras, gamepasses, productos y probabilidades; verifica las políticas vigentes.
- roblox-performance-audit: FPS, memoria, red y límites móviles.

## Mundo y assets 3D

- roblox-map: mapas, arenas, terrenos y composición jugable.
- roblox-3d-model: pipeline de modelos 3D para Roblox.
- stud-asset-pack: props y naturaleza con estilo Stud del pack del usuario.
- blender-modeling: creación y edición de mallas.
- blender-materials: materiales PBR y asignación.
- blender-uv-texturing: UV, atlas, decal y bake.
- blender-export: formatos de salida y preparación.
- roblox-asset-import: escala, pivote, colisión, rig y presupuesto al importar a Studio.
- blender-pro-workflow: orden de trabajo para escena y entrega completa.
- blender-lighting: iluminación.
- blender-rendering: render, color y salida de imagen/video.
- roblox-texture-gen: generación de texturas para Roblox cuando están disponibles sus dependencias.

## Interfaz, animación, VFX y audio

- roblox-ui: HUD, menús, tienda, inventario y mockups.
- roblox-simulator-ui: estilo UI de simulador específico del paquete incluido.
- roblox-animation: animación de personaje Roblox R6/R15.
- blender-animation: animación general de objetos, cámara y propiedades.
- roblox-vfx: construcción y revisión de VFX Roblox.
- roblox-vfx-animation: integración de VFX y animación con Roblox Studio.
- roblox-sfx: búsqueda y cableado de sonido en Roblox, sujeto a herramientas y permisos disponibles.
- claude-eyes: análisis local de videos mediante hojas de cuadros, útil para timing, fallos visuales y reconstrucción de secuencias.

Los nombres se corresponden con library/skills/<nombre>/SKILL.md. La descripción completa y sus recursos locales están en esa carpeta. Para guías adicionales que solo llegaron dentro de ZIP, consulta references/archive-skill-index.md y lee solo la guía escogida.

