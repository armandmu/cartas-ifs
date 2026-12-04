# Autenticación compartida — estado de instalación

4 de diciembre de 2026. Proyecto `mesa-cope` (`xddrmhperdrqxjicscsv`), compartido con Cartas Proyectivas.

## Completado
- `database/instalar-en-mesa-cope.sql` aplicado. No repetir.
- Esquema `ifs_private` y RPC `public.ifs_call` instalados. 25 fichas, una cuenta profesional existente autorizada.
- RLS habilitado en las tres tablas privadas, sin permisos directos para el cliente; RPC no ejecutable por el rol anon sin autenticación.
- Prueba SQL con identidades simuladas de cuentas existentes, revertida: creación, invitación, guardado, privacidad de fichas, aislamiento, pausa y cierre. Cero sesiones persistentes, 43 cuentas Auth antes y después.
- `pg_cron` habilitado y un único trabajo activo `ifs-expired-sessions` cada diez minutos para borrar exclusivamente sesiones IFS expiradas. Ejecución programada aún sin verificar.
- No se modificaron tablas ni funciones COPE. No se crearon usuarios ni proyectos nuevos. El proyecto dedicado anterior permanece sin cambios.

## Pendiente
- Validar configuración Auth actual, inicio de sesión HTTP, funcionamiento en dos dispositivos y expiración efectiva. La entrada del invitado utiliza autenticación anónima, que crea una identidad técnica; no ejecutar esa prueba sin autorización para crearla. No se requiere cuenta profesional nueva.
- Publicar únicamente `web/` por HTTPS en alojamiento autorizado. Repositorio privado, GitHub Pages no habilitado. Mantener privadas las fichas y el resto del código. No contratar servicios ni crear proyectos adicionales.
- Revisar protección de datos sanitarios, retención, copias de seguridad y cuotas del proyecto compartido antes de utilizar con pacientes.

## Avisos
El asesor de seguridad señala RLS sin políticas directas en las tablas IFS: es intencional, ya que el acceso se controla mediante la RPC. También existen avisos sobre funciones/políticas COPE y protección de contraseñas; no se han modificado por quedar fuera del alcance de IFS.
