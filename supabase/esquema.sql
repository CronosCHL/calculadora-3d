-- Calculadora 3D · esquema de sincronización (Supabase)
-- Pegar completo en SQL Editor → Run. Se puede ejecutar más de una vez sin problemas.

create table if not exists public.registros (
  user_id     uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  tipo        text        not null,  -- ajustes | contador | filamento | producto | carrete | cotizacion | foto
  id          text        not null,
  data        jsonb,
  t           bigint      not null,  -- marca de tiempo del cambio en el dispositivo (ms)
  borrado     boolean     not null default false,
  actualizado timestamptz not null default now(),  -- fijada por el servidor; la usan los dispositivos para bajar cambios
  primary key (user_id, tipo, id)
);
create index if not exists registros_usuario_actualizado on public.registros (user_id, actualizado);

-- Cada usuario solo ve y modifica sus propios registros
alter table public.registros enable row level security;
drop policy if exists "registros_select_propios" on public.registros;
drop policy if exists "registros_insert_propios" on public.registros;
drop policy if exists "registros_update_propios" on public.registros;
drop policy if exists "registros_delete_propios" on public.registros;
create policy "registros_select_propios" on public.registros for select to authenticated using ((select auth.uid()) = user_id);
create policy "registros_insert_propios" on public.registros for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "registros_update_propios" on public.registros for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "registros_delete_propios" on public.registros for delete to authenticated using ((select auth.uid()) = user_id);

-- Gana el cambio más reciente: se descarta una escritura más antigua que la guardada,
-- y la fecha "actualizado" siempre la pone el servidor.
create or replace function public.registros_antes_de_guardar()
returns trigger language plpgsql set search_path = '' as $$
begin
  if tg_op = 'UPDATE' and old.t > new.t then
    return null;
  end if;
  new.actualizado := clock_timestamp();
  return new;
end $$;
drop trigger if exists registros_antes_de_guardar on public.registros;
create trigger registros_antes_de_guardar before insert or update on public.registros
  for each row execute function public.registros_antes_de_guardar();
