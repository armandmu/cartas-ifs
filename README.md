# Cartas IFS · Mi sistema interno

Primera versión 0.1.0, independiente de Cartas Proyectivas. Repositorio privado. Diseño con 25 cartas ilustradas mediante símbolos SVG originales, referencias a la biblioteca IFS privada y fichas clínicas de elaboración propia.

## Estado
- `prototype/index.html`: demostración local ya preparada, sin backend; solo datos ficticios.
- `web/index.html`: aplicación remota preparada, con acceso de profesional y paciente por invitación, tablero sincronizado por consulta periódica, bloqueo, cierre, caducidad y fichas clínicas solicitadas al servidor.
- `database/setup.sql`: esquema SQL y fichas del profesional. No se ha ejecutado. No instalar en otros proyectos existentes.
- `web/config.js`: configuración vacía a propósito; no hay credenciales en el repositorio.
- No se ha desplegado, contratado ni provisionado ningún servicio. No usar con pacientes reales hasta validar seguridad, accesos, tratamiento de datos y contenidos.

## Probar la maqueta
Desde la raíz, `python -m http.server 8000`; abre http://localhost:8000/prototype/. En Windows puede ser `py -m http.server 8000`. Abre la vista paciente desde el botón, en el mismo navegador. El estado se mantiene en memoria; cerrar las ventanas lo pierde. No hay autenticación en la maqueta.

## Preparación de la sesión remota (pendiente)
1. Proyecto Supabase dedicado, región UE, condiciones y costes verificados. No reutilizar la secretaria IA.
2. Ejecutar SQL en el proyecto nuevo, crear usuario profesional de Auth y añadir su UUID a la tabla privada de profesionales. Habilitar acceso anónimo para invitados, deshabilitar registro ordinario, revisar límites y protección contra abusos. Probar acceso anónimo y permisos con cuentas de prueba.
3. En `web/config.js` introducir solo URL y clave publicable, nunca service role/secret. Autenticación en memoria: si se recarga la ventana invitada se requiere una nueva sesión; profesional puede recuperar la activa. La invitación aleatoria de 128 bits es de un solo invitado y caduca a las 2 h. El paciente no recibe las fichas clínicas del servidor. La pausa y el cierre se verifican en servidor.
4. Desplegar únicamente el directorio `web/`, no el repositorio entero (contiene las fichas privadas y el prototipo). HTTPS obligatorio. Mantener el código en privado.
5. Probar con dos navegadores/dispositivos, pérdida de red, conflicto de revisión, cierre, expiración, acceso sin pertenencia y acceso a fichas con invitado. Configurar limpieza programada de sesiones expiradas y usuarios anónimos huérfanos; revisar retención de logs y tratamiento de datos sanitarios. El cierre elimina el tablero de la tabla, no garantiza el borrado instantáneo de copias de seguridad.
6. Revisión profesional de todas las fichas y ejercicios antes de uso real. No almacenar nombres, notas, historiales ni texto libre en el modo remoto. Las cartas no son test diagnóstico. No ofrecer trabajo profundo de trauma como tarea autónoma.

## Fuentes
Ver `prototype/README.md`. El material clínico es original y adaptado a la biblioteca IFS (Schwartz, Earley, Weiss, Sweezy y Fisher como complemento); no reproduce PDFs ni imágenes de los manuales. Las categorías son hipótesis funcionales, no tipos fijos. El Self no se clasifica como parte.
