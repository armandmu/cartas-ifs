-- Cartas IFS: instalación inicial en el proyecto compartido mesa-cope.
-- No crea usuarios ni modifica tablas o funciones COPE. No repetir si ya se instaló.
begin;
-- Instalar únicamente en mesa-cope. Cancelar si ya existe IFS o hay varias cuentas.
do $guard$
begin
  if to_regclass('public.cope_sessions') is null then
    raise exception 'Este no parece ser el proyecto mesa-cope';
  end if;
  if to_regnamespace('ifs_private') is not null
     or to_regprocedure('public.ifs_call(text,jsonb)') is not null then
    raise exception 'IFS ya existe. No repetir la instalación.';
  end if;
  if (select count(*) from auth.users where is_anonymous is false) <> 1 then
    raise exception 'Hay cero o varias cuentas registradas. Identificar al profesional manualmente.';
  end if;
end
$guard$;

create schema if not exists ifs_private;
revoke all on schema ifs_private from public, anon, authenticated;
grant usage on schema ifs_private to authenticated;
create table ifs_private.therapists (
 user_id uuid primary key references auth.users(id) on delete cascade
);
create table ifs_private.deck (
 id text primary key, name text not null, guide jsonb not null
);
create table ifs_private.sessions (
 id uuid primary key default gen_random_uuid(),
 code uuid unique not null default gen_random_uuid(),
 owner_id uuid not null references auth.users(id) on delete cascade,
 guest_id uuid references auth.users(id) on delete set null,
 board jsonb not null default '[]'::jsonb,
 revision bigint not null default 0,
 locked boolean not null default false,
 expires_at timestamptz not null default now() + interval '2 hours'
);
alter table ifs_private.therapists enable row level security;
alter table ifs_private.deck enable row level security;
alter table ifs_private.sessions enable row level security;
revoke all on all tables in schema ifs_private from public, anon, authenticated;
insert into ifs_private.deck(id,name,guide)
select x->>'id',x->>'name',x - 'id' - 'name'
from jsonb_array_elements($deck$[{"id":"self","name":"Self","desc":"Capacidad de observar con presencia y curiosidad, según el modelo IFS. No es una parte más.","q1":"¿Qué notas cuando puedes observar sin juzgar?","q2":"¿Hay alguna parte que no se siente cómoda con esa distancia?","reg":"Invita a observar el entorno y a reconocer cualquier pequeño momento de calma, sin exigir que aparezca.","home":"Durante un minuto, observa algo agradable del entorno y nota si hay un poco más de espacio interior.","source":"Schwartz, Introducción al modelo, cap. 2; Weiss, cap. 3"},{"id":"critica","name":"Crítica","desc":"Puede señalar fallos para anticipar rechazo, vergüenza o consecuencias; su intención requiere exploración.","q1":"¿Qué te dice exactamente y en qué situaciones?","q2":"¿Qué cree que pasaría si no te criticara?","reg":"Explora cómo se siente el paciente hacia esa voz; si hay otra parte que la rechaza, conoce primero esa reacción.","home":"Anota una frase crítica, el contexto y una respuesta respetuosa que reconozca su preocupación sin dar por cierta la crítica.","source":"Earley, Self-Therapy 3, cap. 1, PDF pp. 10–12; cartas IFS, p. 6"},{"id":"perfeccion","name":"Perfeccionista","desc":"Puede exigir estándares elevados para reducir el riesgo de error o de evaluación negativa.","q1":"¿Cómo sabes cuándo algo está suficientemente bien?","q2":"¿Qué imagina que ocurriría si quedara imperfecto?","reg":"Reconoce su esfuerzo y negocia un experimento de bajo coste, solo si hay disposición.","home":"Elige una tarea poco importante y deja una imperfección inocua acordada; registra qué anticipabas y qué ocurrió.","source":"Earley, Self-Therapy 3, caps. 1 y 4; cartas IFS, p. 7"},{"id":"control","name":"Controladora","desc":"Puede intentar organizar el entorno para disminuir incertidumbre o sensación de desamparo.","q1":"¿Qué intenta tener bajo control?","q2":"¿Qué cambia en ti cuando algo sale del plan?","reg":"Diferencia peligro real de incertidumbre tolerable; pregunta qué necesitaría para flexibilizarse.","home":"Escoge una decisión reversible y deja un detalle sin planificar, si te resulta tolerable.","source":"Cartas IFS, p. 10; Weiss, caps. 7–9"},{"id":"cuida","name":"Cuidadora","desc":"Puede prestar atención a otros para mantener conexión, evitar conflictos o expresar cuidado genuino.","q1":"¿Qué te mueve a cuidar en ese momento?","q2":"¿Qué ocurre con tus necesidades mientras cuidas?","reg":"Valida el cuidado y explora si hay elección o sensación de obligación.","home":"Registra una necesidad propia antes de ofrecer ayuda; decide si puedes atender ambas.","source":"Cartas IFS, p. 8; Weiss, caps. 7–8"},{"id":"complace","name":"Complaciente","desc":"Puede adaptarse a las expectativas ajenas para mantener pertenencia o prevenir tensión.","q1":"¿Qué sucede cuando deseas algo distinto?","q2":"¿Te sentirías libre de decir que no?","reg":"Ensaya un límite pequeño en una relación segura, con permiso y sin culpabilizar.","home":"Practica una frase como «necesito pensarlo» ante una petición de bajo riesgo.","source":"Adaptación original; Weiss, caps. 7–8 y 21"},{"id":"preocupa","name":"Preocupada","desc":"Puede anticipar escenarios para prepararse frente a lo incierto.","q1":"¿Qué predicción aparece y qué intenta resolver?","q2":"¿Qué diferencia hay entre prepararte y seguir dándole vueltas?","reg":"Distingue una acción posible de una preocupación hipotética; no discutas con la parte.","home":"Escribe una preocupación y una acción concreta, si existe. Después vuelve a una actividad presente.","source":"Cartas IFS, p. 9"},{"id":"exige","name":"Exigente","desc":"Puede presionar para rendir, terminar tareas o evitar consecuencias anticipadas.","q1":"¿Qué te pide y cómo te lo pide?","q2":"¿Qué teme si descansas o bajas el ritmo?","reg":"Explora su función y el coste del ritmo actual; acuerda una pausa breve.","home":"Programa una pausa de dos minutos en una tarea habitual y registra cómo reacciona esta parte.","source":"Earley, Self-Therapy 3, cap. 1 (Taskmaster); adaptación"},{"id":"vigila","name":"Vigilante","desc":"Puede detectar amenazas o cambios para favorecer la seguridad.","q1":"¿Qué señales capta?","q2":"¿Hay un riesgo actual que necesite respuesta?","reg":"Comprueba seguridad externa primero; orienta al presente sin obligar a relajarse.","home":"Mira alrededor, localiza una salida y tres señales neutrales de seguridad si las hay.","source":"Adaptación original informada por trauma; Fisher, Transforming the Living Legacy, caps. 2–3"},{"id":"razon","name":"Racionalizadora","desc":"Puede analizar para comprender o mantener distancia frente a experiencias difíciles.","q1":"¿Qué te ayuda a entender y qué queda sin atender?","q2":"¿Te resulta cómodo notar algo corporal o prefieres no hacerlo?","reg":"Agradece la función de análisis y ofrece una observación corporal opcional y breve.","home":"Describe un hecho, una interpretación y una sensación presente, sin buscar explicaciones adicionales.","source":"Adaptación original; Weiss, caps. 4–6"},{"id":"evita","name":"Evitativa","desc":"Puede alejarse de estímulos, conversaciones o experiencias internas que resultan difíciles.","q1":"¿De qué te alejas y qué beneficio tiene hacerlo?","q2":"¿Hay motivos actuales para mantener esa distancia?","reg":"Respeta la evitación si protege de peligro real; negocia solo pasos tolerables.","home":"Identifica una situación que evitaste y qué necesitabas en ese instante, sin forzarte a afrontarla.","source":"Cartas IFS, p. 13"},{"id":"desconecta","name":"Desconectada","desc":"Puede reducir el contacto emocional o la atención ante saturación; no presupone disociación clínica.","q1":"¿Cómo notas que te desconectas?","q2":"¿Puedes orientarte aquí y ahora con facilidad?","reg":"Prioriza orientación externa y seguridad; evita profundizar si aumenta la desconexión.","home":"Con ojos abiertos, nombra tres objetos y siente el apoyo de los pies si te resulta cómodo.","source":"Cartas IFS, p. 11; Fisher, Healing the Fragmented Selves, cap. 8"},{"id":"enfado","name":"Enfadada","desc":"El enfado puede proteger límites, responder a injusticias o apartar otros sentimientos; no siempre es reactivo.","q1":"¿Qué está defendiendo o reclamando?","q2":"¿Qué ocurre justo antes de que aparezca?","reg":"Valida el mensaje y diferencia emoción de conducta; comprueba riesgo antes de ensayar respuestas.","home":"Anota qué límite o necesidad parecía importante; prepara una forma segura de expresarlo.","source":"Cartas IFS, p. 14; Earley, Self-Therapy 3, cap. 6"},{"id":"impulso","name":"Impulsiva","desc":"Puede buscar una respuesta rápida cuando aumenta el malestar; su función varía.","q1":"¿Qué ocurre justo antes del impulso?","q2":"¿Qué alivio esperas obtener?","reg":"Evalúa primero consecuencias y seguridad; explora una alternativa breve compatible con la necesidad.","home":"Ante un impulso inocuo, prueba una pausa de diez segundos y observa qué opciones tienes.","source":"Adaptación original; Schwartz, Introducción al modelo, cap. 4"},{"id":"procrastina","name":"Procrastinadora","desc":"Puede demorar tareas para reducir presión, aburrimiento, miedo u otras experiencias.","q1":"¿Qué aparece al pensar en empezar?","q2":"¿Qué cambiaría si la tarea fuera más fácil o pequeña?","reg":"Explora el conflicto con partes exigentes, sin tratar de vencerla por la fuerza.","home":"Prueba un inicio de dos minutos de una tarea elegida, con permiso para parar.","source":"Earley, Self-Therapy 3, cap. 2"},{"id":"compulsion","name":"Buscadora de alivio","desc":"Puede recurrir a conductas repetitivas para aliviar tensión; no equivale por sí sola a una adicción.","q1":"¿Qué necesidad aparece antes de la conducta?","q2":"¿Qué efectos tiene a corto y largo plazo?","reg":"Evalúa riesgo y necesidad de tratamiento específico; prioriza alternativas seguras de regulación.","home":"Registra el desencadenante y una opción de apoyo segura. No modifiques por tu cuenta tratamientos ni consumos de riesgo.","source":"Cartas IFS, p. 12; Fisher, Healing the Fragmented Selves, cap. 7"},{"id":"triste","name":"Triste","desc":"Puede expresar pérdida, desánimo o una necesidad de consuelo; no implica automáticamente un exilio.","q1":"¿Qué notas en esta tristeza, ahora?","q2":"¿Qué apoyo te vendría bien?","reg":"Ofrece presencia y valida su experiencia; no busques recuerdos ni explicaciones si no surgen.","home":"Elige una actividad suave de cuidado o contacta con alguien seguro.","source":"Adaptación original; Weiss, caps. 11–13"},{"id":"miedo","name":"Asustada","desc":"Puede expresar temor actual o anticipado, con necesidad de seguridad o acompañamiento.","q1":"¿Qué parece peligroso en este momento?","q2":"¿Qué te ayudaría a sentirte algo más segura o seguro?","reg":"Comprueba peligro real y regula antes de explorar; no presupongas trauma.","home":"Identifica una persona, lugar o actividad que te aporte seguridad en el presente.","source":"Adaptación original; Fisher, Transforming the Living Legacy, caps. 2–3"},{"id":"verguenza","name":"Avergonzada","desc":"Puede expresar una vivencia dolorosa de defecto, exposición o rechazo.","q1":"¿Qué temes que otros piensen de ti?","q2":"¿Qué te gustaría que alguien comprendiera de ti?","reg":"Evita intensificar vergüenza o exposición; explora con consentimiento y sin exigir revelar nada.","home":"Escribe una frase de trato digno hacia ti, sin entrar en recuerdos dolorosos.","source":"Cartas IFS, p. 15; Sweezy, Internal Family Systems Therapy for Shame and Guilt"},{"id":"rechazo","name":"Rechazada","desc":"Puede expresar dolor por sentirse excluida o no aceptada; no presupone un origen concreto.","q1":"¿En qué situaciones aparece esta sensación?","q2":"¿Qué necesitarías de una relación segura?","reg":"Diferencia exclusión actual de expectativas; valida el dolor sin imponer explicaciones.","home":"Identifica una conexión segura disponible y elige un pequeño gesto de acercamiento si lo deseas.","source":"Cartas IFS, p. 16"},{"id":"sola","name":"Sola","desc":"Puede expresar falta de compañía, apoyo o comprensión, incluso estando con otras personas.","q1":"¿Qué tipo de compañía echas en falta?","q2":"¿Cuándo cambia esa sensación?","reg":"Explora apoyo disponible y necesidades reales; respeta el deseo de distancia.","home":"Elige una conexión breve y segura o una actividad de autocuidado que te acompañe.","source":"Adaptación original; Weiss, caps. 11–13"},{"id":"culpa","name":"Culpable","desc":"Puede expresar responsabilidad por algo hecho o una atribución excesiva de responsabilidad.","q1":"¿De qué te sientes responsable?","q2":"¿Qué estaba realmente bajo tu control?","reg":"Distingue culpa ligada a una acción reparable de condena global; no minimices daños reales.","home":"Escribe qué depende de ti y qué no; si procede, acuerda una reparación pequeña y segura.","source":"Sweezy, Internal Family Systems Therapy for Shame and Guilt, prólogo; adaptación"},{"id":"creativa","name":"Creativa","desc":"Puede aportar expresión, imaginación o formas alternativas de responder.","q1":"¿Cuándo aparece esta faceta?","q2":"¿Qué le permite expresarse sin presión?","reg":"Invita a una expresión sin evaluación y observa si otras partes necesitan permiso.","home":"Dedica cinco minutos a dibujar o escribir libremente, sin valorar el resultado.","source":"Adaptación original; Schwartz, Introducción al modelo, cap. 2"},{"id":"limites","name":"Pone límites","desc":"Puede proteger espacio, energía, integridad o necesidades de manera flexible.","q1":"¿Qué límite necesita expresar?","q2":"¿En qué contexto sería seguro hacerlo?","reg":"Ensaya una respuesta asertiva y valora consecuencias reales.","home":"Practica una frase breve de límite en un contexto seguro, sin obligación de aplicarla.","source":"Adaptación original; Earley, Self-Therapy 3, cap. 9"},{"id":"libre","name":"Mi propia parte","desc":"El significado y la función los define la persona.","q1":"¿Cómo la nombrarías?","q2":"¿Qué quiere que sepamos de ella?","reg":"Explora con curiosidad, sin clasificar hasta conocer su función.","home":"Si es útil, registra cuándo aparece y qué notas, sin intentar cambiarla.","source":"Adaptación original; Weiss, caps. 4 y 7"}]$deck$::jsonb) x;

create function ifs_private.run(p_action text, p jsonb default '{}'::jsonb)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare
 u uuid := auth.uid();
 therapist boolean;
 s ifs_private.sessions%rowtype;
 a jsonb;
 c jsonb;
 k text;
 n text;
 cards jsonb;
begin
 if u is null then raise exception 'Autenticación necesaria'; end if;
 select exists(select 1 from ifs_private.therapists t where t.user_id=u)
 and coalesce(auth.jwt()->>'is_anonymous','true')='false' into therapist;
 if p_action='create' then
   if not therapist then raise exception 'Acceso profesional no autorizado'; end if;
   delete from ifs_private.sessions where expires_at <= now();
   -- Una sesión activa por profesional; reanudar si se recarga.
   perform pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtextextended(u::text,0));
   select * into s from ifs_private.sessions where owner_id=u and expires_at>now() order by expires_at desc limit 1 for update;
   if not found then insert into ifs_private.sessions(owner_id) values(u) returning * into s; end if;
 elsif p_action='join' then
   if coalesce(auth.jwt()->>'is_anonymous','false')<>'true' then raise exception 'Acceso de invitado requerido'; end if;
   select * into s from ifs_private.sessions where code=(p->>'code')::uuid and expires_at>now() for update;
   if not found or (s.guest_id is not null and s.guest_id<>u) then raise exception 'Invitación no disponible'; end if;
   update ifs_private.sessions set guest_id=u where id=s.id returning * into s;
 else
   select * into s from ifs_private.sessions where id=(p->>'id')::uuid and expires_at>now() and
     ((owner_id=u and therapist) or (guest_id=u and coalesce(auth.jwt()->>'is_anonymous','false')='true')) for update;
   if not found then raise exception 'Sesión no disponible'; end if;
   if p_action='close' then
      if s.owner_id<>u or not therapist then raise exception 'Solo el profesional puede cerrar'; end if;
      delete from ifs_private.sessions where id=s.id;
      return '{"closed":true}'::jsonb;
   elsif p_action='save' then
      if s.owner_id<>u and s.locked then raise exception 'Tablero en pausa'; end if;
      if (p->>'revision')::bigint is distinct from s.revision then raise exception 'El tablero cambió; vuelve a seleccionar'; end if;
      cards:=p->'board';
      if cards is null or jsonb_typeof(cards)<>'array' then raise exception 'Tablero no válido'; end if;
      if jsonb_array_length(cards)>60 then raise exception 'Máximo 60 cartas'; end if;
      if (select count(distinct x->>'uid') from jsonb_array_elements(cards) x)<>jsonb_array_length(cards) then raise exception 'Identificador duplicado'; end if;
      for c in select value from jsonb_array_elements(cards) loop
        if jsonb_typeof(c)<>'object' then raise exception 'Carta no válida'; end if;
        if (select count(*) from jsonb_object_keys(c))<>5 or not (c ?& array['id','uid','label','x','y']) then raise exception 'Campos de carta no permitidos'; end if;
        if c->>'uid' is null or (c->>'uid') !~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' then raise exception 'Identificador no válido'; end if;
        select name into n from ifs_private.deck where id=c->>'id';
        if not found or c->>'label' is distinct from n then raise exception 'No se admiten nombres personalizados en modo remoto'; end if;
        if jsonb_typeof(c->'x') is distinct from 'number' or jsonb_typeof(c->'y') is distinct from 'number' then raise exception 'Coordenadas no válidas'; end if;
        if (c->>'x')::numeric not between 10 and 90 or (c->>'y')::numeric not between 13 and 87 then raise exception 'Coordenadas fuera de rango'; end if;
      end loop;
      update ifs_private.sessions set board=cards, revision=revision+1 where id=s.id returning * into s;
   elsif p_action='lock' then
      if s.owner_id<>u or not therapist then raise exception 'Acceso no autorizado'; end if;
      update ifs_private.sessions set locked=not locked,revision=revision+1 where id=s.id returning * into s;
   elsif p_action<>'read' then raise exception 'Operación no válida';
   end if;
 end if;
 a:=jsonb_build_object('id',s.id,'board',s.board,'revision',s.revision,'locked',s.locked,'expires_at',s.expires_at,'guest_connected',s.guest_id is not null);
 if therapist and s.owner_id=u then
    a:=a||jsonb_build_object('code',s.code);
    if p_action='create' then
      a:=a||jsonb_build_object('clinical',(select jsonb_object_agg(id,guide) from ifs_private.deck));
    end if;
 end if;
 return a;
end;
$$;
revoke all on function ifs_private.run(text,jsonb) from public, anon, authenticated;
grant execute on function ifs_private.run(text,jsonb) to authenticated;
create function public.ifs_call(p_action text,p jsonb default '{}'::jsonb)
returns jsonb language sql security invoker set search_path = '' as $$
 select ifs_private.run(p_action,p);
$$;
revoke all on function public.ifs_call(text,jsonb) from public, anon, authenticated;
grant execute on function public.ifs_call(text,jsonb) to authenticated;
-- Autorizar exclusivamente la cuenta no anónima ya existente.
insert into ifs_private.therapists(user_id)
select id from auth.users where is_anonymous is false;
do $verify$
begin
  if (select count(*) from ifs_private.deck) <> 25
     or (select count(*) from ifs_private.therapists) <> 1
     or has_table_privilege('authenticated','ifs_private.deck','select')
     or has_function_privilege('anon','public.ifs_call(text,jsonb)','execute') then
    raise exception 'La instalación no supera la comprobación de permisos y contenido.';
  end if;
end
$verify$;
commit;

select
  (select count(*) from ifs_private.deck) as cartas_ifs,
  (select count(*) from ifs_private.therapists) as psicologos_autorizados,
  (select count(*) from ifs_private.sessions) as sesiones_ifs,
  to_regclass('public.cope_sessions') as sesiones_cope,
  has_table_privilege('authenticated','ifs_private.deck','select') as lectura_directa_fichas,
  has_function_privilege('anon','public.ifs_call(text,jsonb)','execute') as acceso_sin_autenticar;
