# INSTALAR_PAQUETES.R -------------------------------------------------------
# Fuentes de Datos Biomédicos y Web Semántica (8235) - Universidad de Burgos
#
# Qué hace:
#   1. Lee los .R, .Rmd y .qmd del repositorio y busca qué paquetes utilizan.
#   2. Compara la versión instalada con la última disponible (CRAN o GitHub).
#   3. Instala los que faltan, actualiza los antiguos y reinstala los dañados.
#   4. Comprueba que todos se pueden cargar y muestra un resumen.
#
# Cómo usarlo:
#   - En RStudio: abrid PRACTICA_FFDD_GIS.Rproj, reiniciad R
#     (Session > Restart R) y ejecutad:   source("INSTALAR_PAQUETES.R")
#   - En la terminal, desde la carpeta del repositorio:
#       Rscript INSTALAR_PAQUETES.R              # revisa e instala
#       Rscript INSTALAR_PAQUETES.R --informe    # solo revisa, no instala
#       Rscript INSTALAR_PAQUETES.R --markdown   # solo regenera PAQUETES.md
#
# Para revisar sin instalar desde RStudio:
#       SOLO_INFORME <- TRUE; source("INSTALAR_PAQUETES.R")
#
# Solo utiliza R base: funciona en una instalación de R recién hecha.

local({

  # * Configuración ---------------------------------------------------------

  # Carpetas que no forman parte de las prácticas de los estudiantes
  # Si tenéis carpetas en el repositorio, que no queréis que el script lea, deberéis mencionarlas
  carpetas_excluidas <- c("renv", "packrat")

  # Paquetes que el código menciona, pero que no hacen falta en las prácticas
  # (en Ómicas aparecen como ejemplo que "no ejecutaremos hoy")
  no_necesarios <- c("ctv", "BiocManager")

  # Paquetes necesarios que no aparecen en ningún library() ni pkg::funcion()
  implicitos <- list(
    maps      = "^TEORIA/Practica_PubMed_Query/.*\\.R$", # map_data("world")
    oro.nifti = "Practica_Imagenes_Biomedicas.*\\.Rmd$", # la práctica pide instalarlo
    rmarkdown = "\\.(Rmd|qmd)$",                        # botón "Knit"
    mgcv      = "06_VISUALIZACION_INFORMACION\\.R$"     # geom_smooth() con n >= 1000
  )

  # Paquetes que no están en CRAN
  en_github <- c(
    jasmines              = "djnavarro/jasmines",
    WikidataQueryServiceR = "wikimedia/WikidataQueryServiceR"
  )
  # Retirado de CRAN: se usa la copia del repositorio o, si no está, el archivo
  archivados <- list(
    SPARQL = list(
      version      = "1.16",
      local        = "INPUT/PACKAGES/SPARQL_1.16.tar.gz",
      url          = "https://cran.r-project.org/src/contrib/Archive/SPARQL/SPARQL_1.16.tar.gz",
      dependencias = c("XML", "RCurl")
    )
  )

  # Para qué se usa cada paquete (se muestra en PAQUETES.md)
  descripcion <- c(
    bibliometrix = "Análisis bibliométrico",
    dplyr = "Manipulación de tablas",
    EHR = "Procesamiento de historias clínicas electrónicas",
    EHRtemporalVariability = "Variabilidad temporal en historias clínicas",
    ggplot2 = "Gráficos",
    ggraph = "Gráficos de redes con ggplot2",
    ggrepel = "Etiquetas que no se solapan en ggplot2",
    ggwordcloud = "Nubes de palabras con ggplot2",
    HardyWeinberg = "Equilibrio de Hardy-Weinberg",
    htmltools = "Insertar HTML en los documentos",
    httr2 = "Peticiones HTTP y APIs web",
    igraph = "Análisis de grafos",
    janitor = "Limpieza de nombres de columnas",
    jasmines = "Arte generativo",
    jsonld = "Datos enlazados en JSON-LD",
    jsonlite = "Lectura y escritura de JSON",
    knitr = "Tablas y ejecución de código en R Markdown",
    listviewer = "Visor interactivo de JSON y listas",
    lobstr = "Estructura y memoria de los objetos de R",
    lubridate = "Fechas y horas",
    maps = "Mapas para map_data()",
    medExtractR = "Extracción de medicación en textos clínicos",
    mgcv = "Suavizado GAM en geom_smooth()",
    oro.dicom = "Imágenes médicas DICOM",
    oro.nifti = "Imágenes médicas NIfTI",
    pacman = "Instalar y cargar paquetes a la vez",
    patchwork = "Combinar varios gráficos",
    png = "Lectura de imágenes PNG",
    PubMedWordcloud = "Nubes de palabras con resúmenes de PubMed",
    pubmedR = "Consultas a PubMed",
    pxR = "Archivos PC-Axis (.px) del INE",
    R6 = "Programación orientada a objetos: R6",
    RColorBrewer = "Paletas de colores",
    rcrossref = "Consultas de DOI en Crossref",
    rdflib = "Grafos RDF y consultas SPARQL locales",
    readr = "Lectura y escritura de CSV y texto",
    readxl = "Lectura de Excel",
    RefManageR = "Gestión de referencias bibliográficas",
    rmarkdown = "Renderizar documentos .Rmd",
    RNifti = "Lectura rápida de imágenes NIfTI",
    S7 = "Programación orientada a objetos: S7",
    scales = "Formatos de ejes y etiquetas",
    SnowballC = "Reducción de palabras a su raíz (stemming)",
    SPARQL = "Consultas a servidores SPARQL",
    stopwords = "Listas de palabras vacías",
    stringi = "Tratamiento avanzado de texto",
    stringr = "Tratamiento de texto",
    syuzhet = "Análisis de sentimiento",
    tibble = "Tablas modernas",
    tidygraph = "Grafos en formato tidy",
    tidyjson = "JSON a tablas",
    tidyr = "Reorganización de tablas",
    tidytext = "Minería de texto en formato tidy",
    tidyverse = "Colección para ciencia de datos (incluye dplyr, ggplot2, readr...)",
    vegan = "Distancias, nMDS y PERMANOVA",
    visNetwork = "Redes interactivas",
    WikidataQueryServiceR = "Consultas a Wikidata",
    wordcloud = "Nubes de palabras",
    wordcloud2 = "Nubes de palabras interactivas",
    XML = "Lectura y escritura de XML",
    xml2 = "Lectura y navegación de XML"
  )

  # * Opciones de ejecución -------------------------------------------------

  args         <- commandArgs(trailingOnly = TRUE)
  markdown     <- "--markdown" %in% args
  solo_informe <- markdown || "--informe" %in% args ||
    isTRUE(get0("SOLO_INFORME", envir = globalenv(), inherits = FALSE))

  if (!file.exists("PRACTICA_FFDD_GIS.Rproj")) {
    stop("Ejecutad el script desde la carpeta del repositorio ",
         "(abrid antes PRACTICA_FFDD_GIS.Rproj).\n  Carpeta actual: ", getwd(),
         call. = FALSE)
  }

  opciones <- options(
    timeout = max(600, getOption("timeout")),       # descargas lentas
    install.packages.compile.from.source = "never"  # sin preguntas en Windows/macOS
  )
  on.exit(options(opciones), add = TRUE)

  repos <- getOption("repos")
  if (is.null(repos) || !"CRAN" %in% names(repos) || repos[["CRAN"]] == "@CRAN@") {
    repos["CRAN"] <- "https://cloud.r-project.org"
    options(repos = repos)
  }

  titulo <- function(...) cat("\n== ", ..., " ==\n", sep = "")

  # * 1. Buscar los paquetes en el código -----------------------------------

  # Devuelve solo el código R (en .Rmd/.qmd, el contenido de los bloques {r})
  leer_codigo <- function(archivo) {
    lineas <- readLines(archivo, warn = FALSE, encoding = "UTF-8")
    if (grepl("\\.R$", archivo, ignore.case = TRUE)) return(lineas)
    dentro <- FALSE
    es_codigo <- logical(length(lineas))
    for (i in seq_along(lineas)) {
      if (!dentro && grepl("^\\s*```+\\s*\\{[rR][ ,}]", lineas[i])) {
        dentro <- TRUE
      } else if (dentro && grepl("^\\s*```+\\s*$", lineas[i])) {
        dentro <- FALSE
      } else {
        es_codigo[i] <- dentro
      }
    }
    lineas[es_codigo]
  }

  # Recorre el código ya analizado por R: ignora comentarios y cadenas de texto
  buscar_paquetes <- function(expr) {
    encontrados <- character()
    recorrer <- function(e) {
      if (is.call(e)) {
        fun <- e[[1]]
        if (is.call(fun) && length(fun) == 3) fun <- fun[[3]]  # pkg::fun(...)
        fun <- if (is.name(fun)) as.character(fun) else ""
        if (fun %in% c("::", ":::")) {
          encontrados <<- c(encontrados, as.character(e[[2]]))
        } else if (fun %in% c("library", "require", "requireNamespace",
                              "loadNamespace") && length(e) > 1) {
          if (is.name(e[[2]]) || is.character(e[[2]])) {
            encontrados <<- c(encontrados, as.character(e[[2]]))
          }
        } else if (fun == "p_load") {
          for (a in as.list(e)[-1]) {
            if (is.name(a) || is.character(a)) {
              encontrados <<- c(encontrados, as.character(a))
            }
          }
        }
      }
      if (is.call(e) || is.expression(e) || is.pairlist(e)) {
        for (hijo in as.list(e)) {
          if (!missing(hijo) && !is.null(hijo)) recorrer(hijo)
        }
      }
    }
    recorrer(expr)
    unique(encontrados[nzchar(encontrados)])
  }

  paquetes_de <- function(archivo) {
    codigo <- leer_codigo(archivo)
    expr <- tryCatch(parse(text = codigo, keep.source = FALSE, encoding = "UTF-8"),
                     error = function(e) NULL)
    if (!is.null(expr)) return(buscar_paquetes(expr))
    # Si el archivo tiene un error de sintaxis, búsqueda línea a línea
    cat("  Aviso: error de sintaxis en ", archivo, "; búsqueda aproximada\n", sep = "")
    unlist(lapply(codigo, function(l) {
      e <- tryCatch(parse(text = l, keep.source = FALSE), error = function(e) NULL)
      if (is.null(e)) character() else buscar_paquetes(e)
    }))
  }

  titulo("1. Buscando paquetes en el código")
  archivos <- list.files(".", pattern = "\\.(R|Rmd|qmd)$", recursive = TRUE,
                         ignore.case = TRUE)
  archivos <- archivos[!sub("/.*", "", archivos) %in% carpetas_excluidas &
                         basename(archivos) != "INSTALAR_PAQUETES.R" &
                         !grepl("conflicted copy", archivos)]  # copias de Dropbox

  por_archivo <- lapply(archivos, function(a) {
    extra <- names(implicitos)[vapply(implicitos, grepl, logical(1), x = a)]
    unique(c(paquetes_de(a), extra))
  })
  names(por_archivo) <- archivos

  base_r <- rownames(installed.packages(priority = "base"))
  por_archivo <- lapply(por_archivo, function(p) {
    p <- setdiff(p, c(base_r, no_necesarios))
    p[order(tolower(p))]
  })
  paquetes <- unique(unlist(por_archivo))
  paquetes <- paquetes[order(tolower(paquetes))]

  for (a in archivos[lengths(por_archivo) > 0]) {
    cat("\n", a, "\n", sep = "")
    cat(strwrap(paste(por_archivo[[a]], collapse = ", "), indent = 4, exdent = 4),
        sep = "\n")
  }
  cat("\n", length(archivos), " archivos revisados, ", length(paquetes),
      " paquetes necesarios\n", sep = "")

  # * 2. Comparar versiones -------------------------------------------------

  titulo("2. Comparando versiones (puede tardar un poco)")

  # En Windows y macOS se prefieren los binarios: no necesitan compilador
  tipo <- if (.Platform$pkgType == "source") "source" else "binary"
  consultar <- function(tipo) {
    p <- suppressWarnings(available.packages(type = tipo))
    setNames(p[, "Version"], p[, "Package"])
  }
  cran        <- consultar(tipo)
  cran_fuente <- if (tipo == "source") cran else consultar("source")
  if (length(cran_fuente) == 0) {
    stop("No se puede consultar CRAN. Revisad la conexión a internet.", call. = FALSE)
  }
  solo_fuente <- setdiff(names(cran_fuente), names(cran))
  cran <- c(cran, cran_fuente[solo_fuente])

  version_github <- function(repo) {
    con <- url(paste0("https://raw.githubusercontent.com/", repo, "/HEAD/DESCRIPTION"))
    on.exit(close(con))
    tryCatch(unname(read.dcf(con, fields = "Version")[1, 1]),
             error = function(e) NA_character_, warning = function(w) NA_character_)
  }

  origen <- ifelse(paquetes %in% names(en_github), "GitHub",
                   ifelse(paquetes %in% names(archivados), "Archivo CRAN", "CRAN"))
  names(origen) <- paquetes
  ultima <- vapply(paquetes, function(p) switch(
    origen[[p]],
    "GitHub"       = version_github(en_github[[p]]),
    "Archivo CRAN" = archivados[[p]]$version,
    unname(cran[p])
  ), character(1))

  versiones_instaladas <- function() {
    i <- installed.packages(noCache = TRUE)
    i <- i[!duplicated(i[, "Package"]), , drop = FALSE]  # la primera es la que carga R
    unname(setNames(i[, "Version"], i[, "Package"])[paquetes])
  }

  # Intenta cargar cada paquete en otra sesión de R; devuelve los que fallan
  no_cargan <- function(p) {
    if (length(p) == 0) return(character())
    guion  <- tempfile(fileext = ".R")
    salida <- tempfile()
    on.exit(unlink(c(guion, salida)))
    writeLines(c(
      sprintf(".libPaths(%s)", paste(deparse(.libPaths()), collapse = "")),
      sprintf("for (p in %s) {", paste(deparse(p), collapse = "")),
      "  ok <- tryCatch({ loadNamespace(p); TRUE }, error = function(e) FALSE)",
      sprintf("  cat(p, ok, '\\n', file = %s, append = TRUE)", deparse(salida)),
      "}"
    ), guion, useBytes = TRUE)
    system2(file.path(R.home("bin"), "Rscript"), c("--vanilla", shQuote(guion)),
            stdout = FALSE, stderr = FALSE)
    if (!file.exists(salida)) return(p)
    res <- read.table(salida, col.names = c("paquete", "ok"))
    setdiff(p, res$paquete[res$ok])
  }

  evaluar <- function() {
    inst  <- versiones_instaladas()
    rotos <- no_cargan(paquetes[!is.na(inst)])
    antiguo <- !is.na(inst) & !is.na(ultima)
    antiguo[antiguo] <- mapply(function(a, b) utils::compareVersion(a, b) < 0,
                               inst[antiguo], ultima[antiguo])
    estado <- ifelse(is.na(inst), "FALTA",
                     ifelse(paquetes %in% rotos, "NO CARGA",
                            ifelse(antiguo, "ANTIGUO", "ok")))
    data.frame(paquete = paquetes, instalada = ifelse(is.na(inst), "-", inst),
               ultima = ifelse(is.na(ultima), "?", ultima),
               origen = unname(origen), estado = estado, row.names = NULL)
  }

  # * Generar PAQUETES.md (solo con --markdown) -----------------------------

  if (markdown) {
    con_paquetes <- archivos[lengths(por_archivo) > 0]
    enlace <- c(
      CRAN = "[%1$s](https://cran.r-project.org/package=%1$s)",
      GitHub = "[%1$s](https://github.com/%2$s)",
      "Archivo CRAN" = "%1$s"
    )
    uso <- descripcion[paquetes]
    uso[is.na(uso)] <- ""
    writeLines(c(
      "# Paquetes de R para las prácticas",
      "",
      paste0("> Archivo generado con `Rscript INSTALAR_PAQUETES.R --markdown` (",
             format(Sys.Date(), "%d/%m/%Y"), "). No lo editéis a mano."),
      "",
      "Para instalarlos todos, abrid `PRACTICA_FFDD_GIS.Rproj` en RStudio, reiniciad R",
      "(*Session > Restart R*) y ejecutad:",
      "",
      "```r",
      "source(\"INSTALAR_PAQUETES.R\")",
      "```",
      "",
      "## Paquetes por práctica",
      "",
      "| Archivo | Paquetes |",
      "|:--|:--|",
      sprintf("| `%s` | %s |", con_paquetes,
              vapply(por_archivo[con_paquetes], paste, "", collapse = ", ")),
      "",
      "## Lista completa",
      "",
      "| Paquete | Para qué se usa | Última versión | Origen |",
      "|:--|:--|:--|:--|",
      sprintf("| %s | %s | %s | %s |",
              sprintf(enlace[origen], paquetes, unname(en_github[paquetes])),
              uso, ifelse(is.na(ultima), "?", ultima), origen)
    ), "PAQUETES.md", useBytes = TRUE)
    cat("Creado PAQUETES.md\n")
    return(invisible())
  }

  tabla <- evaluar()
  print(tabla, right = FALSE, row.names = FALSE)
  pendientes <- tabla$paquete[tabla$estado != "ok"]
  sin_origen <- tabla$paquete[tabla$ultima == "?" & tabla$origen == "CRAN"]
  if (length(sin_origen) > 0) {
    cat("\nNo disponibles en CRAN para vuestra versión de R (",
        as.character(getRversion()), "): ", paste(sin_origen, collapse = ", "),
        "\n", sep = "")
  }

  if (length(pendientes) == 0) {
    cat("\nTodo correcto: tenéis todos los paquetes en su última versión.\n")
    return(invisible(tabla))
  }
  cat("\nPendientes (", length(pendientes), "): ",
      paste(pendientes, collapse = ", "), "\n", sep = "")
  if (solo_informe) {
    cat("Modo informe: no se ha instalado nada.\n")
    return(invisible(tabla))
  }

  # * 3. Instalar -----------------------------------------------------------

  # Windows no permite reemplazar un paquete que está en uso
  en_uso <- intersect(pendientes, loadedNamespaces())
  if (.Platform$OS.type == "windows" && length(en_uso) > 0) {
    stop("Hay paquetes en uso que se deben actualizar: ",
         paste(en_uso, collapse = ", "),
         ".\n  Reiniciad R (Session > Restart R) y volved a ejecutar el script.",
         call. = FALSE)
  }

  # Sin permisos en la biblioteca del sistema se usa la personal
  if (file.access(.libPaths()[1], 2) != 0) {
    personal <- strsplit(Sys.getenv("R_LIBS_USER"), .Platform$path.sep)[[1]][1]
    personal <- path.expand(personal)
    dir.create(personal, recursive = TRUE, showWarnings = FALSE)
    .libPaths(c(personal, .libPaths()))
  }

  titulo("3. Instalando en ", .libPaths()[1])

  # Un fallo en un paquete no debe impedir que se instalen los demás
  intentar <- function(expr) {
    tryCatch(expr, error = function(e) cat("  ERROR:", conditionMessage(e), "\n"))
  }
  instalar_cran <- function(p) {
    p <- intersect(p, names(cran))
    binarios <- setdiff(p, solo_fuente)
    fuentes  <- intersect(p, solo_fuente)
    if (length(binarios) > 0) intentar(install.packages(binarios, type = tipo))
    if (length(fuentes) > 0) intentar(install.packages(fuentes, type = "source"))
  }
  falta <- function(p) p[!p %in% rownames(installed.packages(noCache = TRUE))]

  instalar_cran(pendientes[origen[pendientes] == "CRAN"])

  for (p in intersect(pendientes, names(archivados))) {
    info <- archivados[[p]]
    instalar_cran(falta(info$dependencias))
    archivo <- if (file.exists(info$local)) info$local else info$url
    intentar(install.packages(archivo, repos = NULL, type = "source"))
  }

  de_github <- intersect(pendientes, names(en_github))
  if (length(de_github) > 0) {
    instalar_cran(falta("remotes"))
    for (p in de_github) {
      # Se descarga el .tar.gz en lugar de usar install_github(): la API de GitHub
      # limita las peticiones por IP y en el aula todos compartimos la misma
      intentar(remotes::install_url(
        paste0("https://github.com/", en_github[[p]], "/archive/HEAD.tar.gz"),
        upgrade = "never", force = TRUE
      ))
    }
  }

  # * 4. Comprobación final -------------------------------------------------

  titulo("4. Comprobación final")
  final <- evaluar()
  print(final[final$paquete %in% pendientes, ], right = FALSE, row.names = FALSE)
  fallos <- final$paquete[final$estado != "ok"]

  if (length(fallos) == 0) {
    cat("\nTodo correcto: ya podéis hacer todas las prácticas.",
        "\nReiniciad R (Session > Restart R) antes de empezar.\n")
  } else {
    cat("\nSiguen pendientes: ", paste(fallos, collapse = ", "),
        "\nBuscad más arriba el primer mensaje de ERROR de cada uno.\n", sep = "")
    if (Sys.info()[["sysname"]] == "Linux") {
      cat("En Ubuntu/Debian suelen faltar bibliotecas del sistema. Instaladlas con:\n",
          "  sudo apt install build-essential gfortran cmake libcurl4-openssl-dev ",
          "libssl-dev libxml2-dev librdf0-dev libnode-dev libmagick++-dev ",
          "libglpk-dev libfontconfig1-dev libharfbuzz-dev libfribidi-dev ",
          "libfreetype-dev libpng-dev libtiff-dev libjpeg-dev\n",
          "y volved a ejecutar el script.\n", sep = "")
    }
    if (!interactive()) quit(status = 1)
  }
  invisible(final)
})
