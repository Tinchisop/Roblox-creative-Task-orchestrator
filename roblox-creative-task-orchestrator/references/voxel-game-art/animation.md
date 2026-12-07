# Animación y movimiento

## Reglas de movimiento

- Anima las masas grandes primero. A cada movimiento principal, añade un retraso pequeño en cabeza, cola, alas, orejas, plumas o accesorios.
- Define pivotes en hombros de alas, base de cola, cadera, tobillo y mandíbula, según el modelo.
- Trabaja en tres etapas: anticipación, acción y recuperación. La acción debe ser la más clara; la recuperación debe devolver el modelo a una pose estable.
- Diseña ciclos que cierren sin salto visible. Desfasea extremidades alternas y evita que todos los elementos oscilen al mismo tiempo.
- Mantén el movimiento pequeño cuando el personaje descansa y amplio cuando vuela, ataca o celebra.
- Si el usuario especifica motor, formato o fps, síguelos. Si pide Roblox, adapta el rig y el controlador a la jerarquía existente del proyecto.

## Ciclos sugeridos

Estos tiempos son puntos de partida y deben ajustarse a masa, velocidad y personalidad:

| Movimiento | Duración sugerida | Rasgos |
|---|---:|---|
| Idle de criatura | 2.5–4 s | respiración, leve cambio de peso, parpadeo y cola con retraso |
| Hover | 1.4–2.4 s | flotación corta, rotación suave, partículas escasas |
| Vuelo pesado | 1.3–2 s por ciclo | alas con descenso potente, subida más ligera y cuerpo compensando |
| Vuelo ágil | 0.7–1.2 s por ciclo | aleteo rápido, cola estable y pequeñas inclinaciones |
| Caminata | 0.8–1.4 s por ciclo | apoyo claro, balanceo de torso y alternancia de patas |
| Ataque | 0.5–1.1 s | preparación corta, impacto legible, pausa y recuperación |
| Apertura de menú | 0.25–0.45 s | entrada de panel con easing y contenido escalonado |

No fuerces todos los números: un gigante necesita pausa y peso; un insecto o ave pequeña puede moverse más rápido.

## Alas, cola y patas

- En vuelo, coordina el aleteo con una ligera elevación/descenso del torso. Evita un batido completamente rígido.
- Para alas grandes, separa raíz, sección media y punta. La punta llega un poco después de la raíz.
- La cola sigue la cadera con retraso y se estabiliza cuando el cuerpo cambia de dirección.
- Alterna apoyos en la caminata y acompaña el paso con cambios de peso. Evita que las patas deslicen durante el apoyo.
- Para una pose heroica, permite una pequeña pausa en la extensión máxima antes de volver.

## Efectos

- Haz coincidir los emisivos con el momento de carga o impacto.
- Usa partículas cuadradas o cúbicas de tamaños variados, velocidad y vida diferentes.
- En fuego, las partículas ascienden y se desvanecen; en magia violeta/cian, pueden orbitar o desprenderse del núcleo; en nieve, caen con baja velocidad.
- Reduce densidad de partículas cerca de la cara y del HUD. Evita un halo permanente que vuelva ilegible la silueta.
- Anima árboles con un balanceo lento y desfasado entre grupos. Mueve nubes o luces con velocidades distintas para crear profundidad.

## UI y cámara

- Usa un easing dominante por transición y evita rebotes en paneles pesados.
- Valores de partida: 120–180 ms para hover, 180–280 ms para selección, 300–500 ms para abrir/cerrar un panel.
- Asegura estado activo, foco, selección y cierre; la animación no debe ocultar controles ni retrasar una acción.
- Respeta la preferencia de movimiento reducido si el sistema lo ofrece.
- En presentación de modelos, elige órbita lenta o paneo solo si muestra volumen; evita una cámara que distraiga de detalles pequeños.
