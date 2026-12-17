// CV Ariana Bardauil · versión moderna, una página, apta para lectura automática (ATS / IA)
// Compilar: quarto typst compile --font-path fonts cv_es.typ
// Para cambiar de color, modificá solo "acento" (y "suave", una versión clara del mismo color).

#let acento = rgb("#0F6E6E")   // verde petróleo
#let suave  = rgb("#E3F1F0")
#let gris   = rgb("#5F6368")

#set document(title: "CV Ariana Bardauil", author: "Ariana Bardauil",
  keywords: ("Analista de datos", "R", "Shiny", "SQL", "Python", "Quarto", "salud", "docencia universitaria"))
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
    #text(size: 10.5pt, weight: "medium")[Analista de Datos Sr. · Datos de salud · Docente universitaria]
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
Politóloga y analista de datos con seis años de experiencia en el Estado, hoy especializada en datos de salud: procesamiento de la historia clínica electrónica con R y SQL para producir información útil para la gestión. Docente universitaria de análisis de datos y NLP en la UBA, la UFLO y la UNLaM, y organizadora de R en Buenos Aires.

#seccion("Experiencia laboral")
#puesto[Analista de Datos Sr.][Ministerio de Salud, GCBA (GOGIES, DGSISAN)][2023 – actualidad]
- Pipelines de datos en R y SQL para identificar pacientes y prestaciones en la historia clínica electrónica, integrando datos estructurados y texto libre.
- Modelado de datos y aseguramiento de calidad del data warehouse, junto al equipo de ingeniería de datos.
- Liderazgo de la automatización del recupero de gastos del sistema público de salud (SUMAR y obras sociales).
- Tableros e indicadores en Shiny y Quarto para seguimiento sanitario, epidemiológico y de la historia clínica electrónica.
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
- Responsable del Índice de Transparencia Activa: datos e informes con R y R Markdown, gráficos en Flourish.
- Programa de Archivos y Gestión Documental: informes sobre acceso a la información y protección de datos personales en archivos históricos, y políticas de gestión documental para organismos del Estado.
#publis[Evaluación de la metodología del Índice de Transparencia Activa (#link("https://www.argentina.gob.ar/sites/default/files/1er_informe_gestion_abr_2023_2.pdf")[1°], #link("https://www.argentina.gob.ar/sites/default/files/aaip_-_segundo_informe_del_proceso_de_evaluacion_del_indice_de_transparencia_activa.pdf")[2°] y #link("https://www.argentina.gob.ar/sites/default/files/evaluacion_del_ita_3deg_informe_1.pdf")[3° informe]) · #link("https://www.argentina.gob.ar/sites/default/files/guia_federal_de_transparencia.pdf")[Guía Federal de Transparencia Activa]]

#puesto[Asesora en políticas de empleo][Subsecretaría de Empleo Público, Jefatura de Gabinete][2020 – 2022]
- Relevamientos en áreas de RRHH y dotación de personal, con informes cuantitativos y cualitativos.

#seccion("Docencia universitaria")
#puesto[Docente de posgrado][Facultad de Ciencias Sociales, Universidad de Buenos Aires][2025 – actualidad]
- Analítica de datos y NLP, Programa en Estrategias Computacionales para la Investigación Social.
#puesto[Profesora Adjunta][Taller de Investigación IV (Text Mining), Lic. en Sociología, UFLO][2025 – actualidad]
#puesto[Jefa de Trabajos Prácticos][Demografía Social, Lic. en Ciencia Política, UNLaM][2024 – actualidad]
#puesto[Tutora y tutora adjunta][Curso de Análisis de Datos en R, Coderhouse][2023 – 2024]

#seccion("Investigación, proyectos y comunidad")
- *Investigadora en análisis cuantitativo, UNLaM* (2020 – actualidad): proyectos sobre fecundidad masculina, programas sociales y estructura del Estado. #text(fill: gris, size: 8.3pt)[_Publicaciones:_ #link("https://revista.estadisticaciudad.gob.ar/ojs/index.php/poblacionba/article/view/272")[Fecundidad masculina] (Población de Buenos Aires, 2026) · #link("https://repositoriocyt.unlam.edu.ar/handle/123456789/1506")[Cambios y continuidades en el Ministerio de Desarrollo Social] (cap. de libro, 2023)]
- *R en Buenos Aires* (2024 – actualidad): equipo organizador: talleres, charlas y clubes de lectura.
- *Dicen los medios* (2021 – actualidad): data mining de medios digitales. Apps en Shiny: #link("https://dicenlosmedios.shinyapps.io/shiny-dlm/")[Dicen los medios] y #link("https://ariana-bard.shinyapps.io/seguridad-en-medios-digitales/")[Seguridad en medios]. Ponencias en SAAP 2021 y 2023.
- *Núcleo de Innovación Social* (2024 – actualidad): coordinadora del espacio, que impulsa proyectos con organizaciones. Para la Cámara Argentina del Libro: informes de producción editorial con datos de ISBN, encuestas de panel a editoriales y librerías, e informes individuales automatizados con R, Quarto y Typst.

#seccion("Formación")
#grid(columns: (1fr, auto), row-gutter: 0.45em,
  [*Maestría en Generación y Análisis de Información Estadística*, UNTREF. Tesis entregada.], text(fill: gris)[Cohorte 2021],
  [*Especialización en Teledetección y SIG*, UNLu. Materias aprobadas, trabajo final en curso.], text(fill: gris)[Cohorte 2024],
  [*Licenciatura en Ciencia Política* y *Tecnicatura en Gestión Pública*, UNLaM.], text(fill: gris)[2016 – 2021],
)
#v(-0.2em)
*Diplomaturas (2023):* Ciencias Sociales Computacionales (UNAB) · Archivística (UNTREF) · Gobierno Abierto (UNR)

#seccion("Herramientas e idiomas")
*Programación:* R (tidyverse, Shiny, R Markdown, Quarto), Python, SQL · *Versiones:* Git, GitLab, GitHub \
*Otras:* Looker Studio, SurveyMonkey, Canva, MS Office, Google Workspace \
*Gestión de proyectos:* Trello, OpenProject · *Idiomas:* español nativo, inglés intermedio-avanzado (B2)
