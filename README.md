# Estado actual: migración de autenticación
El frontend apunta al proyecto de Cartas Proyectivas para reutilizar las cuentas existentes. La instalación SQL y autorización IFS en dicho proyecto están pendientes; consultar [guía de migración](database/AUTENTICACION-COMPARTIDA.md). El proyecto dedicado de pruebas descrito más abajo se conserva temporalmente. No usar con pacientes reales todavía.

# Cartas IFS · Mi sistema interno

Primera versión 0.1.0, independiente de Cartas Proyectivas. Repositorio privado. Diseño con 25 cartas ilustradas mediante símbolos SVG originales, referencias a la biblioteca IFS privada y fichas clínicas de elaboración propia.

## Estado
- `prototype/index.html`: demostración local ya preparada, sin backend; solo datos ficticios.
- `web/index.html`: aplicación remota preparada, con acceso de profesional y paciente por invitación, tablero sincronizado por consulta periódica, bloqueo, cierre, caducidad y fichas clínicas solicitadas al servidor.
- `database/setup.sql`: esquema SQL y fichas del profesional. Aplicado en el proyecto dedicado cartas-ifs. No instalar en otros proyectos existentes.
- `web/config.js`: URL y clave publicable del proyecto dedicado. No hay claves secretas en el repositorio.
- Supabase dedicado provisionado con coste incremental cotizado de 0 USD/mes. Sin despliegue web. No usar con pacientes reales hasta validar seguridad, accesos, tratamiento de datos y contenidos.

## Probar la maqueta
Desde la raíz, `python -m http.server 8000`; abre http://localhost:8000/prototype/. En Windows puede ser `py -m http.server 8000`. Abre la vista paciente desde el botón, en el mismo navegador. El estado se mantiene en memoria; cerrar las ventanas lo pierde. No hay autenticación en la maqueta.

## Preparación de la sesión remota (pendiente)
1. Proyecto Supabase dedicado activo (Europa occidental), esquema aplicado y frontend configurado. No reutilizar la secretaria IA.
2. Crear usuario profesional de Auth y añadir su UUID a la tabla privada de profesionales. Habilitar acceso anónimo para invitados, deshabilitar registro ordinario, revisar límites y protección contra abusos. Probar acceso anónimo y permisos con cuentas de prueba.
3. `web/config.js` ya tiene URL y clave publicable; nunca añadir service role/secret. Autenticación en memoria: si se recarga la ventana invitada se requiere una nueva sesión; profesional puede recuperar la activa. La invitación aleatoria de 128 bits es de un solo invitado y caduca a las 2 h. El paciente no recibe las fichas clínicas del servidor. La pausa y el cierre se verifican en servidor.
4. Desplegar únicamente el directorio `web/`, no el repositorio entero (contiene las fichas privadas y el prototipo). HTTPS obligatorio. Mantener el código en privado.
5. Probar con dos navegadores/dispositivos, pérdida de red, conflicto de revisión, cierre, expiración, acceso sin pertenencia y acceso a fichas con invitado. Limpieza de sesiones expiradas programada cada 10 minutos en el proyecto dedicado (ejecución todavía pendiente de comprobación); revisar eliminación de usuarios anónimos huérfanos, revisar retención de logs y tratamiento de datos sanitarios. El cierre elimina el tablero de la tabla, no garantiza el borrado instantáneo de copias de seguridad.
6. Revisión profesional de todas las fichas y ejercicios antes de uso real. No almacenar nombres, notas, historiales ni texto libre en el modo remoto. Las cartas no son test diagnóstico. No ofrecer trabajo profundo de trauma como tarea autónoma.

## Fuentes
Ver `prototype/README.md`. El material clínico es original y adaptado a la biblioteca IFS (Schwartz, Earley, Weiss, Sweezy y Fisher como complemento); no reproduce PDFs ni imágenes de los manuales. Las categorías son hipótesis funcionales, no tipos fijos. El Self no se clasifica como parte.

## Verificación de base de datos
25 fichas cargadas. Pruebas SQL con identidades ficticias dentro de una transacción revertida: creación de sesión, entrada con invitación, lectura y guardado, aislamiento frente a terceros, exclusión de la guía clínica para invitados, pausa y cierre correctos. No quedan usuarios ni sesiones de prueba. El Security Advisor informa de RLS sin políticas directas (intencional: tablas privadas sin acceso directo, RPC con autorización). Falta validar Auth HTTP y navegador con dos dispositivos, caducidad real y requisitos de privacidad. La configuración de Auth debe hacerse en el panel de Supabase; no se ha habilitado el acceso anónimo ni registrado al profesional mediante el conector.
