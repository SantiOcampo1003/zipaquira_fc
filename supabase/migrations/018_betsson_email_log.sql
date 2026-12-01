-- Constancia del envío de la boleta de cada solicitud de Betsson (último intento).
-- Ejecutar en Supabase → SQL Editor.
alter table public.betsson_submissions
  add column if not exists email_sent_at timestamptz,
  add column if not exists email_sent_to text,
  add column if not exists email_error text,
  add column if not exists email_attempts integer not null default 0,
  add column if not exists email_last_attempt_at timestamptz;
