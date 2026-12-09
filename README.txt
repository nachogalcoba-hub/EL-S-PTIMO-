EL SÉPTIMO — SONARIA: DISONANCIA | Beta 1.0 candidata a pruebas privadas

ARRANQUE LOCAL (ordenador con Node.js 20 o superior)
1. Descomprimir el paquete y abrir una terminal en sonaria_beta.
2. Ejecutar npm test (sin instalar dependencias).
3. Ejecutar npm start.
4. Abrir http://localhost:3000 para modo local. Pulsar Multijugador para crear sala.
5. Abrir otro navegador o perfil independiente para unirse con el código. Elegir otra isla. El anfitrión inicia con 2–6 jugadores.

PUBLICACIÓN PARA AMIGOS
El servidor necesita alojamiento Node.js y HTTPS; GitHub Pages por sí solo no ejecuta el servidor. Usar un único proceso, configurar PORT según el alojamiento y SONARIA_DB con una ruta de disco persistente privada. El directorio debe existir y permitir escritura. Hay Dockerfile opcional. Comprobar /health. La página principal del servidor contiene ambos modos. Compartir la invitación desde la sala. Se puede mantener GitHub Pages como portada enlazando a la URL HTTPS del servidor. No publicar rooms.json (contiene credenciales y conversaciones). No abrir a desconocidos: seguridad no auditada, CORS abierto, límites básicos, sin cuentas ni recuperación entre dispositivos. No se ha desplegado ningún servicio.

ALCANCE
Modo local y modo online conservan el catálogo provisional (15 fichas). Importación JSON y mazos personalizados disponibles en modo local, no sincronizados al servidor. Las habilidades complejas y las 240 fichas oficiales con ilustraciones no están integradas. Los resultados online se muestran a partir del registro persistido de la sala; no existe historial de cuenta global. No hay equilibrio definitivo de facciones, auditoría de seguridad ni validación Safari. Se ha intentado la prueba Chromium pero el entorno bloquea navegación local; se dispone de pruebas de motor y servidor HTTP. La interfaz incluye mejoras de contraste, controles táctiles y actualización selectiva del tablero; no se ha verificado visualmente.

PRUEBAS
npm test: 41 comprobaciones acumuladas. También se verificaron sintaxis JavaScript de ambas páginas y una ronda completa HTTP de seis sesiones independientes con manos privadas. El catálogo oficial, publicación y pruebas reales entre móviles son requisitos pendientes para una versión definitiva.
