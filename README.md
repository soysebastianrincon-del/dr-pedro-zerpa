# Dr. Pedro Zerpa — sitio web

Cirujano plástico especialista en lifting facial · Bogotá y Santo Domingo.

- `ruby build.rb` genera la web en `sitio/` (contenido en `contenido.rb`, estilos y scripts en `src/assets/`).
- Para la versión pública: `PUBLICO=1 BASE=/dr-pedro-zerpa/ ruby build.rb` (en el dominio propio, `BASE=/`).
- Para actualizar sin git: subir `subir.zip` por la web de GitHub; el flujo lo descomprime y publica `sitio/` en GitHub Pages.
