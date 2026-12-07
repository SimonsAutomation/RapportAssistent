# Project Standards - RapportAssistent

Project-specific rules of RapportAssistent. They apply **in addition to** the AutomationS skills
(`automations-software-general` and the language-specific skills) and contain only deviations and
additions; skill rules are not repeated here. On a conflict this file wins for RapportAssistent.

RapportAssistent is a private project of the user. The AutomationS document system is used by
choice of the user.

Changes to this file only after the confirmation of the user (show current and new text).

## Table of contents

1. [Project](#1-project)
2. [Folder structure](#2-folder-structure)
3. [Architecture](#3-architecture)
4. [Data and interfaces](#4-data-and-interfaces)
5. [Version and history](#5-version-and-history)
6. [Documents](#6-documents)
7. [Project glossary](#7-project-glossary)
8. [Further project rules](#8-further-project-rules)

---

## 1. Project

| Item | Value |
|---|---|
| Project file / solution | `RapportAssistent.html` (single file) |
| Language, framework, version | HTML5, CSS, JavaScript (ES2020), no framework, no external libraries |
| Target / runtime | Current Chrome and Edge on Windows, opened as local file (`file://`) |
| Sub projects | - |

## 2. Folder structure

| Path | Content |
|---|---|
| `RapportAssistent.html` | The program (deliverable) |
| `RapportAssistent_Start.cmd` | Start script: app mode of Edge or Chrome with own profile (D-039); delivered with the HTML file |
| `CHANGELOG.md` | Version history |
| `Doku/` | Project documents (section 6) |

## 3. Architecture

- Everything in one HTML file: markup, `<style>`, `<script>`. No build step, no `npm` (D-001).
- No network access: Content-Security-Policy with `default-src 'none'`, inline script and style
  allowed only (D-002).
- The Rapport is one formatted field; its chapters are the headings of the Word text. The chapter
  table is only used to convert report files of V 01.00.08 and older (D-041).
- One central state object (private data, notes, Rapport, field descriptions); every change goes
  through one function that writes the undo history (D-011).

## 4. Data and interfaces

| Data | Format | Storage |
|---|---|---|
| Report incl. private data | JSON file `*.rapport.json`, saved / opened by the user | User file |
| Field descriptions, general KI instruction | JSON in `localStorage`; export / import as `RapportAssistent_Einstellungen.json` | Browser |
| Auto save of the current report | JSON in `localStorage` | Browser |
| KI exchange | Text with formatting markup over the clipboard (D-003, D-004, D-043) | - |
| Copy to Word | Rapport as HTML (allowed formats) and plain text over the clipboard (D-041) | - |

## 5. Version and history

| Item | Location |
|---|---|
| Version | Constant `APP_VERSION` in `RapportAssistent.html`, shown in the page header |
| Version format | `VV.xx.xx`, first version `01.00.00` (project folder `V01.xx.xx`) |
| History | `CHANGELOG.md` |

## 6. Documents

| Document | Content |
|---|---|
| `Doku/ProjectDocumentation.md` | How the software works today, per function |
| `Doku/DecisionLog.md` | Decisions with the reason (D-xxx) |
| `Doku/ToDo.md` | Open points |
| `Doku/TestCatalog.md` | Test cases and last results (T-xxx) |
| `Doku/ToDo_Archive.md` | Done ToDo points |
| `Doku/DecisionLog_Archive.md` | Superseded or old decisions (created when needed) |
| `Doku/RapportAssistent_V01.xx.xx_ReleaseNote.md` | Release note (German). File name uses the main version of the project folder, not the full version (decided by the user 20261113); one file per main version |
| `Doku/Konzept.md` | Concept for the operator (German), derived from `ProjectDocumentation.md` |
| `Doku/RapportStruktur.md` | Page template of the user: header, private data entry, notes, Rapport, KI area, chapters with hints; source of the page layout; the chapters are the outline of the Word report |

## 7. Project glossary

Terms that are missing in the AutomationS company glossary.

| Term DE | Term EN | Do not use | Decided |
|---|---|---|---|
| Rapport | report | Bericht | 20261113 SCS |
| Kapitel | chapter | Feld, Abschnitt, Onglet | 20261113 SCS |
| Privatdaten | private data | Stammdaten, Personendaten | 20261113 SCS |
| Rolle | role | Funktion, Typ | 20261113 SCS |
| Objekt | object | Fahrzeug (for the private data entry) | 20261114 SCS |
| Notizen | notes | Entwurf | 20261114 SCS |
| Zurück / Vor | undo / redo | Rückgängig / Wiederholen | 20261114 SCS |
| Löschen | clear (report, notes); delete (private data entry) | Clear, Leeren, Neu | 20261114 SCS |
| Platzhalter | placeholder | Token, Variable | 20261113 SCS |
| Daten-Chip | data chip | Token | 20261113 SCS |
| Feldbeschreibung | field description | Kapitelbeschreibung | 20261113 SCS |
| Allgemeine KI-Anweisung | general KI instruction | Prompt (in the user interface), Auftrag | 20261113 SCS |
| Rapportart | report type | Berichtstyp, Kategorie, Vorlage | 20261116 SCS |
| KI-Anweisung der Rapportart | KI instruction of the report type | Prompt, Vorprompt | 20261116 SCS |
| Anonymisieren / Ent-anonymisieren | anonymize / de-anonymize | Privatisieren | 20261113 SCS |
| Word | Word | Offizielles Tool, Fachanwendung | 20261116 SCS |

## 8. Further project rules

- User interface texts in German only (`ss` instead of `ß`).
- Test environment: Chrome and Edge, file opened from a local folder, user without admin rights.
- Test data: only invented names and plates, never real report data in the repository or in tests.
