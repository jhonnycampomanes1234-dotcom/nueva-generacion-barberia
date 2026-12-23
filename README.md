# Nueva Generación — Barbería

Sitio de reservas publicado en GitHub Pages:
https://jhonnycampomanes1234-dotcom.github.io/nueva-generacion-barberia/

## Actualización de Supabase

La nueva reserva guarda el correo del cliente en `appointments.customer_email`. Antes de usar la versión actualizada, ejecutar una vez el contenido de `supabase-customer-email-migration.sql` en Supabase → SQL Editor.

## Publicación

GitHub Pages publica automáticamente la carpeta raíz de la rama `main`.

La clave publishable de Supabase en `index.html` está diseñada para uso en el navegador. Nunca agregar una clave `secret` ni `service_role` a este repositorio.
