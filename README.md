# Cartas IFS · Mi sistema interno

Versión de prueba 0.1.0. Repositorio privado, independiente de Cartas Proyectivas. 25 cartas ilustradas mediante símbolos SVG originales y fichas clínicas de elaboración propia.

## Estado a 4 de diciembre de 2026
- Autenticación compartida con Cartas Proyectivas: proyecto Supabase existente `mesa-cope` (`xddrmhperdrqxjicscsv`).
- Migración `database/instalar-en-mesa-cope.sql` aplicada correctamente. No volver a ejecutar.
- 25 fichas, una cuenta profesional existente autorizada, tablas privadas con RLS y sin acceso directo, RPC autorizada.
- Limpieza de sesiones expiradas programada cada 10 minutos en el mismo proyecto; trabajo registrado y activo, primera ejecución aún no verificada.
- Pruebas SQL con identidades simuladas a partir de cuentas existentes y transacción revertida: creación, invitación, guardado, aislamiento de terceros, privacidad de fichas, pausa y cierre correctos. Cero sesiones IFS después de las pruebas; 43 cuentas Auth antes y después, una no anónima. No se crearon usuarios, proyectos ni se modificaron objetos COPE.
- Frontend configurado para mesa-cope. Todavía sin publicación web ni validación HTTP de autenticación en dos dispositivos. No utilizar con pacientes reales hasta revisar seguridad, tratamiento de datos y contenidos.
- El proyecto dedicado de pruebas anterior permanece intacto. No se ha eliminado ni pausado.

## Archivos
- `prototype/index.html`: demostración local sin backend.
- `web/index.html`: acceso profesional y por invitación, tablero sincronizado, bloqueo, cierre, caducidad y fichas clínicas solicitadas al servidor.
- `web/config.js`: URL y clave pública del cliente. Nunca añadir service role o claves secretas.
- `database/instalar-en-mesa-cope.sql`: instalación ya aplicada en mesa-cope.
- `database/setup.sql`: esquema histórico del proyecto dedicado de pruebas; no ejecutar en mesa-cope.
- `database/AUTENTICACION-COMPARTIDA.md`: estado y siguientes pasos.

## Prueba local
Desde la raíz, `python -m http.server 8000` (Windows: `py -m http.server 8000`). Abre http://localhost:8000/prototype/ para probar la maqueta; el estado permanece en memoria. Para probar el frontend conectado a Supabase, abre http://localhost:8000/web/ con las credenciales profesionales existentes. No usar datos de pacientes. La entrada remota del invitado usa Auth anónima y genera una identidad técnica: no probarla hasta autorizar esa creación.

## Pendiente antes de uso real
1. Publicar exclusivamente `web/` en alojamiento HTTPS autorizado, sin exponer el repositorio ni las fichas clínicas privadas. GitHub Pages no está habilitado; no cambiar visibilidad ni contratar servicios.
2. Verificar configuración Auth existente y probar acceso profesional, invitación, desconexión, conflictos de revisión, cierre y caducidad con dos dispositivos. No cambiar configuración global de mesa-cope sin revisar impacto en Cartas Proyectivas.
3. Verificar ejecución del trabajo de limpieza y revisar retención de logs, copias de seguridad, identidades anónimas y requisitos de protección de datos sanitarios. El cierre elimina el tablero de la tabla, no garantiza el borrado instantáneo de copias de seguridad.
4. Revisión profesional de fichas y ejercicios. No almacenar nombres, notas, historiales ni texto libre en modo remoto. Las cartas no son test diagnóstico; no ofrecer trabajo profundo de trauma como tarea autónoma.

## Fuentes
Ver `prototype/README.md`. El material clínico es original y adaptado a la biblioteca IFS (Schwartz, Earley, Weiss, Sweezy y Fisher como complemento); no reproduce PDFs ni imágenes de los manuales. Las categorías son hipótesis funcionales, no tipos fijos. El Self no se clasifica como parte.
