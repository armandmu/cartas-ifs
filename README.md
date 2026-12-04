# Cartas IFS · Mi sistema interno

Versión 3.0 de prueba · 4 de diciembre de 2026.

**Aplicación:** https://armandmu.github.io/cartas-ifs/

Herramienta de apoyo durante sesiones IFS. No es un instrumento diagnóstico ni un tratamiento autónomo.

## Funciones
- 60 símbolos originales distintos y cuatro variantes de imágenes abiertas; modo de baraja sin nombres.
- Mapa compartido: tamaño, visibilidad, categorías orientativas, grupos, foco, fusión/desfusión, relaciones editables, partes preocupadas, comparación de momentos. Deshacer/rehacer comprueba conflictos y conserva cambios independientes.
- Self, zonas corporales compartidas voluntariamente (sin texto), ficha individual local, 33 guías específicas de seis F para cartas de posible función protectora, 60 prácticas individuales.
- 26 guías profesionales, módulo de polarización con permiso de ambas partes, recorrido flexible, 27 prácticas generales seleccionables y adaptables con ficha imprimible, cierre y borrador local exportable.
- Invitaciones: comprobación previa, aceptación explícita, recuperación en la misma pestaña, renovación y salida del invitado con rotación de código; intento de cierre de credenciales de esa sesión de Auth.

## Instalación y publicación
Supabase compartido con Cartas Proyectivas: mesa-cope. Las migraciones inicial, V2 y V3 están aplicadas. No repetir los SQL históricos. No se crearon nuevas cuentas durante las migraciones, proyectos ni suscripciones. El acceso invitado ordinario utiliza Auth anónima (crea una identidad técnica cuando se usa). No cambiar ajustes globales sin evaluar otras aplicaciones.

Fuente canónica de la web: index.html en la raíz, publicada por GitHub Pages desde main / (root). Las rutas antiguas docs/ y web/ redirigen a la raíz conservando consulta y fragmento. config.js contiene únicamente configuración de cliente y clave pública.

## Privacidad y límites
Los nombres libres, anotaciones clínicas, campos de cierre, recorrido de sesión, polarización y texto corporal permanecen en RAM de cada pestaña. No se comparten ni guardan automáticamente. Un borrador JSON local opcional puede recuperarse en la misma sesión activa; tratarlo como información potencialmente sensible. El tablero compartido contiene cartas genéricas, atributos visuales, relaciones y, si se autoriza expresamente, zonas corporales. El consentimiento de entrada no sustituye la evaluación clínica ni la base jurídica, información de privacidad o revisión del tratamiento de datos.

Las nuevas guías se sirven por RPC tras comprobar autorización profesional. El repositorio público contiene guías de elaboración propia previamente publicadas en su historial; no se ha reescrito el historial. No introducir datos identificativos, historiales ni secretos. La limpieza de sesiones expiradas no elimina identidades anónimas. La comprobación previa y la espera en el cliente reducen registros accidentales; no bloquean ataques directos a Auth. Quedan por validar protección antiautomatización del proyecto compartido, retención, backups, cuotas y protección de datos. No se cambian ajustes globales ni se borran cuentas de otras aplicaciones.

## Verificación
Pruebas SQL en transacción revertida con identidades simuladas de cuentas existentes: consentimiento requerido, invitación válida y no disponible tras usarla, 60 fichas, 26 guías, 27 tareas, atributos y relaciones compartidos, rechazo de zonas no permitidas y de múltiples focos, acceso profesional exclusivo, salida del invitado, renovación y cierre. Cero sesiones de prueba y 43 cuentas sin cambios. Sintaxis JavaScript e inicialización en DOM simulado comprobadas; 60 símbolos distintos y cuatro imágenes abiertas; combinación de cambios independientes y rechazo de conflictos verificados.

Falta prueba de extremo a extremo desde dos navegadores con credenciales reales, reconexión ante pérdida de red, accesibilidad y revisión clínica de guías y ejercicios. No utilizar con pacientes reales hasta esa validación. Las propuestas son originales y orientativas, no protocolos validados. Referencias y precauciones figuran en las fichas profesionales.
