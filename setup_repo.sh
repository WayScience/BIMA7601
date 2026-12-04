#!/usr/bin/env bash
set -euo pipefail

echo "Scaffolding BIMA7601 Quarto repository structure..."

mkdir -p lectures styles assets/shared scripts
mkdir -p exercises_and_assignments/assign-01-capstone-repo
mkdir -p exercises_and_assignments/assign-02-package
mkdir -p exercises_and_assignments/hands-on-bad-graph-contest
mkdir -p exercises_and_assignments/hands-on-rse
mkdir -p exercises_and_assignments/capstone-core3-audit

cat << 'EOF' > .gitignore
/.quarto/
/_site/
*_files/
*.html
*.pptx
*.pdf
.DS_Store
Thumbs.db
.vscode/
.Rproj.user/
*.Rhistory
*.RData
__pycache__/
*.pyc
.venv/
venv/
renv/library/
EOF

cat << 'EOF' > _quarto.yml
project:
  type: default
  render:
    - "lectures/*.qmd"

format:
  revealjs:
    theme: [simple, styles/bima7601.scss]
    slide-number: true
    transition: fade
    chalkboard: false
    code-fold: false
    code-overflow: wrap
    fig-align: center
    footer: "BIMA7601: Computational Foundations | Spring 2027"
EOF

cat << 'EOF' > styles/bima7601.scss
/*-- scss:defaults --*/
$body-bg: #ffffff;
$body-color: #1f2937;
$link-color: #0f4c81;
$presentation-heading-color: #0b2545;
$presentation-font-size-root: 34px;
$code-block-font-size: 0.72em;

/*-- scss:rules --*/
.reveal h1, .reveal h2 {
  font-weight: 700;
  letter-spacing: -0.01em;
}

.reveal .subtitle {
  color: #4b5563;
  font-size: 0.8em;
}

.reveal ul, .reveal ol {
  line-height: 1.38;
}

.reveal .footer {
  font-size: 0.45em;
  color: #6b7280;
}
EOF

cat << 'EOF' > scripts/render_all.sh
#!/usr/bin/env bash
set -euo pipefail

FORMAT="${1:-revealjs}"
echo "Rendering all BIMA7601 lectures to format: ${FORMAT}..."

for qmd in lectures/*.qmd; do
  echo " -> Rendering ${qmd}"
  quarto render "${qmd}" --to "${FORMAT}"
done

echo "Done!"
EOF
chmod +x scripts/render_all.sh

cat << 'EOF' > README.md
# BIMA7601: Computational Foundations — Algorithms, Systems, & Reproducible Science

Course materials for **BIMA7601** (Spring 2027), University of Colorado Anschutz Medical Campus.

- **Term:** January 26 – May 13, 2027 (No class March 16 & 18 — Spring Break)
- **Schedule:** Tuesdays & Thursdays, 9:30 – 11:00 AM
- **Location:** Research 1 North (P18) – P18-1004
- **Course Director:** Gregory Way, PhD

## Rendering Slides Locally

```bash
quarto render lectures/01_course-framing-capstone.qmd --to revealjs
quarto render lectures/01_course-framing-capstone.qmd --to pptx
```
EOF

python3 - << 'PYEOF'
from pathlib import Path

sessions = [
    ("01", "course-framing-capstone", "2027-01-26", "Module 1: Reproducible practice fundamentals", "Course framing + capstone introduction", "Gregory Way / Jim Costello", "Course overview and the reproducibility motivation, then GitHub", "Lecture"),
    ("02", "version-control", "2027-01-28", "Module 1: Reproducible practice fundamentals", "Version control", "Gregory Way", "Principles and practice of version control, basics of git/GitHub, computational biologist mindset", "Lecture/Hands-on"),
    ("03", "environments", "2027-02-02", "Module 1: Reproducible practice fundamentals", "Environments", "Gregory Way", "Conda, UV, Docker, DEs", "Lecture/Hands-on"),
    ("04", "reproducible-project-setup", "2027-02-04", "Module 1: Reproducible practice fundamentals", "Setting up a reproducible project", "Gregory Way", "Assignment: Setting up your capstone project as a reproducible project structure from scratch on GitHub by hand.", "Hands-on"),
    ("05", "data-wrangling", "2027-02-09", "Module 1: Reproducible practice fundamentals", "Data wrangling", "Gregory Way", "Data scientist mindset, best practices, tidy data, tidyverse/pandas, data wrangling for machine learning", "Lecture/Hands-on"),
    ("06", "data-visualization", "2027-02-11", "Module 1: Reproducible practice fundamentals", "Data visualization", "Gregory Way", "Principles of data visualization, grammar of graphics, mindset and story telling, interactive data visualizations, shiny", "Lecture/Hands-on"),
    ("07", "bad-graph-contest", "2027-02-16", "Module 1: Reproducible practice fundamentals", "Hands-on: Bad graph contest", "Gregory Way", "Compete with your peers for bad graph bragging rights!", "Flipped classroom"),
    ("08", "algorithmic-thinking", "2027-02-18", "Module 2: Algorithms", "Algorithmic thinking", "Fuyong Xing", "Algorithm complexity, correctness, and tradeoffs", "Lecture"),
    ("09", "algorithms-for-biomedicine", "2027-02-23", "Module 2: Algorithms", "Algorithms for biomedicine", "Fuyong Xing", "Named methods (e.g., k-means): data structures and core update rule", "Lecture"),
    ("10", "algorithm-in-focus-1", "2027-02-25", "Module 2: Algorithms", "Algorithm in focus I", "Guest", "Walkthrough of algorithm, including implementation and application", "Lecture"),
    ("11", "algorithm-in-focus-2", "2027-03-02", "Module 2: Algorithms", "Algorithm in focus II", "Guest", "Walkthrough of algorithm, including implementation and application", "Lecture"),
    ("12", "student-selected-algorithms", "2027-03-04", "Module 2: Algorithms", "Presentations: Student-selected algorithms", "Gregory Way / Fuyong Xing", "Full by-hand build of student-selected methods", "Flipped classroom"),
    ("13", "responsible-data-management-1", "2027-03-09", "Module 3: Biomedical data standards & regulatory context", "Responsible data management I", "Charlotte Russel (SOM IT)", "Intro lecture: data use agreements, de-identification, access control", "Lecture"),
    ("14", "responsible-data-management-2", "2027-03-11", "Module 3: Biomedical data standards & regulatory context", "Responsible data management II", "Michelle Edelmann (CCPM)", "More technical lecture: data use agreements, de-identification, access control", "Lecture"),
    ("15", "fair-metadata-file-formats", "2027-03-23", "Module 3: Biomedical data standards & regulatory context", "FAIR, metadata, file formats", "Gregory Way", "What does it mean to have FAIR data? What are metadata standards? Why are file formats important?", "Lecture/Hands-on"),
    ("16", "categories-of-biomedical-data", "2027-03-25", "Module 3: Biomedical data standards & regulatory context", "Presentations: Categories of biomedical data", "Gregory Way", "Omics and molecular data, genetic and genomic data, protected health information: generation, structure, provenance, access", "Flipped classroom"),
    ("17", "workflows-and-orchestration", "2027-03-30", "Module 4: Reproducible workflows & deployment", "Workflows and orchestration", "Gregory Way", "Workflow orchestration tools, and when a project needs one", "Lecture/Hands-on"),
    ("18", "software-development", "2027-04-01", "Module 4: Reproducible workflows & deployment", "Software development", "Gregory Way", "Philosophy of packaging software, creating, testing, and maintaining software", "Lecture/Hands-on"),
    ("19", "capstone-check-in", "2027-04-06", "Module 4: Reproducible workflows & deployment", "Capstone check-in and in-class work time", "Gregory Way / Jim Costello", "How is the capstone going? Time in class to work and discuss with TAs/Instructors", "Hands-on"),
    ("20", "interesting-software-packages", "2027-04-08", "Module 4: Reproducible workflows & deployment", "Presentations: Interesting software packages!", "Gregory Way", "Research and present on interesting software packages", "Flipped classroom"),
    ("21", "cicd-for-research-pipelines", "2027-04-13", "Module 4: Reproducible workflows & deployment", "CI/CD for research pipelines", "Gregory Way", "What CI/CD is and why it matters for a research pipeline (not just production software)", "Lecture/Hands-on"),
    ("22", "developing-r-python-package", "2027-04-15", "Module 4: Reproducible workflows & deployment", "Developing an R or Python package", "Gregory Way", "Assignment: Developing an R or Python package", "Hands-on"),
    ("23", "software-gardening", "2027-04-20", "Module 5: Computing intuition", "Software gardening", "Dave Bunten", "Writing sustainable software that stands the test of time", "Lecture"),
    ("24", "computing-environments", "2027-04-22", "Module 5: Computing intuition", "Computing environments (e.g., cloud, hpc)", "Faisal Alquaddoomi", "When each is the right choice, and what changes the answer", "Lecture"),
    ("25", "mlops", "2027-04-27", "Module 5: Computing intuition", "MLOps", "Faisal Alquaddoomi", "MLOps practice at research scale, not enterprise scale", "Lecture"),
    ("26", "professional-software-development", "2027-04-29", "Module 5: Computing intuition", "Hands-on: Professional software development", "Faisal and Dave", "What it means to be a research software engineer", "Lecture/Hands-on"),
    ("27", "recap-reproducibility-standards", "2027-05-04", "Module 6: Summary", "A recap of reproducibility standards", "Gregory Way", "Documentation, tests, version history, environment specification", "Lecture"),
    ("28", "documentation-and-code-review", "2027-05-06", "Module 6: Summary", "Documentation and Code review", "Gregory Way", "On the importance of documentation and code review in the AI era", "Lecture/Hands-on"),
    ("29", "ai-and-software-dev", "2027-05-11", "Module 6: Summary", "Artificial intelligence and software dev", "Gregory Way", "Paired programming with AI under the course's AI/ML use principles", "Lecture/Hands-on"),
    ("30", "capstone-presentation", "2027-05-13", "Module 6: Summary", "Capstone presentation (shared with Core 3)", "Jim Costello / Core Directors", "Shared Core 3/Core 4 capstone: the same project pipeline that meets Core 4's reproducibility standard here is the one Core 3 students evaluate and audit", "Shared capstone"),
]

for num, slug, date, module, title, faculty, content, fmt in sessions:
    asset_dir = Path(f"assets/lectures/s{num}-{slug}")
    asset_dir.mkdir(parents=True, exist_ok=True)
    (asset_dir / ".gitkeep").touch()

    qmd_path = Path(f"lectures/{num}_{slug}.qmd")
    qmd_text = f"""---
title: "{title}"
subtitle: "BIMA7601 | {module}"
author: "{faculty}"
date: "{date}"
---

## Session Overview

- **Module:** {module}
- **Format:** {fmt}
- **Focus:** {content}

::: {{.notes}}
Session {num} ({date}) — {title}. Format: {fmt}.
:::

## Learning Objectives

- Objective 1
- Objective 2
- Objective 3

::: {{.notes}}
Add session-specific learning objectives aligned with BIMA7601 course outcomes.
:::

## Core Concepts

- Key concept 1
- Key concept 2

::: {{.notes}}
Port and adapt content from CPBS7601 materials here.
:::
"""
    qmd_path.write_text(qmd_text, encoding="utf-8")

print(f"Created {len(sessions)} session .qmd files and asset directories.")
PYEOF

echo "Repository scaffold complete!"
