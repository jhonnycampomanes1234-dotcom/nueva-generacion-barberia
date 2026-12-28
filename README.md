# Nueva Generación — Barbería

Sitio de reservas publicado en GitHub Pages:
https://jhonnycampomanes1234-dotcom.github.io/nueva-generacion-barberia/

## Actualización de Supabase

La nueva reserva guarda el correo del cliente en `appointments.customer_email`. Antes de usar la versión actualizada, ejecutar una vez el contenido de `supabase-customer-email-migration.sql` en Supabase → SQL Editor.

Para habilitar el catálogo, los permisos de Anita para editarlo y la carga compartida de fotos, ejecutar también una vez `supabase-products-migration.sql` en Supabase → SQL Editor. La migración crea el catálogo, el almacenamiento público de imágenes, sus permisos y precarga los productos compartidos. Los productos se mantienen ocultos hasta que Anita agregue una foto y los publique. Después, Anita entra con su cuenta de administradora y desde su panel puede agregar, editar, publicar u ocultar y eliminar productos; puede escribir nuevas categorías (por ejemplo, Ropa).

## Publicación

GitHub Pages publica automáticamente la carpeta raíz de la rama `main`.

La clave publishable de Supabase en `index.html` está diseñada para uso en el navegador. Nunca agregar una clave `secret` ni `service_role` a este repositorio.
