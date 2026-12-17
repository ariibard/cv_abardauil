// CV Ariana Bardauil · versión moderna, una página, apta para lectura automática (ATS / IA)
// Compilar: quarto typst compile --font-path fonts cv_es_organismos.typ
// Versión para organismos internacionales, consultoras e investigación aplicada
// Para cambiar de color, modificá solo "acento" (y "suave", una versión clara del mismo color).

#let acento = rgb("#0F6E6E")   // verde petróleo
#let suave  = rgb("#E3F1F0")
#let gris   = rgb("#5F6368")

#set document(title: "CV Ariana Bardauil", author: "Ariana Bardauil",
  keywords: ("Analista de datos", "Políticas públicas", "Sistemas de información en salud", "Indicadores", "Encuestas", "Evaluación", "Transparencia", "R", "SQL", "Python"))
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
    #text(size: 10.5pt, weight: "medium")[Analista de Datos Sr. · Información estadística y políticas públicas]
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
Politóloga y analista de datos con seis años de experiencia en el sector público (salud, transparencia y empleo público). Experiencia en sistemas de información sanitaria, indicadores, diseño y análisis de encuestas y evaluación de metodologías, con R, SQL y Python. Posgrado en generación y análisis de información estadística.

#seccion("Experiencia laboral")
#puesto[Analista de Datos Sr.][Ministerio de Salud, Gobierno de la Ciudad de Buenos Aires][2023 – actualidad]
- Tableros e indicadores en Shiny y Quarto para seguimiento sanitario y epidemiológico.
- Pipelines de datos en R y SQL para identificar pacientes y prestaciones en la historia clínica electrónica, integrando datos estructurados y texto libre.
- Liderazgo de la automatización del recupero de gastos del sistema público de salud (SUMAR y obras sociales).
- Gobernanza de datos sensibles: protocolos de protección de datos y proyecto de anonimización con NLP.
#publis[
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/19873")[Automatización del recupero de gastos] (JAIIO 2025) ·
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/19544")[Uso de datos sanitarios sensibles en áreas de gestión] (JAIIO 2025) ·
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/19903")[Detección de autolesiones en registros electrónicos] (JAIIO 2025) ·
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/17770")[Protección de datos personales en productos sanitarios] (JAIIO 2024) ·
  #link("https://ariibard.github.io/r_medicine_sumar_2025/#/title-slide")[Optimización del recupero de gastos en salud pública con R] (R/Medicine 2025)
]

#puesto[Analista Especializada en Datos][Agencia de Acceso a la Información Pública][2022 – 2023]
- Responsable del Índice de Transparencia Activa de los organismos nacionales: datos e informes con R y R Markdown, gráficos en Flourish y Metabase.
- Evaluación de la metodología del Índice y estudios de percepción de responsables de acceso a la información y de organizaciones de la sociedad civil.
- Programa de Archivos y Gestión Documental: informes sobre acceso a la información y protección de datos personales, y políticas de gestión documental.
#publis[Evaluación de la metodología del Índice de Transparencia Activa (#link("https://www.argentina.gob.ar/sites/default/files/1er_informe_gestion_abr_2023_2.pdf")[1°], #link("https://www.argentina.gob.ar/sites/default/files/aaip_-_segundo_informe_del_proceso_de_evaluacion_del_indice_de_transparencia_activa.pdf")[2°] y #link("https://www.argentina.gob.ar/sites/default/files/evaluacion_del_ita_3deg_informe_1.pdf")[3° informe]) · #link("https://www.argentina.gob.ar/sites/default/files/guia_federal_de_transparencia.pdf")[Guía Federal de Transparencia Activa]]

#puesto[Asesora en políticas de empleo][Subsecretaría de Empleo Público, Jefatura de Gabinete][2020 – 2022]
- Relevamientos de RRHH y dotación de personal en la administración pública nacional, con informes.

#seccion("Investigación")
#puesto[Investigadora en análisis cuantitativo][Universidad Nacional de La Matanza][2020 – actualidad]
- _Paternidad y fecundidad masculina: indicadores para el diseño de políticas públicas_ (2026 – actualidad).
- _La trama territorial de programas sociales en el conurbano bonaerense (2015-2023)_ (2023 – 2025).
- _Transformaciones en la estructura de la administración pública nacional_ (2020 – 2022).
#publis[#link("https://revista.estadisticaciudad.gob.ar/ojs/index.php/poblacionba/article/view/272")[Fecundidad masculina: aproximaciones y contribuciones para un campo en construcción] (Población de Buenos Aires, 2026) · #link("https://repositoriocyt.unlam.edu.ar/handle/123456789/1506")[Cambios y continuidades en el Ministerio de Desarrollo Social de la Nación] (capítulo de libro, 2023)]

#seccion("Docencia universitaria")
#puesto[Docente de posgrado][Analítica de datos y NLP, Facultad de Ciencias Sociales, UBA][2025 – actualidad]
#puesto[Profesora Adjunta][Taller de Investigación IV (Text Mining), Lic. en Sociología, UFLO][2025 – actualidad]
#puesto[Jefa de Trabajos Prácticos][Demografía Social, Lic. en Ciencia Política, UNLaM][2024 – actualidad]
#puesto[Tutora y tutora adjunta][Curso de Análisis de Datos en R, Coderhouse][2023 – 2024]

#seccion("Proyectos")
- *Núcleo de Innovación Social* (2024 – actualidad): coordinadora del espacio, que impulsa proyectos con organizaciones. Para la Cámara Argentina del Libro: diseño y análisis de encuestas de panel a editoriales y librerías, informes de producción editorial con datos de ISBN e informes individuales automatizados.
- *Dicen los medios* (2021 – actualidad): minería de texto aplicada al análisis de medios digitales. Apps en Shiny: #link("https://dicenlosmedios.shinyapps.io/shiny-dlm/")[Dicen los medios] y #link("https://ariana-bard.shinyapps.io/seguridad-en-medios-digitales/")[Seguridad en medios]. Ponencias en SAAP (2021, 2023) y Jornadas de Sociología UBA (2023).

#seccion("Formación")
#grid(columns: (1fr, auto), row-gutter: 0.45em,
  [*Maestría en Generación y Análisis de Información Estadística*, UNTREF. Tesis entregada.], text(fill: gris)[Cohorte 2021],
  [*Especialización en Teledetección y SIG*, UNLu. Materias aprobadas, trabajo final en curso.], text(fill: gris)[Cohorte 2024],
  [*Licenciatura en Ciencia Política* y *Tecnicatura en Gestión Pública*, UNLaM.], text(fill: gris)[2016 – 2021],
)
#v(-0.2em)
*Diplomaturas (2023):* Ciencias Sociales Computacionales (UNAB) · Archivística (UNTREF) · Gobierno Abierto (UNR)

#seccion("Herramientas e idiomas")
*Herramientas:* R (tidyverse, Shiny, Quarto), Python, SQL, Git · *Idiomas:* español nativo, inglés B2
