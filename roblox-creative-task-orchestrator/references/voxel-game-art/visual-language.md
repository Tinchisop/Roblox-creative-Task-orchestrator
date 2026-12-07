# Lenguaje visual

## Firma general

El lenguaje común de las referencias es un mundo de volúmenes construidos, no una textura plana de píxeles. Las formas principales son escalonadas, cúbicas o facetadas; las piezas se leen por silueta y por contraste de planos. Los detalles pequeños sirven para marcar articulaciones, placas, ojos, energía o bordes, sin cubrir toda la forma.

Hay dos tratamientos de superficie compatibles pero distintos:

1. **Voxel escultórico:** grupos de bloques de tamaños relacionados, escalones visibles en el contorno, sombras de contacto, ojos y zonas luminosas; frecuente en criaturas y props.
2. **Bloque técnico con placas:** superficies compuestas por módulos repetidos, pequeños relieves o studs, líneas negras y acentos de color; frecuente en modelos de juego y piezas mecánicas.

Escoge uno como base para cada asset. Si los combinas, limita el segundo a armadura, accesorios o zonas focales.

## Forma y nivel de detalle

- Diseña la masa primaria con bloques grandes; añade bloques medianos para músculos, placas, ramas o patrones; reserva los más pequeños para cara, articulaciones y señales luminosas.
- Usa escalones regulares para curvas voxel. Cambia la dirección o profundidad de los escalones para definir planos y evitar una silueta dentada sin intención.
- Alterna superficies amplias y zonas densas. Deja respirar cabeza, torso, copa de árbol o edificio antes de añadir ornamentación.
- Para siluetas delicadas (alas, tentáculos, antenas, cuernos), usa cadenas de bloques decrecientes y una punta visible.
- Prueba el asset en silueta negra o con iluminación plana. Si se confunde, rediseña la forma antes de sumar texturas.

## Paleta

Usa una base, un tono de sombra y uno de luz por material. Limita los acentos a uno o dos colores.

| Familia | Base sugerida | Acento sugerido | Uso |
|---|---|---|---|
| Bosque vivo | verdes hoja #279447, #56C83C | lima #B5EB54, flor rosa #E996D6 | copas, praderas y aldeas |
| Hielo | azul claro #9DDCF2, blanco frío #E8F4F8 | cian #49D9FF, azul profundo #3B70C6 | bestias, hielo, nieve |
| Dorado celestial | marfil #F3F1E9, oro #E7B940 | luz cálida #FFF07A, azul tela #4084BD | alas, halos, huevos y reliquias |
| Magia violeta | carbón #171321, berenjena #3D235E | magenta #F13DFF, lavanda #C17CFF | portales, cristales, energía |
| Fuego | carbón #201C1A, rojo oscuro #7A2419 | naranja #FF6A19, amarillo #FFD64A | bioma volcánico y jefes |
| Tecnología oceánica | azul marino #123E77, teal #148FA8 | cian #31E8F0, blanco frío #EAF4F6 | criaturas marinas y máquinas |

Los hexadecimales son puntos de partida, no valores extraídos de las imágenes. Ajusta saturación y brillo a la iluminación de la escena. En una toma oscura, no subas todo el material al mismo nivel que el neón.

## Luz, contorno y atmósfera

- **Showcase de modelo:** fondo gris azulado o verde pálido, luz grande desde arriba/lateral, sombra de contacto clara y suficiente contraste para leer el volumen. Una cuadrícula de estudio puede ayudar a comunicar escala.
- **Día de aventura:** cielo azul, horizonte alto o visible, luz cálida, sombras largas suaves y vegetación saturada. Mantén legible el detalle del terreno.
- **Atardecer:** base cálida naranja/arena, contraluz en siluetas y luces puntuales. La distancia puede perder contraste con bruma ligera.
- **Noche mágica:** fondo azul-violeta o casi negro, siluetas profundas y pocos emisivos muy brillantes. Añade bloom, niebla y partículas como capas controladas.
- **Contorno:** usa un filo oscuro o coloreado con grosor consistente para separar el personaje del fondo. Algunas referencias muestran borde pixelado oscuro; otras usan un borde azul eléctrico. Escoge según la paleta y mantenlo fino para no convertir el modelo en una pegatina.
- **Sombras:** deben anclar las piezas. Sombras grandes ayudan a dar escala; evita que atraviesen la cara o borren detalles esenciales.

## Presentación

- En un render de asset, muestra tres cuartos y un plano lateral si la forma tiene alas, cola, tentáculos o apéndices.
- En un entorno, usa primer plano para profundidad, foco en plano medio y una silueta reconocible en el fondo.
- Las secuencias de varias vistas deben conservar encuadre, escala, iluminación y fondo.
- Elige fondo acorde al propósito: neutral para revisar el modelo; cielo y terreno para mostrarlo en juego; oscuro para magia luminosa.
