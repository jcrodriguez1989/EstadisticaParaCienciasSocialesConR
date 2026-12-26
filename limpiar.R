# Ejecutar una vez: borra restos de compilaciones anteriores
stopifnot(file.exists("_bookdown.yml"))
unlink(c("EstadisticaParaCienciasSocialesConR_files", "_bookdown_files"), recursive = TRUE)
message("Listo.")
