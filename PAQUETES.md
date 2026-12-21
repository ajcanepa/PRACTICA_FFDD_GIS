# Paquetes de R para las prácticas

> Archivo generado con `Rscript INSTALAR_PAQUETES.R --markdown` (21/12/2026). No lo editéis a mano.

Para instalarlos todos, abrid `PRACTICA_FFDD_GIS.Rproj` en RStudio, reiniciad R
(*Session > Restart R*) y ejecutad:

```r
source("INSTALAR_PAQUETES.R")
```

## Paquetes por práctica

| Archivo | Paquetes |
|:--|:--|
| `00_PRACTICA_GITHUB/Analysis.R` | jsonlite, readxl, tidyjson, tidyverse |
| `00_PRACTICA_GITHUB/Practica_Github.Rmd` | htmltools, knitr, rmarkdown |
| `01_SEMINARIO_GITHUB_RMARKDOWN/Prueba_Seminario.Rmd` | knitr, rmarkdown |
| `02_OBJETOS_R/02_OBJETOS_R.R` | dplyr, lobstr |
| `02_OBJETOS_R/caracter_vs_factor.R` | ggplot2, patchwork |
| `04_IMPORTACION_EXPORTACION_DATOS/04_IMPORTACION_EXPORTACION_DATOS.R` | dplyr, janitor, jsonlite, lobstr, pxR, readr, readxl, scales, tidyjson, tidyverse, XML, xml2 |
| `05_PROCESAMIENTO_MANEJO_DATOS/05_PROCESAMIENTO_MANEJO_DATOS.R` | dplyr, ggplot2, readr, tidyr, tidyverse |
| `06_VISUALIZACION_INFORMACION/06_VISUALIZACION_INFORMACION.R` | ggrepel, mgcv, tidyverse |
| `06_VISUALIZACION_INFORMACION/Art_ggplot2.R` | jasmines |
| `06_VISUALIZACION_INFORMACION/figuras_ggplot2.R` | tidyverse |
| `07_CONSULTAS_RDF_SPARQL/07_CONSULTAS_RDF_SPARQL.R` | dplyr, httr2, jsonld, jsonlite, rdflib, SPARQL, tibble, tidyr, tidyverse, WikidataQueryServiceR |
| `07_CONSULTAS_RDF_SPARQL/FFDD_GIS_Practica_RDF_JSON-LD/practica_jsonld_rdf.Rmd` | ggraph, jsonld, jsonlite, knitr, listviewer, rdflib, rmarkdown, scales, tidygraph, tidyjson, tidyverse, visNetwork |
| `08_PRACTICAS_PUBMED/CITAS_EN_RMARKDOWN/bibliografia_citedrive_biometereologia.Rmd` | knitr, rmarkdown |
| `08_PRACTICAS_PUBMED/Practica_PubMed_Query/Ejemplo_Consulta_PubMed_pubmedR.R` | bibliometrix, pubmedR |
| `08_PRACTICAS_PUBMED/PubMed_WorldCloud/PubMed_WorldCloud.R` | ggwordcloud, PubMedWordcloud, stringr, tidytext |
| `TEORIA/FFDD_GIS_Practica_EHR/FFDD_Practica_EHR.Rmd` | EHR, EHRtemporalVariability, knitr, medExtractR, rmarkdown, stringi, tidyverse |
| `TEORIA/FFDD_GIS_Practica_Imagenes_Biomedicas/FFDD_GIS_Practica_Imagenes_Biomedicas_R.Rmd` | knitr, oro.dicom, oro.nifti, patchwork, png, rmarkdown, RNifti, tidyverse |
| `TEORIA/FFDD_GIS_Practica_Mineria_Texto_R/FFDD_GIS_Practica_Mineria_Texto_R.Rmd` | ggwordcloud, knitr, rmarkdown, scales, SnowballC, stopwords, syuzhet, tidytext, tidyverse, vegan |
| `TEORIA/FFDD_GIS_Practicas_Analisis_Omicas/FFDD_GIS_Practicas_Analisis_Omicas.Rmd` | HardyWeinberg, httr2, knitr, rmarkdown, tidyverse |
| `TEORIA/Practica_PubMed_Query/Ejemplo_Consulta_PubMed_pubmedR.R` | bibliometrix, maps, pubmedR, RColorBrewer, tidyverse, wordcloud, wordcloud2 |
| `TEORIA/Practica_xml_rdf/EJEMPLO_TRIPLES_RDF/Ejemplo_Triples_Turtle_visualizacion.R` | igraph, rdflib, tidyverse, visNetwork |
| `TEORIA/TEMA1_POO/Referencia_APA.R` | lubridate, pacman, rcrossref, RefManageR, stringr |
| `TEORIA/TEMA1_POO/Tema1_slides_POO.R` | ggplot2, lobstr, R6, readr, S7, tidyverse |

## Lista completa

| Paquete | Para qué se usa | Última versión | Origen |
|:--|:--|:--|:--|
| [bibliometrix](https://cran.r-project.org/package=bibliometrix) | Análisis bibliométrico | 5.6.0 | CRAN |
| [dplyr](https://cran.r-project.org/package=dplyr) | Manipulación de tablas | 1.2.1 | CRAN |
| [EHR](https://cran.r-project.org/package=EHR) | Procesamiento de historias clínicas electrónicas | 0.4-11 | CRAN |
| [EHRtemporalVariability](https://cran.r-project.org/package=EHRtemporalVariability) | Variabilidad temporal en historias clínicas | 1.2.3 | CRAN |
| [ggplot2](https://cran.r-project.org/package=ggplot2) | Gráficos | 4.0.5 | CRAN |
| [ggraph](https://cran.r-project.org/package=ggraph) | Gráficos de redes con ggplot2 | 2.2.2 | CRAN |
| [ggrepel](https://cran.r-project.org/package=ggrepel) | Etiquetas que no se solapan en ggplot2 | 0.9.8 | CRAN |
| [ggwordcloud](https://cran.r-project.org/package=ggwordcloud) | Nubes de palabras con ggplot2 | 0.6.2 | CRAN |
| [HardyWeinberg](https://cran.r-project.org/package=HardyWeinberg) | Equilibrio de Hardy-Weinberg | 1.7.9 | CRAN |
| [htmltools](https://cran.r-project.org/package=htmltools) | Insertar HTML en los documentos | 0.5.9 | CRAN |
| [httr2](https://cran.r-project.org/package=httr2) | Peticiones HTTP y APIs web | 1.3.0 | CRAN |
| [igraph](https://cran.r-project.org/package=igraph) | Análisis de grafos | 2.3.4 | CRAN |
| [janitor](https://cran.r-project.org/package=janitor) | Limpieza de nombres de columnas | 2.2.1 | CRAN |
| [jasmines](https://github.com/djnavarro/jasmines) | Arte generativo | 0.0.0.9001 | GitHub |
| [jsonld](https://cran.r-project.org/package=jsonld) | Datos enlazados en JSON-LD | 2.2.1 | CRAN |
| [jsonlite](https://cran.r-project.org/package=jsonlite) | Lectura y escritura de JSON | 2.0.0 | CRAN |
| [knitr](https://cran.r-project.org/package=knitr) | Tablas y ejecución de código en R Markdown | 1.52 | CRAN |
| [listviewer](https://cran.r-project.org/package=listviewer) | Visor interactivo de JSON y listas | 4.0.0 | CRAN |
| [lobstr](https://cran.r-project.org/package=lobstr) | Estructura y memoria de los objetos de R | 1.2.2 | CRAN |
| [lubridate](https://cran.r-project.org/package=lubridate) | Fechas y horas | 1.9.5 | CRAN |
| [maps](https://cran.r-project.org/package=maps) | Mapas para map_data() | 3.4.4 | CRAN |
| [medExtractR](https://cran.r-project.org/package=medExtractR) | Extracción de medicación en textos clínicos | 0.4.1 | CRAN |
| [mgcv](https://cran.r-project.org/package=mgcv) | Suavizado GAM en geom_smooth() | 1.9-5 | CRAN |
| [oro.dicom](https://cran.r-project.org/package=oro.dicom) | Imágenes médicas DICOM | 0.5.3 | CRAN |
| [oro.nifti](https://cran.r-project.org/package=oro.nifti) | Imágenes médicas NIfTI | 0.11.4 | CRAN |
| [pacman](https://cran.r-project.org/package=pacman) | Instalar y cargar paquetes a la vez | 0.5.1 | CRAN |
| [patchwork](https://cran.r-project.org/package=patchwork) | Combinar varios gráficos | 1.3.2 | CRAN |
| [png](https://cran.r-project.org/package=png) | Lectura de imágenes PNG | 0.1-9 | CRAN |
| [pubmedR](https://cran.r-project.org/package=pubmedR) | Consultas a PubMed | 1.1.0 | CRAN |
| [PubMedWordcloud](https://cran.r-project.org/package=PubMedWordcloud) | Nubes de palabras con resúmenes de PubMed | 0.3.7 | CRAN |
| [pxR](https://cran.r-project.org/package=pxR) | Archivos PC-Axis (.px) del INE | 0.42.8 | CRAN |
| [R6](https://cran.r-project.org/package=R6) | Programación orientada a objetos: R6 | 2.6.1 | CRAN |
| [RColorBrewer](https://cran.r-project.org/package=RColorBrewer) | Paletas de colores | 1.1-3 | CRAN |
| [rcrossref](https://cran.r-project.org/package=rcrossref) | Consultas de DOI en Crossref | 1.2.1 | CRAN |
| [rdflib](https://cran.r-project.org/package=rdflib) | Grafos RDF y consultas SPARQL locales | 0.2.9 | CRAN |
| [readr](https://cran.r-project.org/package=readr) | Lectura y escritura de CSV y texto | 2.2.0 | CRAN |
| [readxl](https://cran.r-project.org/package=readxl) | Lectura de Excel | 1.6.0 | CRAN |
| [RefManageR](https://cran.r-project.org/package=RefManageR) | Gestión de referencias bibliográficas | 1.4.0 | CRAN |
| [rmarkdown](https://cran.r-project.org/package=rmarkdown) | Renderizar documentos .Rmd | 2.32 | CRAN |
| [RNifti](https://cran.r-project.org/package=RNifti) | Lectura rápida de imágenes NIfTI | 1.10.0 | CRAN |
| [S7](https://cran.r-project.org/package=S7) | Programación orientada a objetos: S7 | 1.0.1 | CRAN |
| [scales](https://cran.r-project.org/package=scales) | Formatos de ejes y etiquetas | 1.4.0 | CRAN |
| [SnowballC](https://cran.r-project.org/package=SnowballC) | Reducción de palabras a su raíz (stemming) | 0.7.1 | CRAN |
| SPARQL | Consultas a servidores SPARQL | 1.16 | Archivo CRAN |
| [stopwords](https://cran.r-project.org/package=stopwords) | Listas de palabras vacías | 2.3 | CRAN |
| [stringi](https://cran.r-project.org/package=stringi) | Tratamiento avanzado de texto | 1.8.9 | CRAN |
| [stringr](https://cran.r-project.org/package=stringr) | Tratamiento de texto | 1.6.0 | CRAN |
| [syuzhet](https://cran.r-project.org/package=syuzhet) | Análisis de sentimiento | 1.0.7 | CRAN |
| [tibble](https://cran.r-project.org/package=tibble) | Tablas modernas | 3.3.1 | CRAN |
| [tidygraph](https://cran.r-project.org/package=tidygraph) | Grafos en formato tidy | 1.3.1 | CRAN |
| [tidyjson](https://cran.r-project.org/package=tidyjson) | JSON a tablas | 0.3.3.1 | CRAN |
| [tidyr](https://cran.r-project.org/package=tidyr) | Reorganización de tablas | 1.3.2 | CRAN |
| [tidytext](https://cran.r-project.org/package=tidytext) | Minería de texto en formato tidy | 0.4.3 | CRAN |
| [tidyverse](https://cran.r-project.org/package=tidyverse) | Colección para ciencia de datos (incluye dplyr, ggplot2, readr...) | 2.0.0 | CRAN |
| [vegan](https://cran.r-project.org/package=vegan) | Distancias, nMDS y PERMANOVA | 2.7-8 | CRAN |
| [visNetwork](https://cran.r-project.org/package=visNetwork) | Redes interactivas | 2.1.4 | CRAN |
| [WikidataQueryServiceR](https://github.com/wikimedia/WikidataQueryServiceR) | Consultas a Wikidata | 1.0.0 | GitHub |
| [wordcloud](https://cran.r-project.org/package=wordcloud) | Nubes de palabras | 2.6 | CRAN |
| [wordcloud2](https://cran.r-project.org/package=wordcloud2) | Nubes de palabras interactivas | 0.2.1 | CRAN |
| [XML](https://cran.r-project.org/package=XML) | Lectura y escritura de XML | 3.99-0.25 | CRAN |
| [xml2](https://cran.r-project.org/package=xml2) | Lectura y navegación de XML | 1.6.0 | CRAN |
