# Trabajar con el libro desde RStudio

## Instalar los cambios (una vez)
1. En la carpeta del libro, guarde primero lo que tenga pendiente y actualice:
   `git add -A` · `git commit -m "Pendientes"` · `git pull`
2. `git tag antes-limpieza` y `git push origin antes-limpieza`
3. Descomprima `actualizacion_libro.zip` en la carpeta del libro y reemplace.
4. Cierre y abra el `.Rproj`; ejecute `source("limpiar.R")`.
5. `compilar()`, revise `docs/index.html`, luego `guardar("Limpieza")` y `publicar_netlify()`.

## Uso diario
1. `ver_libro()` y edite el `.Rmd` del capítulo.
2. `compilar()` (o `compilar(todo = TRUE)` para PDF y EPUB).
3. `guardar("qué cambió")`
4. `publicar_netlify()`

Compile siempre antes de publicar: la vista previa puede dejar `docs/` incompleta.

## Volver atrás
En Netlify, pestaña **Deploys**, elija un despliegue anterior y pulse **Publish deploy**.
Los fuentes anteriores están en la etiqueta `antes-limpieza`.
