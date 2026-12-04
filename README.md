# Cartas IFS · Mi sistema interno

Versión 2.0 de prueba · 4 de diciembre de 2026.

**Aplicación:** https://armandmu.github.io/cartas-ifs/

Herramienta de apoyo al profesional durante sesiones IFS. No es un instrumento diagnóstico ni un tratamiento autónomo.

## Funciones
60 cartas (incluido un símbolo opcional para Self), relaciones entre cartas, selección múltiple, pausa del paciente, control de sesión, rotación de invitaciones, fichas individuales, seis F, exploración del Self y mapa corporal, biblioteca profesional de 12 guías y 27 prácticas originales, cierre, exportación JSON voluntaria y presentación.

## Instalación y publicación
Supabase compartido con Cartas Proyectivas: mesa-cope. La migración inicial y las migraciones V2 ya están aplicadas. No repetir database/instalar-en-mesa-cope.sql. No se crearon nuevas cuentas durante las migraciones ni nuevos proyectos o suscripciones. El acceso invitado ordinario utiliza Auth anónima (crea una identidad técnica cuando se usa). No cambiar ajustes globales sin evaluar las otras aplicaciones.

El HTML de referencia es index.html; docs/index.html y web/index.html son copias de publicación que deben tener el mismo blob en cada commit. config.js utiliza exclusivamente la clave pública. GitHub Pages está activo. Mantener sincronizadas las tres rutas hasta fijar una única fuente de publicación.

## Privacidad y límites
Los nombres libres, fichas individuales, cualidades Self, mapa corporal y campos de cierre permanecen en memoria de la pestaña; no se sincronizan ni se guardan tras recargar. El mapa compartido contiene cartas genéricas, coordenadas y relaciones tipificadas; pueden ser datos de salud en contexto. El invitado conserva temporalmente credenciales técnicas en sessionStorage para reconectar en la misma pestaña, hasta caducidad; se limpian al salir. No introducir identificadores ni datos de historia clínica. Exportar solo con autorización y guardar de forma segura.

Las nuevas guías se sirven por RPC tras validar la cuenta profesional. El repositorio es público: el historial contiene material clínico de elaboración propia previamente publicado, incluida una revisión anterior de V2. La separación actual del backend no vuelve privado el historial. No subir libros, datos de pacientes ni secretos. La limpieza de sesiones expiradas se realiza por pg_cron; no elimina automáticamente identidades anónimas. Verificar retención de logs, backups, cuotas y protección de datos antes de uso real.

## Pruebas y revisión
Sintaxis JavaScript comprobada. Pruebas SQL en transacción revertida con identidades simuladas de cuentas existentes: 60 fichas, creación, invitación, relaciones, pausa, bloqueo de guardado, renovación y exclusión del invitado anterior, cierre. No quedan datos de prueba. Falta prueba de extremo a extremo desde dos navegadores con credenciales reales, caducidad, reconexión, accesibilidad y revisión clínica de las nuevas fichas y ejercicios. No utilizar con pacientes reales hasta esa validación.

Las propuestas son adaptaciones originales, no transcripciones ni protocolos validados. Referencias orientativas: Schwartz, Introduction to the Internal Family Systems Model, caps. 1–4; Weiss, Self-Therapy Workbook, caps. 5–8 y 19; Earley, Resolving Inner Conflict, caps. 3 y 7.
