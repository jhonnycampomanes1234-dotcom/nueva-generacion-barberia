alter table public.appointments
  add column if not exists customer_email text;
