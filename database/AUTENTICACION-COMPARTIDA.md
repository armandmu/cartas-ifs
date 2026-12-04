# Migración a autenticación compartida
Objetivo: reutilizar Supabase de Cartas Proyectivas (xddrmhperdrqxjicscsv) y las credenciales existentes del psicólogo. El frontend de IFS usa ahora esa URL y la clave pública ya publicada por Cartas Proyectivas. No crear usuarios nuevos ni modificar las tablas cope_*.
Estado: pendiente de ejecutar la instalación IFS en el proyecto compartido. El conector de Supabase de esta conversación no tiene permisos sobre ese proyecto. El proyecto de pruebas tmfxbylremwcifrrslvh no se elimina ni se pausa hasta comprobar la migración.
1. Verificar en el SQL Editor del proyecto compartido que no existen el esquema ifs_private ni la función public.ifs_call. Si existen, detenerse y revisar el contenido antes de ejecutar.
2. Revisar y ejecutar database/setup.sql únicamente en ese proyecto, con un rol administrador. Este script crea tablas y funciones IFS independientes y 25 fichas; no modifica tablas cope_*. Las funciones requieren autenticación y comprueban pertenencia y permisos. La tabla ifs_private.therapists controla los permisos de profesional de IFS.
3. En Authentication > Users, localizar el UUID de la cuenta profesional EXISTENTE de Cartas Proyectivas. Sustituir UUID_DEL_PSICOLOGO en la consulta siguiente y ejecutarla:
```sql
insert into ifs_private.therapists (user_id)
select id from auth.users
where id = 'UUID_DEL_PSICOLOGO'::uuid
and is_anonymous is false
on conflict do nothing;
```
Comprobar que se insertó exactamente el usuario elegido. No compartir contraseñas ni claves privadas.
4. Verificar que ya están habilitados los accesos anónimos en ese proyecto; no cambiar su configuración global sin revisar impacto en las otras aplicaciones.
5. Revisar database/cleanup.sql; instalar el trabajo de limpieza solo de ifs_private.sessions expiradas si no existe el trabajo con el mismo nombre. Nunca modificar otros trabajos.
6. Repetir pruebas de acceso, invitación, aislamiento, pausa y cierre en el proyecto compartido antes de utilizar con pacientes. Después, desplegar solo web/ por HTTPS, manteniendo el repositorio privado. Revisar condiciones de tratamiento de datos, registros, copias de seguridad y cuotas del plan compartido.
