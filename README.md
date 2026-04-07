# resume.cls

A minimal, single-file LaTeX class for typesetting clean, one-page resumes.

## Preview

<!-- TODO: replace the path below with your actual screenshot -->
![Resume Preview](assets/Screenshot_2026-04-08_034036.png)

## Quick Start

```bash
# 1. Clone the repo
git clone TODO.git
cd resume

# 2. Compile the example
pdflatex resume_example.tex
pdflatex resume_example.tex   # run twice for hyperlinks
```

Make sure you have a TeX distribution installed (e.g. [TeX Live](https://tug.org/texlive/) or [MiKTeX](https://miktex.org/)).

## Usage

Place `resume.cls` in the same directory as your `.tex` file, then:

```latex
\documentclass{resume}

\name{Your Name}
\contactinfo{\href{mailto:you@email.com}{you@email.com}}
\contactinfo{(123) 456-7890}
\contactinfo{\href{https://github.com/you}{github.com/you}}

\begin{document}

\begin{rSection}{Education}
  \begin{rSubsection}{University Name}{City, Country}{2018 -- 2022}{}
    \item B.S. in Computer Science
  \end{rSubsection}
\end{rSection}

\begin{rSection}{Experience}
  \begin{rSubsection}{Company}{Location}{Date Range}{Role}
    \item Did something impressive
  \end{rSubsection}
\end{rSection}

\end{document}
```

## Commands & Environments

### Header Commands

| Command | Description |
|---------|-------------|
| `\name{Full Name}` | Sets the name shown at the top of the resume. |
| `\contactinfo{item}` | Adds one contact entry (email, phone, URL, etc.). Call once per item; items are separated by a diamond (`◇`) automatically. |
| `\contactinfosep` | Redefine this to change the separator (default: `\quad$\diamond$\quad`). |

### Environments

**`rSection`** — A major section with an uppercase bold title and a horizontal rule.

```latex
\begin{rSection}{Section Title}
  ...
\end{rSection}
```

**`rSubsection`** — A subsection entry with up to four arguments:
 
```latex
\begin{rSubsection}{Title}{Organisation}{Location}{Date}
  \item Bullet point
\end{rSubsection}
```
 
| Argument | Typical Use | Formatting |
|----------|-------------|------------|
| `#1` | Role / degree / project name | **Bold** |
| `#2` | Organisation or link | Normal (omitted if empty) |
| `#3` | Location | *Italic*, right-aligned (omitted if empty) |
| `#4` | Date range | Normal, right-aligned (omitted if empty) |
 
Any argument can be left empty (`{}`) and will be silently skipped. For example, a project entry might only use `#1` and `#4`:
 
```latex
\begin{rSubsection}{ML Paper Reproduction}{}{}{2021}
  \item Reproduced "Attention Is All You Need" in PyTorch from scratch
\end{rSubsection}
```

### Spacing Knobs

Edit these values directly in `resume.cls` to adjust layout:

| Macro | Default | Controls |
|-------|---------|----------|
| `\namesize` | `\huge` | Font size of the name |
| `\nameskip` | `0.25em` | Vertical space below the name |
| `\sectionlineskip` | `0.5em` | Space between section title and rule |
| `\sectionskip` | `0.2em` | (Reserved) space around sections |
| `\subsectionskip` | `0.1em` | (Reserved) space around subsections |

## Customisation Tips

- **Change margins:**

```latex
\usepackage[left=0.75in, right=0.75in, top=0.5in, bottom=0.5in]{geometry}
```

- **Change link color:**

```latex
\hypersetup{urlcolor = teal}
```

- **Change bullet style inside `rSubsection`:**
Edit the `$\cdot$` in `resume.cls` to any symbol you prefer (e.g. `\textbullet`, `--`).

## File Structure

```
.
├── resume.cls            # The class file
├── example.tex           # Example resume source
├── example.pdf           # Compiled example
├── README.md             # This file
├── CHANGELOG.md          # Version history
├── LICENSE               # License file
└── .gitignore            # Git ignore rules
├── .latexmkrc            # latexmk config (output to build/)
├── assets/               # README assets
│   └── preview.png       # Screenshot of compiled resume
└── build/                # Compiled output (git-ignored)
    └── .gitkeep
```

## Requirements

- A TeX distribution with the following packages (all included in standard TeX Live / MiKTeX installations):
  `geometry`, `parskip`, `array`, `ifthen`, `xcolor`, `hyperref`

## License

This project is released under the [MIT License](LICENSE).
