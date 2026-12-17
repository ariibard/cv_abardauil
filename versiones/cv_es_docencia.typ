// CV Ariana Bardauil · versión moderna, una página, apta para lectura automática (ATS / IA)
// Compilar: quarto typst compile --font-path fonts cv_es_docencia.typ
// Versión para postulaciones docentes
// Para cambiar de color, modificá solo "acento" (y "suave", una versión clara del mismo color).

#let acento = rgb("#0F6E6E")   // verde petróleo
#let suave  = rgb("#E3F1F0")
#let gris   = rgb("#5F6368")

#set document(title: "CV Ariana Bardauil", author: "Ariana Bardauil",
  keywords: ("Docente universitaria", "Análisis de datos", "Minería de texto", "NLP", "R", "Python", "Quarto", "Ciencias sociales computacionales"))
#set page(paper: "a4", margin: (x: 1.45cm, top: 0.8cm, bottom: 0.7cm),
  background: place(top, rect(width: 100%, height: 3.35cm, fill: suave)))
#set text(font: ("Inter", "Arial", "Liberation Sans"), size: 9.3pt, lang: "es", fill: rgb("#1F2328"))
#set par(justify: false, leading: 0.5em)
#show link: it => text(fill: acento, it)
#set list(indent: 0.1em, body-indent: 0.45em, spacing: 0.34em, marker: text(fill: acento, size: 7pt, baseline: -0.5pt)[■])

#let seccion(titulo) = {
  v(0.38em)
  grid(columns: (auto, 1fr), column-gutter: 0.5em, align: horizon,
    box(fill: acento, width: 0.75em, height: 0.75em, radius: 1.5pt),
    text(size: 10.5pt, weight: "bold", fill: acento, tracking: 0.05em, upper(titulo)))
  v(0.05em)
}

#let puesto(cargo, lugar, fechas) = {
  v(0.2em)
  grid(columns: (1fr, auto), column-gutter: 1em,
    [#text(weight: "bold")[#cargo] #h(0.2em) #text(fill: gris)[|] #h(0.2em) #lugar],
    box(fill: suave, inset: (x: 0.45em, y: 0.2em), radius: 3pt, text(size: 8.3pt, fill: acento, weight: "medium")[#fechas]))
  v(-0.25em)
}

#let publis(cuerpo) = block(above: 0.4em, text(size: 8.3pt, fill: gris)[_Publicaciones:_ #cuerpo])

// ---------------- ENCABEZADO ----------------
#grid(columns: (1fr, auto), column-gutter: 1em, align: (left + horizon, right + horizon),
  [
    #text(size: 23pt, weight: "bold", fill: acento)[Ariana Bardauil] \
    #v(-0.6em)
    #text(size: 10.5pt, weight: "medium")[Docente universitaria · Análisis de datos, minería de texto y NLP]
  ],
  text(size: 8.5pt, fill: gris)[
    Buenos Aires, Argentina \
    +54 9 11 3051-1306 \
    #link("mailto:arianabardauil@gmail.com")[arianabardauil\@gmail.com] \
    #link("https://ariibard.github.io")[ariibard.github.io] · #link("https://github.com/ariibard")[github.com/ariibard] \
    #link("https://www.linkedin.com/in/ariana-bardauil")[linkedin.com/in/ariana-bardauil]
  ])
#v(0.45cm)

#seccion("Perfil")
Docente universitaria de análisis de datos, minería de texto y NLP en grado y posgrado, con experiencia en el diseño de cursos y materiales abiertos en R y Python. Seis años como analista de datos en el Estado, una experiencia que lleva a las clases casos y problemas reales. Organizadora de R en Buenos Aires: talleres, charlas y clubes de lectura.

#seccion("Docencia universitaria")
#puesto[Docente de posgrado][Facultad de Ciencias Sociales, Universidad de Buenos Aires][2025 – actualidad]
- Programa de Actualización en Estrategias Computacionales para la Investigación Social: Módulo II, Analítica de datos (2025), y Módulo IV, Introducción al procesamiento del lenguaje natural (2025 – 2026).
#puesto[Profesora Adjunta][Lic. en Sociología, Universidad de Flores (UFLO)][2025 – actualidad]
- Taller de Investigación IV (Text Mining). Diseño del programa y del libro del curso en R: #link("https://ariibard.github.io/uflo-text-mining/")[Minería de texto para la investigación social].
#puesto[Jefa de Trabajos Prácticos][Lic. en Ciencia Política, Universidad Nacional de La Matanza][2024 – actualidad]
- Demografía Social. Organización del taller #link("https://r-unlam.netlify.app/")[R para la demografía social, aplicado a la EPH] (2024).
#puesto[Tutora y tutora adjunta][Coderhouse][2023 – 2024]
- Curso de Análisis de Datos en R.

#seccion("Talleres y charlas")
- #link("https://ariibard.github.io/taller_arma_tu_cv_con_positron/")[Armá tu CV en Positron con Quarto y Typst], R en Buenos Aires (2026).
- #link("https://ariibard.github.io/R-enBA-webscrapping/")[R en acción: web scraping con \{rvest\}], Campus Party (2025).
- Club de lectura Mastering Shiny, R-Ladies Buenos Aires y R en Buenos Aires (2025): coordinación y capítulo #link("https://ariibard.github.io/renbuenosaires_shiny_book_club_5/#/user-feedback")[User Feedback].
- Meetups de R en Buenos Aires: Git (2025), funciones en R (2025), R, IA y comunidad (2026).
- Big data y medios digitales: cómo trabajar con millones de noticias, Dicen los medios (2024).
- #link("https://github.com/ariibard/R-para-Ciencias-Sociales")[R para cientistas sociales], taller para el proyecto de investigación sobre programas sociales, UNLaM (2023).

#seccion("Formación")
#grid(columns: (1fr, auto), row-gutter: 0.45em,
  [*Maestría en Generación y Análisis de Información Estadística*, UNTREF. Tesis entregada.], text(fill: gris)[Cohorte 2021],
  [*Especialización en Teledetección y SIG*, UNLu. Materias aprobadas, trabajo final en curso.], text(fill: gris)[Cohorte 2024],
  [*Licenciatura en Ciencia Política* y *Tecnicatura en Gestión Pública*, UNLaM.], text(fill: gris)[2016 – 2021],
)
#v(-0.2em)
*Diplomaturas (2023):* Ciencias Sociales Computacionales (UNAB) · Archivística (UNTREF) · Gobierno Abierto (UNR)

#seccion("Investigación y publicaciones")
- *Investigadora en análisis cuantitativo, UNLaM* (2020 – actualidad): proyectos sobre fecundidad masculina, programas sociales en el conurbano y estructura del Estado.
- Castilla, M. V. y Bardauil, A. (2026). #link("https://revista.estadisticaciudad.gob.ar/ojs/index.php/poblacionba/article/view/272")[Fecundidad masculina: aproximaciones y contribuciones para un campo en construcción]. _Población de Buenos Aires_, 22(34).
- Bardauil, A. y Mercado, G. (2023). #link("https://repositoriocyt.unlam.edu.ar/handle/123456789/1506")[Cambios y continuidades en el Ministerio de Desarrollo Social de la Nación (2015-2019)]. Capítulo de libro, UNLaM.
- Cuatro trabajos en las Jornadas Argentinas de Informática (JAIIO 2024 y 2025) sobre automatización, datos sanitarios sensibles y detección en historias clínicas. Presentaciones en #link("https://github.com/ariibard/presentacion_latinr_recupero_de_gastos")[LatinR 2024] y #link("https://ariibard.github.io/r_medicine_sumar_2025/#/title-slide")[R/Medicine 2025].
- Ponencias sobre discursos políticos y medios digitales con minería de texto: Congreso Nacional de Ciencia Política SAAP (2021 y 2023) y Jornadas de Sociología de la UBA (2023).

#seccion("Experiencia profesional")
#puesto[Analista de Datos Sr.][Ministerio de Salud, GCBA][2023 – actualidad]
- Pipelines de datos en R y SQL sobre la historia clínica electrónica, tableros en Shiny y Quarto, y liderazgo de la automatización del recupero de gastos.
#puesto[Analista Especializada en Datos][Agencia de Acceso a la Información Pública][2022 – 2023]
#puesto[Asesora en políticas de empleo][Subsecretaría de Empleo Público, Jefatura de Gabinete][2020 – 2022]

#seccion("Herramientas e idiomas")
*Programación:* R (tidyverse, Shiny, R Markdown, Quarto), Python, SQL · *Versiones:* Git, GitLab, GitHub \
*Otras:* Looker Studio, SurveyMonkey, Canva, Trello, OpenProject, MS Office, Google Workspace \
*Idiomas:* español nativo, inglés intermedio-avanzado (B2)
