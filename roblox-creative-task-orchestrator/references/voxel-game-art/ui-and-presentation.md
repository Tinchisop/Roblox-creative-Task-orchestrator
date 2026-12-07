# UI, cámara y presentación

## UI de juego

La tienda de referencia usa un marco oscuro grueso, encabezado brillante, tarjetas grandes y contrastadas, tipografía pesada y botones con color por función. Conserva esa lectura:

- Haz que título, botón de cerrar, tarjetas, precio y acción principal se distingan en ese orden.
- Usa un marco exterior oscuro para separar la UI del mundo 3D y superficies interiores con relieve sutil.
- Da a cada tarjeta una silueta y área de clic claras. Evita poner texto de precio sobre la ilustración.
- Asigna un color de función consistente a compra, moneda premium, selección, rareza y cierre.
- Mantén espacio entre tarjetas y alinea títulos, estadísticas, ilustración y botones.
- El patrón de bloques puede aparecer como textura secundaria, pero debe tener bajo contraste bajo el texto.
- Para rarezas, combina color con nombre, símbolo o marco; no dependas solo del color.
- En pantalla pequeña, refluye la grilla a una columna, conserva controles grandes y deja visible el botón de cerrar.

## Cámara y hojas de presentación

- **Criatura/prop:** vista de tres cuartos a altura del torso, lente sin distorsión extrema, sombra de contacto y espacio alrededor de apéndices.
- **Comparación de varias variantes:** alinea modelos, conserva tamaño aparente, muestra la diferencia principal y evita recortar alas o colas.
- **Turnaround:** frente, lateral, espalda y tres cuartos; fondo plano y luz fija. No cambies escala entre vistas.
- **Escenario:** formato panorámico, línea de horizonte clara, foco principal y capas con profundidad.
- **Efecto o portal:** cámara baja o frontal, centro luminoso dominante, partículas y arquitectura como marco.

## Jerarquía del render

Primero debe leerse el asset, después su material y por último el microdetalle. Usa espacio vacío a favor del sujeto. Para una pieza luminosa, expón para la forma y deja que el glow se extienda alrededor sin borrar los bordes.

Antes de entregar un render o una escena, comprueba:

- El sujeto no se confunde con fondo, suelo o props vecinos.
- La sombra indica dónde está apoyado o flotando.
- El encuadre deja espacio para la forma completa y sus efectos.
- La UI, si existe, no tapa la silueta ni el punto focal.
- La vista sirve al propósito: revisar, comparar, jugar o vender la fantasía.
