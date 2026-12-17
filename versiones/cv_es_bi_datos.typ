// CV Ariana Bardauil · versión moderna, una página, apta para lectura automática (ATS / IA)
// Compilar: quarto typst compile --font-path fonts cv_es_bi_datos.typ
// Versión orientada a equipos de BI y ciencia de datos de empresas
// Para cambiar de color, modificá solo "acento" (y "suave", una versión clara del mismo color).

#let acento = rgb("#0F6E6E")   // verde petróleo
#let suave  = rgb("#E3F1F0")
#let gris   = rgb("#5F6368")

#set document(title: "CV Ariana Bardauil", author: "Ariana Bardauil",
  keywords: ("Analista de datos", "Business Intelligence", "Ciencia de datos", "SQL", "R", "Python", "Data warehouse", "Modelado de datos", "Calidad de datos", "Tableros", "Automatización"))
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
    #text(size: 10.5pt, weight: "medium")[Analista de Datos Sr. · SQL, R y visualización de datos]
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
Analista de datos con seis años de experiencia trabajando con datos operativos y administrativos de gran volumen. Experiencia en pipelines en SQL y R, modelado de datos para data warehouse junto a equipos de ingeniería, control de calidad de datos, tableros e informes automatizados para equipos de gestión. Liderazgo de proyectos de automatización de procesos. Docente universitaria de análisis de datos y NLP.

#seccion("Herramientas")
*Datos:* SQL, R (tidyverse, dbplyr), Python · *Visualización:* Shiny, Quarto, Looker Studio, Metabase, Flourish \
*Reportes automatizados:* R Markdown, Quarto, Typst · *Versionado:* Git, GitLab, GitHub \
*Gestión de proyectos:* Trello, OpenProject · *Otras:* SurveyMonkey, Canva, MS Office, Google Workspace

#seccion("Experiencia laboral")
#puesto[Analista de Datos Sr.][Ministerio de Salud, GCBA][2023 – actualidad]
- Modelado de datos y aseguramiento de calidad del data warehouse, junto al equipo de ingeniería de datos.
- Pipelines de datos en R y SQL sobre múltiples fuentes (registros clínicos, laboratorio, internaciones y datos administrativos), integrando datos estructurados y texto libre.
- Tableros e indicadores en Shiny y Quarto para el seguimiento de la gestión sanitaria y epidemiológica.
- Liderazgo de la automatización del recupero de gastos del sistema público de salud (SUMAR y obras sociales).
- Gobernanza de datos sensibles: protocolos de protección de datos y proyecto de anonimización con NLP.
#publis[
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/19873")[Automatización del recupero de gastos] (JAIIO 2025) ·
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/19544")[Uso de datos sanitarios sensibles en áreas de gestión] (JAIIO 2025) ·
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/19903")[Detección de autolesiones en registros electrónicos] (JAIIO 2025) ·
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/17770")[Protección de datos personales en productos sanitarios] (JAIIO 2024) ·
  #link("https://github.com/ariibard/presentacion_latinr_recupero_de_gastos/blob/main/77_Experiencias_en_el_uso_de_R.pdf")[R para la automatización de procedimientos administrativos] (LatinR 2024) ·
  #link("https://ariibard.github.io/r_medicine_sumar_2025/#/title-slide")[Optimización del recupero de gastos en salud pública con R] (R/Medicine 2025)
]

#puesto[Analista Especializada en Datos][Agencia de Acceso a la Información Pública][2022 – 2023]
- Responsable del Índice de Transparencia Activa: procesamiento de datos e informes automatizados con R y R Markdown, visualizaciones en Flourish y Metabase.

#puesto[Asesora en políticas de empleo][Subsecretaría de Empleo Público, Jefatura de Gabinete][2020 – 2022]
- Relevamientos en áreas de RRHH y dotación de personal, con informes cuantitativos y cualitativos.

#seccion("Proyectos")
- *Núcleo de Innovación Social* (2024 – actualidad): coordinadora del espacio, que impulsa proyectos con organizaciones. Para la Cámara Argentina del Libro: informes de producción editorial con datos de ISBN, encuestas de panel a editoriales y librerías, e informes individuales automatizados con R, Quarto y Typst.
- *Dicen los medios* (2021 – actualidad): procesamiento y análisis de grandes volúmenes de noticias digitales. Apps en Shiny: #link("https://dicenlosmedios.shinyapps.io/shiny-dlm/")[Dicen los medios] y #link("https://ariana-bard.shinyapps.io/seguridad-en-medios-digitales/")[Seguridad en medios].
- *R en Buenos Aires* (2024 – actualidad): equipo organizador de la comunidad: talleres, charlas y clubes de lectura.

#seccion("Docencia universitaria")
#puesto[Docente de posgrado][Analítica de datos y NLP, Facultad de Ciencias Sociales, UBA][2025 – actualidad]
#puesto[Profesora Adjunta][Taller de Investigación IV (Text Mining), UFLO][2025 – actualidad]
#puesto[Jefa de Trabajos Prácticos][Demografía Social, UNLaM][2024 – actualidad]

#seccion("Formación")
#grid(columns: (1fr, auto), row-gutter: 0.45em,
  [*Maestría en Generación y Análisis de Información Estadística*, UNTREF. Tesis entregada.], text(fill: gris)[Cohorte 2021],
  [*Especialización en Teledetección y SIG*, UNLu. Materias aprobadas, trabajo final en curso.], text(fill: gris)[Cohorte 2024],
  [*Licenciatura en Ciencia Política* y *Tecnicatura en Gestión Pública*, UNLaM.], text(fill: gris)[2016 – 2021],
  [*Diplomatura en Ciencias Sociales Computacionales*, UNAB.], text(fill: gris)[2023],
)

#seccion("Idiomas")
Español nativo · Inglés intermedio-avanzado (B2)
