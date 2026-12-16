# CV · Ariana Bardauil

[Español](#español) · [English](#english)

---

## Español

Mi CV escrito en [Typst](https://typst.app/), en español y en inglés: texto plano versionado con Git que se compila a un PDF de una página.

Está pensado para que lo lean tanto personas como sistemas automáticos de selección (ATS o IA). Por eso usa una sola columna, títulos de sección estándar y texto real, sin íconos ni gráficos que reemplacen información.

### Archivos

| Archivo | Qué es |
|---|---|
| `cv_es.typ` / `cv_es.pdf` | CV en español |
| `cv_en.typ` / `cv_en.pdf` | CV en inglés |

### Cómo compilar

Con Quarto (desde la versión 1.4 ya trae Typst):

```bash
quarto typst compile --font-path fonts cv_es.typ
quarto typst compile --font-path fonts cv_en.typ
```

Con Typst instalado: `typst compile --font-path fonts cv_es.typ`. Para que el PDF se actualice solo mientras editás, cambiá `compile` por `watch`. Sin instalar nada, podés subir el `.typ` a [typst.app](https://typst.app/).

La fuente es [Inter](https://github.com/rsms/inter) y viene incluida en la carpeta `fonts/` (licencia SIL Open Font License), así que no hace falta instalarla. Por eso se compila con `--font-path fonts`. Si se compila sin esa opción y Inter no está instalada, Typst usa Arial.

### Cómo personalizarlo

- **Contenido:** los ítems empiezan con `-`, `*texto*` va en negrita y `#link("url")[texto]` es un link.
- **Color:** cambiá `acento` y `suave` al principio del archivo.
- **Secciones:** `#seccion("Título")` abre una sección y `#puesto[Cargo][Institución][Fechas]` agrega un trabajo o un cargo docente.

Si cambiás algo en una versión, acordate de hacer lo mismo en la otra.

### Licencia

La plantilla (diseño, estilos y funciones de Typst) está bajo [licencia MIT](LICENSE). El contenido del CV (datos personales y trayectoria) no tiene licencia de reuso: si usás la plantilla, reemplazá los datos por los tuyos.

---

## English

My CV written in [Typst](https://typst.app/), in Spanish and English: plain text versioned with Git that compiles to a one-page PDF.

It is designed to be read by people and by applicant tracking systems (ATS or AI screening): one column, standard section headings and real text, with no icons or graphics standing in for information.

### Files

| File | What it is |
|---|---|
| `cv_es.typ` / `cv_es.pdf` | CV in Spanish |
| `cv_en.typ` / `cv_en.pdf` | CV in English |

### How to compile

With Quarto (version 1.4 or later includes Typst):

```bash
quarto typst compile --font-path fonts cv_es.typ
quarto typst compile --font-path fonts cv_en.typ
```

With Typst installed: `typst compile --font-path fonts cv_en.typ`. Use `watch` instead of `compile` to update the PDF as you edit. Without installing anything, upload the `.typ` file to [typst.app](https://typst.app/).

The font is [Inter](https://github.com/rsms/inter) and it ships in the `fonts/` folder (SIL Open Font License), so there is nothing to install. That is why the commands use `--font-path fonts`. Without that option, and with Inter not installed, Typst falls back to Arial.

### How to customize it

- **Content:** items start with `-`, `*text*` is bold and `#link("url")[text]` is a link.
- **Color:** change `acento` and `suave` at the top of the file.
- **Sections:** `#seccion("Title")` opens a section and `#puesto[Role][Institution][Dates]` adds a job or teaching position.

If you change one version, remember to update the other one too.

### License

The template (layout, styles and Typst functions) is under the [MIT License](LICENSE). The CV content (personal data and professional history) is not licensed for reuse: if you use the template, replace it with your own.

---

Portfolio: [ariibard.github.io](https://ariibard.github.io) · LinkedIn: [ariana-bardauil](https://www.linkedin.com/in/ariana-bardauil)
