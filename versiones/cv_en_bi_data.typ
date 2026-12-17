// CV Ariana Bardauil · English version, one page, ATS / AI friendly
// Compile: quarto typst compile --font-path fonts cv_en_bi_data.typ
// Version for BI and data science teams in companies
// To change the color, edit "acento" (and "suave", a light tint of the same color).

#let acento = rgb("#0F6E6E")   // teal
#let suave  = rgb("#E3F1F0")
#let gris   = rgb("#5F6368")

#set document(title: "CV Ariana Bardauil", author: "Ariana Bardauil",
  keywords: ("Data Analyst", "Business Intelligence", "Data Science", "SQL", "R", "Python", "Data warehouse", "Data modeling", "Data quality", "Dashboards", "Automation"))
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
    #text(size: 10.5pt, weight: "medium")[Senior Data Analyst · SQL, R and Data Visualization]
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
Data analyst with six years of experience working with large volumes of operational and administrative data. Hands-on experience building SQL and R data pipelines, data modeling for the data warehouse alongside data engineering teams, data quality control, and dashboards and automated reports for management teams. Led process automation projects. University lecturer in data analysis and NLP.

#seccion("Skills")
*Data:* SQL, R (tidyverse, dbplyr), Python · *Visualization:* Shiny, Quarto, Looker Studio, Metabase, Flourish \
*Automated reporting:* R Markdown, Quarto, Typst · *Version control:* Git, GitLab, GitHub \
*Project management:* Trello, OpenProject · *Other:* SurveyMonkey, Canva, MS Office, Google Workspace

#seccion("Experience")
#puesto[Senior Data Analyst][Ministry of Health, Buenos Aires City Government][2023 – present]
- Data modeling and data quality assurance for the data warehouse, with the data engineering team.
- Built R and SQL data pipelines over multiple sources (clinical records, lab results, hospital admissions and administrative data), integrating structured data and free text.
- Developed dashboards and KPIs in Shiny and Quarto for health and epidemiological management.
- Led the automation of health cost recovery for the public health system (SUMAR program and health insurers).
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
- Ran the Active Transparency Index: data processing and automated reports in R and R Markdown, visualizations in Flourish and Metabase.

#puesto[Employment Policy Advisor][Public Employment Office, Cabinet of Ministers][2020 – 2022]
- Ran HR and workforce staffing surveys across national agencies and wrote the reports.

#seccion("Projects")
- *Social Innovation Hub (NIS)* (2024 – present): coordinator of a hub that drives projects with organizations. For the Argentine Book Chamber: publishing-sector reports from ISBN data, panel surveys of publishers and bookstores, and automated individual reports with R, Quarto and Typst.
- *Dicen los medios* (2021 – present): processing and analysis of large volumes of digital news. Shiny apps: #link("https://dicenlosmedios.shinyapps.io/shiny-dlm/")[Dicen los medios] and #link("https://ariana-bard.shinyapps.io/seguridad-en-medios-digitales/")[Seguridad en medios].
- *R en Buenos Aires* (2024 – present): part of the organizing team of the community: workshops, talks and book clubs.

#seccion("University teaching")
#puesto[Graduate Lecturer][Data Analytics and NLP, University of Buenos Aires][2025 – present]
#puesto[Associate Professor][Research Workshop IV (Text Mining), UFLO][2025 – present]
#puesto[Teaching Assistant Lead][Social Demography, UNLaM][2024 – present]

#seccion("Education")
#grid(columns: (1fr, auto), row-gutter: 0.45em,
  [*M.Sc. in Statistical Information Generation and Analysis*, UNTREF. Thesis submitted.], text(fill: gris)[2021 cohort],
  [*Postgraduate Specialization in Remote Sensing and GIS*, UNLu. Final project in progress.], text(fill: gris)[2024 cohort],
  [*B.A. in Political Science* and *Associate Degree in Public Management*, UNLaM.], text(fill: gris)[2016 – 2021],
  [*Diploma in Computational Social Sciences*, UNAB.], text(fill: gris)[2023],
)

#seccion("Languages")
Spanish (native) · English (upper-intermediate, B2)
