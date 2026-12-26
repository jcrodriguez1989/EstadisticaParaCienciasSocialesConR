# Herramientas para el libro. Se cargan al abrir el .Rproj

ayuda <- function() cat('
  ver_libro()              vista previa mientras edita
  compilar()               compila la web completa en docs/
  compilar(todo = TRUE)    además regenera PDF y EPUB
  revisar()                referencias rotas y palabras repetidas
  publicar_netlify()       abre la carpeta docs y Netlify para arrastrarla
  guardar("qué cambió")    commit y push a GitHub
')

ver_libro <- function() bookdown::serve_book(dir = ".", output_dir = "docs",
                                             preview = TRUE, in_session = TRUE)

.render <- function(formato) {
  bookdown::render_book("index.Rmd", formato, output_dir = "_nuevo",
                        envir = new.env())
}

compilar <- function(todo = FALSE) {
  if (!file.exists("_bookdown.yml")) stop("Abra primero el proyecto del libro")
  unlink("_nuevo", recursive = TRUE)
  # archivo unido que queda cuando una compilación anterior falla
  unlink("EstadisticaParaCienciasSocialesConR.Rmd")
  .render("bookdown::gitbook")
  if (todo) {
    .render("bookdown::pdf_book")   # requiere LaTeX (tinytex::install_tinytex())
    .render("bookdown::epub_book")
  }
  # conserva el PDF y el EPUB anteriores si no se regeneraron
  previos <- list.files("docs", pattern = "\\.(pdf|epub)$", full.names = TRUE)
  faltan <- previos[!file.exists(file.path("_nuevo", basename(previos)))]
  file.copy(faltan, "_nuevo")
  unlink("docs", recursive = TRUE)
  unlink("EstadisticaParaCienciasSocialesConR_files", recursive = TRUE)
  if (!file.rename("_nuevo", "docs")) stop("No se pudo crear docs/. El resultado quedó en _nuevo/")
  message("Listo: docs/")
  revisar()
}

revisar <- function() {
  html <- list.files("docs", pattern = "\\.html$", full.names = TRUE)
  rotas <- Filter(function(f) any(grepl("<strong>??</strong>", readLines(f, warn = FALSE, encoding = "UTF-8"), fixed = TRUE)), html)
  if (length(rotas)) cat("Referencias rotas en:", rotas, sep = "\n  ")
  n <- 0
  for (f in list.files(pattern = "\\.Rmd$")) {
    x <- readLines(f, warn = FALSE, encoding = "UTF-8")
    i <- grep("(?<![\\p{L}\\\\])(de|la|el|que|en|una|los|las|del) \\1(?!\\p{L})", x, perl = TRUE)
    if (length(i)) { cat("Palabra repetida:", paste0(f, ":", i), sep = "\n  "); n <- n + 1 }
  }
  if (!length(rotas) && n == 0) cat("Sin problemas.\n")
}

publicar_netlify <- function() {
  if (!file.exists("docs/index.html")) stop("Primero ejecute compilar()")
  utils::browseURL(normalizePath("docs"))
  utils::browseURL("https://app.netlify.com/projects/estadisticaparacienciassociales/deploys")
  message("Arrastre la carpeta docs a la zona de despliegue manual de Netlify.")
}

guardar <- function(mensaje = paste("Actualización", Sys.Date())) {
  git <- function(...) if (system2("git", c(...)) != 0) stop("Falló git", call. = FALSE)
  git("status", "--short")
  if (interactive() && !identical(readline("¿Guardar y subir? (s/n) "), "s")) return(invisible(FALSE))
  git("add", "-A")
  git("commit", "-m", shQuote(mensaje))
  git("push")
}
