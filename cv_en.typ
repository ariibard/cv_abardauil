// CV Ariana Bardauil · English version, one page, ATS / AI friendly
// Compile: quarto typst compile --font-path fonts cv_en.typ
// To change the color, edit "acento" (and "suave", a light tint of the same color).

#let acento = rgb("#0F6E6E")   // teal
#let suave  = rgb("#E3F1F0")
#let gris   = rgb("#5F6368")

#set document(title: "CV Ariana Bardauil", author: "Ariana Bardauil",
  keywords: ("Data Analyst", "R", "Shiny", "SQL", "Python", "Quarto", "public health", "university teaching"))
#set page(paper: "a4", margin: (x: 1.45cm, top: 0.8cm, bottom: 0.7cm),
  background: place(top, rect(width: 100%, height: 3.35cm, fill: suave)))
#set text(font: ("Inter", "Arial", "Liberation Sans"), size: 9.3pt, lang: "en", fill: rgb("#1F2328"))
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

#let publis(cuerpo) = block(above: 0.4em, text(size: 8.3pt, fill: gris)[_Publications:_ #cuerpo])

// ---------------- HEADER ----------------
#grid(columns: (1fr, auto), column-gutter: 1em, align: (left + horizon, right + horizon),
  [
    #text(size: 23pt, weight: "bold", fill: acento)[Ariana Bardauil] \
    #v(-0.6em)
    #text(size: 10.5pt, weight: "medium")[Senior Data Analyst · Health Data · University Lecturer]
  ],
  text(size: 8.5pt, fill: gris)[
    Buenos Aires, Argentina \
    +54 9 11 3051-1306 \
    #link("mailto:arianabardauil@gmail.com")[arianabardauil\@gmail.com] \
    #link("https://ariibard.github.io")[ariibard.github.io] · #link("https://github.com/ariibard")[github.com/ariibard] \
    #link("https://www.linkedin.com/in/ariana-bardauil")[linkedin.com/in/ariana-bardauil]
  ])
#v(0.45cm)

#seccion("Summary")
Political scientist and data analyst with six years of experience in the public sector, now focused on health data: processing electronic health records with R and SQL to produce useful information for health management. University lecturer in data analysis and NLP at three universities and organizer of R en Buenos Aires.

#seccion("Experience")
#puesto[Senior Data Analyst][Ministry of Health, Buenos Aires City Government][2023 – present]
- Built R and SQL data pipelines to identify patients and health services in electronic health records, integrating structured data and free text.
- Data modeling and data quality assurance for the data warehouse, with the data engineering team.
- Led the automation of health cost recovery for the public health system (SUMAR program and health insurers).
- Developed dashboards and KPIs in Shiny and Quarto for health, epidemiological and electronic health record monitoring.
- Sensitive data governance: personal data protection procedures and an NLP-based anonymization project.
#publis[
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/19873")[Automating health cost recovery] (JAIIO 2025) ·
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/19544")[Use of sensitive health data in management areas] (JAIIO 2025) ·
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/19903")[Detecting self-harm in electronic health records] (JAIIO 2025) ·
  #link("https://revistas.unlp.edu.ar/JAIIO/article/view/17770")[Personal data protection in health data products] (JAIIO 2024) ·
  #link("https://github.com/ariibard/presentacion_latinr_recupero_de_gastos/blob/main/77_Experiencias_en_el_uso_de_R.pdf")[Using R to automate administrative procedures] (LatinR 2024) ·
  #link("https://ariibard.github.io/r_medicine_sumar_2025/#/title-slide")[Optimizing public healthcare cost recovery with R] (R/Medicine 2025)
]

#puesto[Specialized Data Analyst][National Agency for Access to Public Information][2022 – 2023]
- Ran the Active Transparency Index: data and reports in R and R Markdown, charts in Flourish and Metabase.
- For the Archives and Records Management program, wrote reports on access to information and personal data protection in historical archives, and records management policies for public agencies.
#publis[Evaluation of the Active Transparency Index methodology (#link("https://www.argentina.gob.ar/sites/default/files/1er_informe_gestion_abr_2023_2.pdf")[1st], #link("https://www.argentina.gob.ar/sites/default/files/aaip_-_segundo_informe_del_proceso_de_evaluacion_del_indice_de_transparencia_activa.pdf")[2nd] and #link("https://www.argentina.gob.ar/sites/default/files/evaluacion_del_ita_3deg_informe_1.pdf")[3rd report]) · #link("https://www.argentina.gob.ar/sites/default/files/guia_federal_de_transparencia.pdf")[Federal Guide on Active Transparency]]

#puesto[Employment Policy Advisor][Public Employment Office, Cabinet of Ministers][2020 – 2022]
- Ran HR and workforce staffing surveys across national agencies and wrote the reports.

#seccion("University teaching")
#puesto[Graduate Lecturer][School of Social Sciences, University of Buenos Aires][2025 – present]
- Teach the Data Analytics and Introduction to Natural Language Processing (NLP) modules of the graduate program in Computational Strategies for Social Research.
#puesto[Associate Professor][Research Workshop IV (Text Mining), B.A. in Sociology, UFLO][2025 – present]
#puesto[Teaching Assistant Lead][Social Demography, B.A. in Political Science, UNLaM][2024 – present]
#puesto[Tutor][Data Analysis with R course, Coderhouse][2023 – 2024]

#seccion("Research, projects and community")
- *Quantitative researcher, UNLaM* (2020 – present): projects on male fertility, social programs and state structure. #text(fill: gris, size: 8.3pt)[_Publications:_ #link("https://revista.estadisticaciudad.gob.ar/ojs/index.php/poblacionba/article/view/272")[Male fertility] (Población de Buenos Aires, 2026) · #link("https://repositoriocyt.unlam.edu.ar/handle/123456789/1506")[Changes and continuities in the Ministry of Social Development] (book chapter, 2023)]
- *R en Buenos Aires* (2024 – present): part of the organizing team: workshops, talks and book clubs.
- *Dicen los medios* (2021 – present): data mining of digital news media. Shiny apps: #link("https://dicenlosmedios.shinyapps.io/shiny-dlm/")[Dicen los medios] and #link("https://ariana-bard.shinyapps.io/seguridad-en-medios-digitales/")[Seguridad en medios]. Papers presented at SAAP 2021 and 2023.
- *Social Innovation Hub (NIS)* (2024 – present): coordinator of a hub that drives projects with organizations. For the Argentine Book Chamber: publishing-sector reports from ISBN data, panel surveys of publishers and bookstores, and automated individual reports with R, Quarto and Typst.

#seccion("Education")
#grid(columns: (1fr, auto), row-gutter: 0.45em,
  [*M.Sc. in Statistical Information Generation and Analysis*, UNTREF. Thesis submitted.], text(fill: gris)[2021 cohort],
  [*Postgraduate Specialization in Remote Sensing and GIS*, UNLu. Final project in progress.], text(fill: gris)[2024 cohort],
  [*B.A. in Political Science* and *Associate Degree in Public Management*, UNLaM.], text(fill: gris)[2016 – 2021],
)
#v(-0.2em)
*Diplomas (2023):* Computational Social Sciences (UNAB) · Archives (UNTREF) · Open Government (UNR)

#seccion("Skills and languages")
*Programming:* R (tidyverse, Shiny, R Markdown, Quarto), Python, SQL · *Version control:* Git, GitLab, GitHub \
*Other:* Looker Studio, SurveyMonkey, Canva, MS Office, Google Workspace \
*Project management:* Trello, OpenProject · *Languages:* Spanish (native), English (upper-intermediate, B2)
