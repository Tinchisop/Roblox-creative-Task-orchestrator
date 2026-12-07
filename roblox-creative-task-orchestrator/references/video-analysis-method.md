# Análisis de videos de referencia

Usa esta guía si el usuario pide observar un clip, reconstruir su contenido, diagnosticar un fallo visible o comparar una reproducción con una referencia.

- Consulta primero library/skills/claude-eyes/SKILL.md. Comprueba ffmpeg/ffprobe y el sistema operativo. Inspecciona el script antes de ejecutarlo; guarda los cuadros en una carpeta de trabajo adecuada y no subas el video a servicios externos sin autorización.
- Recorre las hojas de cuadros en orden y extrae cuadros adicionales alrededor de acciones rápidas, cambios de cámara o errores. Si el audio importa, usa una herramienta que permita escucharlo; no completes lo que no sea visible/audible con una suposición.
- Separa lo observado, lo inferido, lo verificado y lo pendiente. Registra timestamps cuando sean útiles.
- Para comparar un bug, describe primero la secuencia reproducible y el resultado visible. No cambies el proyecto si el pedido es diagnóstico.
- Si el usuario pide aprender una técnica, usa learn.md como referencia para valorar qué conocimiento es concreto y reusable. No escribas al vault Obsidian ni imites su proceso de instalación salvo que el usuario lo pida.
- Si el video no puede leerse en este entorno, dilo y continúa con las imágenes fijas disponibles sin afirmar que viste el clip.
