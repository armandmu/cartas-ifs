# Cartas IFS · Mi sistema interno — prototipo 0.1

Demo estática, sin servidor ni dependencias. 25 cartas con símbolos SVG originales, tablero libre, filtros, selección, preguntas clínicas, prácticas domésticas de bajo riesgo y referencias orientativas. No contiene los PDF de la biblioteca privada. No es una herramienta diagnóstica ni está validada clínicamente.

## Probar en Windows
1. Abre `index.html` para probar la vista en una sola ventana con el botón Cambiar vista.
2. Para sincronizar dos pestañas del mismo navegador y origen, desde la carpeta ejecuta `py -m http.server 8000` (si tienes Python instalado), abre `http://localhost:8000` y pulsa Abrir vista paciente. No se conectan dos dispositivos. El estado vive en memoria; al cerrar todas las ventanas se pierde.
3. Usa únicamente datos ficticios. La separación de vistas es visual, no es autenticación ni control de acceso. La ficha clínica está incluida en el archivo HTML; nunca introducir notas reales.

## Siguiente versión de sesión remota
Crear repositorio separado `armandmu/cartas-ifs` (privado recomendado) y adaptar el patrón React + Supabase de `armandmu/cartas-proyectivas`. Separar tablas y RPC de IFS de las existentes. Autenticación del profesional; paciente invitado anónimo con código aleatorio de caducidad breve y límites de intentos; autorización de membresía y roles en servidor y RLS; sincronización de operaciones del tablero con control de concurrencia; fichas clínicas accesibles solo al profesional desde backend; eliminar estado de sesión al finalizar y limitar retención de logs. No reutilizar ni compartir credenciales privadas en el código. Antes de usar en consulta, revisar seguridad, tratamiento de datos sanitarios, licencias, adecuación clínica y probar dos dispositivos, desconexión, concurrencia, expiración e intentos de acceso indebido.

## Referencias de diseño
Biblioteca IFS privada: Schwartz, Introducción al modelo de los sistemas de la familia interna, capítulos 2 y 4; Earley, Self-Therapy vol. 3, capítulos 1–9; Weiss, Self-Therapy Workbook, capítulos 3–13 y 22; Sweezy, IFS Therapy for Shame and Guilt; Fisher, Healing the Fragmented Selves y Transforming the Living Legacy (enfoque integrador complementario); Cartas terapéuticas IFS de Un Refugio para Psicos, pp. 6–16. Las imágenes y fichas de esta demo son originales, no copias de las fuentes. Las referencias señalan material de orientación, no equivalencia exacta de las prácticas; falta revisión clínica completa.