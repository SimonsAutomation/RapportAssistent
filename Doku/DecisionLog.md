# Decision Log - RapportAssistent

Functional and technical decisions of RapportAssistent with the reason. Check this file before a question is
discussed again. How the software works today is described in `Doku/ProjectDocumentation.md`.

Rules:

- Newest date block on top, newest entry on top within a block.
- IDs are continuous (D-001, D-002, ...) and never reused. Code comments and ToDo points refer to the ID only.
- Entries are never rewritten. A changed decision gets a new ID; the old entry gets the status
  `Superseded by D-xxx` (only the status line is changed) and later moves to `DecisionLog_Archive.md`.
- Proposals turned down on purpose get the status `Rejected`.
- **Write the conclusion, not the discussion:** at most about 10 lines per entry. No test status
  (-> `TestCatalog.md`), no open actions (-> `ToDo.md`, reference by number).

## Table of contents

1. [Index](#1-index)
2. [Decisions](#2-decisions)

---

## 1. Index

All IDs, also the archived ones.

| Topic | Decisions | Archived (`DecisionLog_Archive.md`) |
|---|---|---|
| Platform | D-001, D-002, D-038, D-039 | - |
| KI exchange | D-003, D-004, D-012 (superseded by D-013), D-013 (superseded by D-022), D-016, D-019 (superseded by D-027), D-020, D-022, D-025 (superseded by D-028), D-027 (superseded by D-036), D-028, D-029, D-033 (superseded by D-043), D-036 (superseded by D-043), D-043, D-044 | - |
| Anonymization scope | D-005, D-006 (superseded by D-023), D-014 (superseded by D-021), D-018, D-021, D-023 | - |
| User interface | D-007, D-010 (superseded by D-024), D-011, D-024, D-026, D-031, D-032, D-035, D-037, D-040, D-042, D-046 | - |
| Report structure | D-008 (superseded by D-041), D-015 (superseded by D-034), D-034 (superseded by D-041), D-041 | - |
| Output | D-009 (superseded by D-041), D-041, D-045 | - |
| Terms | D-017, D-037 | - |
| Release | D-030 | - |

## 2. Decisions

### 20261116

#### D-046 Exact private data replaced on paste without asking
- **Status:** Active
- **Topic:** User interface
- **Question:** What happens with private data in text pasted (or dropped) into Notizen or the Rapport?
- **Decision:** Exact matches (full name, a name word of 4 or more letters, object; same rules as the recognition, D-007) in the pasted text are replaced by data chips at once, without the hit menu. Similar words and plates not in the private data stay marked for a decision by the user. Texts marked "Kein Privatdatum" are not replaced. A message names the number of replaced places. Typed text is not changed automatically.
- **Reason:** Requested by the user 20261116: pasted reports contain many names; the confirmation for each exact match is unnecessary work.
- **Rejected alternatives:** Replace also similar words (risk of wrong replacement); replace also while typing (moves the text under the caret)
- **References:** D-007, D-032, D-041

#### D-045 Automatic heading numbers
- **Status:** Active
- **Topic:** Output
- **Question:** How do the headings 1 - 3 of the Rapport get their chapter numbers (1, 1.1, 1.1.1)?
- **Decision:** The program numbers the headings automatically; the number is not part of the text. Editor: CSS counters before each heading (display only). Copy to Word ([⧉], Ctrl+C, Ctrl+X, drag): number as text before the heading text; a copied part keeps the numbers of the whole Rapport. A missing level shows 0 (heading 3 directly after heading 1: `1.0.1`). KI export without numbers; rule 6 tells the KI not to number headings. Converted files of V 01.00.08 get the heading title without number.
- **Reason:** Requested by the user 20261116; options chosen by the user (KI export without numbers as the simpler way, missing level visible, numbers as text in Word). No old files exist (program not yet released).
- **Rejected alternatives:** Numbers sent to the KI and removed again on import (more parsing); missing level skipped (`1.1` instead of `1.0.1`, hides the missing level); Word list numbering (not reliable in pasted HTML)
- **References:** D-041, D-043

#### D-044 Rapportart with its own KI instruction
- **Status:** Active
- **Topic:** KI exchange
- **Question:** How does the KI get instructions that depend on the kind of report (Unfall, Einbruch, Schadenmeldung, ...)?
- **Decision:** Selection list "Rapportart" beside the heading "Rapport". Each Rapportart has a name and a KI instruction; the user edits, adds and deletes them in a panel ([✎]). The list is stored in the settings (like the general KI instruction); the report stores only the name of the chosen Rapportart (`rapportType`, matched without case). "Kopieren mit Anweisungen" adds `RAPPORTART: <Name>` and its instruction after the general KI instruction; "Nur Rapport kopieren" does not. Default list Unfall, Einbruch, Schadenmeldung with a short instruction, only when the settings contain no list. Deleting a Rapportart sets the open report to none; other reports keep the name (shown "(nicht vorhanden)", exported without instruction).
- **Reason:** Requested by the user 20261116 ("like a skill"). The name in the report file keeps the file usable with the settings of another browser profile.
- **Rejected alternatives:** Instructions stored in the report file (must be entered again for every report); one fixed list in the program (not editable)
- **References:** D-016, D-029, D-043

#### D-043 KI exchange with formatting markup and the complete Rapport
- **Status:** Active
- **Topic:** KI exchange
- **Question:** How do the formats of the Rapport get through the KI, and what does the KI return?
- **Decision:** Blocks `=== [NOTIZEN] ===`, `=== [RAPPORT] ===`, `=== [HINWEISE] ===`. The Rapport is sent as text with markup: `#`/`##`/`###` heading, `- ` and `1. ` lists, `**fett**`, `*kursiv*`, `<u>unterstrichen</u>`; characters that would be read as markup are escaped with `\`; empty lines are not sent. The KI always returns the complete Rapport (rules 4 - 8, ProjectDocumentation 2.4); the import replaces the Rapport field. Import also accepts usual Markdown variants (`* ` list, `2)`, `<b>`, `<em>`, code fences, empty lines). "Nur Rapport kopieren" sends only the changed fields (NOTIZEN, RAPPORT), as in D-036. A marker without brackets is recognised by the block name.
- **Reason:** Options chosen by the user 20261116 (markup in the text, complete Rapport). Chat KIs know this Markdown subset. A complete answer needs no matching of chapter headings.
- **Rejected alternatives:** Formats not sent to the KI (lost after every import); KI returns only changed chapters (depends on the headings in the Word text)
- **References:** D-028, D-029, D-033, D-036, D-041

#### D-042 Height of Notizen and Rapport adjustable
- **Status:** Active
- **Topic:** User interface
- **Question:** How does the user get more room for the notes or the Rapport?
- **Decision:** Both fields have a fixed start height (Notizen 200 px, Rapport 480 px), scroll inside and can be made higher or lower with the handle at the bottom right. The height is not saved; after a reload the start height applies.
- **Reason:** Requested by the user 20261116. Not saving the height avoids a further storage entry.
- **Rejected alternatives:** Field grows with the text (page gets long, KI area far below)
- **References:** D-024

#### D-041 One formatted Rapport field instead of the chapter fields
- **Status:** Active
- **Topic:** Report structure, output
- **Question:** How does the program work with the Rapport, which is written in Word?
- **Decision:** One field "Rapport" directly below "Notizen"; the fields per chapter are removed. The user pastes from Word, and the ⧉ button copies the Rapport back as HTML plus plain text. Kept formats: bold, italic, underline, headings 1 - 3, bulleted and numbered lists. Not kept: size, font, colour, spacing, tables (text kept), images. On paste, hidden text, Word comments and Word list bullets are left out. Format bar and Ctrl+B/I/U set formats in the content model (Chrome's `formatBlock` fails on lines with data chips). Paragraphs are copied with class `MsoNormal`. Files of V 01.00.08 and older: chapters become headings and paragraphs.
- **Reason:** Key user feedback 20261116: the Rapport is written in Word and text goes back and forth between Word, the program and the KI. Format set chosen by the user 20261116: the KI cannot keep sizes or colours reliably, and fixed sizes and fonts would override the styles of the Word template.
- **Rejected alternatives:** Keep all Word formats; keep the chapter fields; plain text only
- **References:** D-007, D-008, D-009, D-034, D-043

### 20261114

#### D-040 Info button about the clipboard cloud sync
- **Status:** Active
- **Topic:** User interface, data protection
- **Question:** How does the user learn that the clipboard sync of Windows must be off?
- **Decision:** Button "Info" in the header opens a dialog: the program copies over the clipboard; with "Auf allen Geräten synchronisieren" on, copied text goes to Microsoft; path to switch it off. The program cannot read the Windows setting, so the dialog is only opened by the button.
- **Reason:** Decided by the user 20261114.
- **Rejected alternatives:** -
- **References:** D-003, D-009

#### D-039 Start in the app mode with an own profile
- **Status:** Active
- **Topic:** Platform, data protection
- **Question:** How is the program kept away from extensions, sync and the browser account of the normal profile?
- **Decision:** Start script `RapportAssistent_Start.cmd` next to the HTML file. The user selects Edge or Chrome (menu, or parameter `edge` / `chrome`). It starts the browser with `--app`, an own profile folder per browser (`%LOCALAPPDATA%\RapportAssistent\Edge` or `\Chrome`), `--disable-extensions`, `--disable-sync`, `--no-first-run`. No installation, no admin rights. Opening the HTML file directly still works. Settings and auto save are per profile, so they are separate for Edge, Chrome and the normal browser profile.
- **Reason:** Decided by the user 20261114. An own program with WebView2 / Electron would need an EXE (rejected in D-001); Inkognito loses the auto save.
- **Rejected alternatives:** Inkognito / InPrivate window; own EXE with WebView2; other browser (Firefox, Brave)
- **References:** D-001, D-002, D-038

#### D-038 Browser spell check off
- **Status:** Active
- **Topic:** Platform, data protection
- **Question:** May the browser check the spelling in the fields of the program?
- **Decision:** No. `spellcheck="false"` on the whole page and on every input field. The KI corrects the spelling (2.4).
- **Reason:** The enhanced spell check of Chrome (Google) and the Microsoft Editor of Edge send the typed text to the provider. The notes and chapters contain the report before the anonymization. Decided by the user 20261114.
- **Rejected alternatives:** Spell check on, user switches off the enhanced spell check in the browser settings (depends on every PC)
- **References:** D-002

#### D-037 Term "Löschen" instead of "Clear" and "Leeren"
- **Status:** Active
- **Topic:** User interface, terms
- **Question:** Which term do the buttons that clear the report or the notes use?
- **Decision:** "Löschen" for both: header button (report, notes, private data, KI fields) and the button in the head of "Notizen" (notes only). The header button has a tooltip that names what is cleared. Internal names (`btnClear`, `clearReport()`, `clearNotes()`) stay. Glossary in ProjectStandards 7.
- **Reason:** Decided by the user 20261114.
- **Rejected alternatives:** Clear (D-026), Leeren (D-035)
- **References:** D-026, D-035

#### D-036 Short export and KI answer with changed chapters only
- **Status:** Superseded by D-043
- **Topic:** KI exchange
- **Question:** What do "Nur Rapport kopieren" and the KI answer contain?
- **Decision:** "Nur Rapport kopieren" sends only the fields (notes, chapters) whose anonymized text differs from what the KI knows: the text of the last copy, replaced by the KI answer at the import. Without an import all fields; nothing changed: message, nothing copied. Chapters not taken over because of an error are sent again. Rule 6: the KI returns only the chapters it changed, each with the whole text, so that the import replaces the field completely; a missing chapter means unchanged (no warning). "Kopieren mit Anweisungen" still sends all fields.
- **Reason:** Requested by the user 20261114: shorter messages in a continued chat, KI answer without unchanged chapters. Comparison of the anonymized text and keeping the last copy proposed by Claude (changes of the private data alone do not count; edits between copy and import are not lost).
- **Rejected alternatives:** Compare with the state at the import only (edits between copy and import would never be sent); KI returns all chapters (old rule 6)
- **References:** D-027, D-029, D-033

#### D-035 Clear notes and KI answer field for the next input
- **Status:** Active
- **Topic:** User interface
- **Question:** How does the user get empty fields for the next input without "Löschen" of the whole report?
- **Decision:** Button "Löschen" (D-037) in the head of "Notizen" clears only the notes, after a confirmation (no undo in the prototype, D-030). "Übernehmen" clears the field "Anonymisierter Rapport von KI" as soon as chapter markers were found, also when single chapters were not taken over (the messages stay under the field). When the field is empty or has no marker, the text stays so that it can be corrected.
- **Reason:** Requested by the user 20261114: fields ready for the next input.
- **Rejected alternatives:** Clear the KI answer field only when the import had no error (text would stay after any warning and has to be cleared by hand)
- **References:** D-026, D-030

#### D-034 Main chapters and chapters with sub chapters without input field
- **Status:** Superseded by D-041
- **Topic:** Report structure
- **Question:** Do the main chapters (1, 2, 3) and the chapters with sub chapters (1.2, 2.2) get an input field?
- **Decision:** No. They are headings only: not exported as a block, not saved in the report file. Export rule 4 lists them as outline, so that the KI knows to which heading a chapter belongs. A heading marker in the KI answer is ignored; text below it is not taken over (warning). All other chapters keep their input field; none is mandatory.
- **Reason:** Requested by the user 20261114 (main chapters, then 1.2 and 2.2). Without the outline the KI would see e.g. two chapters "Fahrzeuge" without context.
- **Rejected alternatives:** Headings as text lines in the RAPPORT block (would be read as text on import)
- **References:** D-008, D-015, D-033

#### D-033 Markers without number tolerated on import
- **Status:** Superseded by D-043
- **Topic:** KI exchange
- **Question:** What happens when the KI answer has a marker without number, e.g. `=== Personen ===` instead of `=== [1.2.1] Personen ===`?
- **Decision:** The import recognises such a line by the number or the chapter title; a title that occurs twice resolves to the next such chapter after the last recognised one. Info note per chapter. Lines with an unknown title stay text. Rule 4 of the export asks explicitly for the number in brackets also for sub chapters.
- **Reason:** Gemini returned sub chapter markers without number in a test 20261114; the text of 1.2.1 - 1.2.3 ended up in 1.2. Option chosen by the user 20261114.
- **Rejected alternatives:** Only a stricter rule 4 (text still lands in the wrong chapter); strict import with error (manual correction of every answer)
- **References:** D-022, D-028

#### D-032 Details of the prototype implementation
- **Status:** Active (to be confirmed by the user, ToDo #16)
- **Topic:** User interface
- **Question:** Which details not defined in ProjectDocumentation are used in the prototype V 01.00.00?
- **Decision:** "Kein Privatdatum" applies to the marked text everywhere in the report and is saved in the report file. A deleted entry stays in the file as deleted, so that its text is still found by the export check. Unknown plates are marked but do not block the export (only private data and similar words do, ProjectDocumentation 4.5). The plate pattern needs capital letters. "Original wiederherstellen" returns to the text before the last import. Field descriptions are exported on one line. Ctrl+Z / Ctrl+Y are blocked in the chapter fields while undo / redo is missing. "Öffnen" replaces the current report without confirmation (auto save keeps the last state only until the next change). Spelling of the hint texts of `RapportStruktur.md` corrected in the user interface.
- **Reason:** Proposed by Claude during the implementation 20261114 (ToDo #7); the native browser undo would bring the fields out of step with the state.
- **Rejected alternatives:** "Kein Privatdatum" per single place; unknown plates block the export
- **References:** D-007, D-030, ToDo #14, ToDo #16

#### D-031 Values for recognition, undo and saving
- **Status:** Active
- **Topic:** User interface
- **Question:** Which values are used for the similar-word check, the plate pattern, the undo history and saving from `file://`?
- **Decision:** Similar word: edit distance <= 1 for words of 4 - 7 letters, <= 2 for longer words; words below 4 letters are not checked. Swiss plate: 2 letters (canton), optional space, 1 - 6 digits. Undo: 100 steps; a new step after each word or after a pause of 1 s. "Speichern": File System Access API; if it is not available, download of the file.
- **Reason:** Proposed by Claude, confirmed by the user 20261114 as start values; the recognition values are checked with real-like examples (ToDo #5).
- **Rejected alternatives:** -
- **References:** D-007, D-011, D-026, ToDo #5, ToDo #12

#### D-030 Prototype for key user validation
- **Status:** Active
- **Topic:** Release
- **Question:** What is built first, to validate the concept with the key user before more is invested?
- **Decision:** A prototype as V 01.00.00. It stays a prototype until the user confirms the release. Included: private data, notes, chapter fields with data chips, suggestions, similar-word and plate recognition, live anonymized field with both copy buttons and the export check, KI import with placeholder checks and "Hinweise der KI", "Original wiederherstellen", copy per chapter, auto save, Öffnen / Speichern / Speichern unter / Clear, field descriptions and general KI instruction. Left out: undo / redo, settings export / import. Simplified: "Änderungen anzeigen" shows old and new text without marking the differences.
- **Reason:** Decided by the user 20261114; the scope was proposed by Claude. Undo / redo with data chips is the largest single part and not needed to judge the concept.
- **Rejected alternatives:** Full V 01.00.00 according to ProjectDocumentation chapter 4 before the key user test
- **References:** D-011, D-031, ToDo #7, ToDo #14, ToDo #15

#### D-029 Fixed technical rules and default general KI instruction
- **Status:** Active; rule 6 superseded by D-036; rules 4 - 8 superseded by D-043
- **Topic:** KI exchange
- **Question:** What do the fixed technical rules say, and what is the default text of the general KI instruction?
- **Decision:** Text as in ProjectDocumentation 2.4. Pronouns only when the gender is clear from the text, else repeat the placeholder. No lists unless already in the text or asked for in the general KI instruction or a field description. Default instruction without tense and point of view. Block headings without `===`. Field descriptions in one block before the report.
- **Reason:** Decided by the user 20261114 (pronouns, lists, tense and point of view left to the user). Headings without `===` so that the import does not read them as chapters (proposed by Claude).
- **Rejected alternatives:** No pronouns at all; plain dash lists allowed; tense and point of view in the default text; field descriptions under each chapter marker
- **References:** D-016, D-022, D-023, D-028, ToDo #13

#### D-028 Unassigned notes under HINWEISE
- **Status:** Active
- **Topic:** KI exchange
- **Question:** Where does the KI put notes it cannot assign to a chapter?
- **Decision:** Under `=== [HINWEISE] ===`, shown in "Hinweise der KI". The KI does not return the notes block. Otherwise as D-025: notes are exported anonymized, the KI distributes them, the import does not change the notes field.
- **Reason:** The import ignores a notes block (ProjectDocumentation 4.6), so notes there would not reach the user. Decided by the user 20261114.
- **Rejected alternatives:** Unassigned notes in the returned notes block (D-025)
- **References:** D-025, D-029

#### D-027 Short export without legend
- **Status:** Superseded by D-036
- **Topic:** KI exchange
- **Question:** What do the two copy buttons of the field "Anonymisierter Rapport für KI" copy?
- **Decision:** "Kopieren mit Anweisungen": fixed technical rules, general KI instruction, field descriptions, anonymized notes and chapters. "Nur Rapport kopieren": one line "Es gelten die Regeln der ersten Nachricht.", anonymized notes and chapters. No legend (D-022).
- **Reason:** Decided by the user 20261113 (two buttons); legend not needed any more since 20261114 (D-022, D-023).
- **Rejected alternatives:** Legend in the short export (D-019)
- **References:** D-019, D-022

#### D-026 Header buttons
- **Status:** Active
- **Topic:** User interface
- **Question:** Which buttons are in the header?
- **Decision:** Öffnen, Speichern, Speichern unter, Vor (redo), Zurück (undo), Clear (button text "Löschen" since 20261114, D-037). "Speichern" writes into the opened file (File System Access API of Chrome / Edge); without an opened file it works like "Speichern unter". "Clear" replaces "Neu".
- **Reason:** Defined by the user in `RapportStruktur.md` 20261114.
- **Rejected alternatives:** Neu; download only
- **References:** ToDo #12

#### D-025 Notes go to the KI
- **Status:** Superseded by D-028
- **Topic:** KI exchange
- **Question:** What happens with the field "Notizen"?
- **Decision:** Free draft field for the user. Exported anonymized to the KI; the KI distributes the content to the chapters and lists what it could not assign under the notes block. The notes field itself is not changed by the import.
- **Reason:** Decided by the user 20261114.
- **Rejected alternatives:** Notes for the user only
- **References:** D-027

#### D-024 Page layout from RapportStruktur.md
- **Status:** Active
- **Topic:** User interface
- **Question:** How is the page arranged?
- **Decision:** One page, one column, in the order of `RapportStruktur.md`: header, Privatdaten, Notizen, KI (general KI instruction, "Anonymisierter Rapport für KI", "Anonymisierter Rapport von KI", KI notes), chapters from "Ausgangslage". No dialogs for export and import.
- **Reason:** Defined by the user in `RapportStruktur.md` 20261114.
- **Rejected alternatives:** Two columns with dialogs (D-010)
- **References:** D-010

#### D-023 No gender, no legend
- **Status:** Active
- **Topic:** Anonymization scope
- **Question:** Does the KI get additional attributes of a person?
- **Decision:** No. The user enters one role per person; the KI takes everything else from the text.
- **Reason:** Decided by the user 20261114.
- **Rejected alternatives:** Optional gender in a legend (D-006)
- **References:** D-006

#### D-022 Placeholder format with role and object
- **Status:** Active
- **Topic:** KI exchange
- **Question:** How are private data shown in the text sent to the KI?
- **Decision:** Person: `[[<Rolle> <n>]]`, e.g. `[[Beschuldigter 1]]`, `[[Geschädigter 2]]`, `[[Auskunftsperson 1]]`. Object of a person: `[[Objekt <B|G|A><n>]]`, e.g. `[[Objekt B1]]` belongs to Beschuldigter 1. Object without person: `[[Objekt P<n>]]`. The scheme is explained once in the fixed technical rules. Chapter markers as before.
- **Reason:** Defined by the user 20261114.
- **Rejected alternatives:** `[[Lenker1]]`, `[[Kennzeichen1]]` (D-013)
- **References:** D-013, D-021

#### D-021 Roles and objects
- **Status:** Active
- **Topic:** Anonymization scope
- **Question:** Which roles and fields does the private data entry have?
- **Decision:** Roles Beschuldigter, Geschädigter, Auskunftsperson, each with name field and an optional object field (e.g. plate) on the same line. [+] adds another person of the same role. Separate list "Objekt P" for objects without person. No role "Lenker"; "Objekt" replaces "Fahrzeug" (an object can be a vehicle or another item).
- **Reason:** Defined by the user 20261114 (police terminology).
- **Rejected alternatives:** Vehicle with driver (D-014); free role list
- **References:** D-014, D-018

### 20261113 (3)

### 20261113 (3)

#### D-020 Placeholder numbers stay fixed within a report
- **Status:** Active
- **Topic:** KI exchange
- **Question:** What happens to the placeholder numbers when a person is added, deleted or its role changes?
- **Decision:** The number per role is assigned once, when the person gets the role, and is never reused within the report. Example: Lenker1 is deleted -> the other Lenker stays Lenker2.
- **Reason:** In a continued KI chat (D-019) a shifted number would point the KI to the wrong person. Proposed by Claude 20261113.
- **Rejected alternatives:** Numbering in order at each export
- **References:** D-013, D-019

#### D-019 Two export buttons: with instructions and report only
- **Status:** Superseded by D-027
- **Topic:** KI exchange
- **Question:** How is a report sent again in a continued KI chat?
- **Decision:** Button "Für KI kopieren (mit Anweisungen)" copies everything (D-016, 4.4). Button "Nur Rapport kopieren" copies the placeholder legend and the anonymized chapters only, with one line that the rules of the earlier message still apply.
- **Reason:** Decided by the user 20261113, so that the instructions are not sent again in a continued chat. The legend stays in the short form because persons can be added between two exports (proposed by Claude).
- **Rejected alternatives:** One export button only
- **References:** D-016, D-020

#### D-018 One role per person
- **Status:** Active
- **Topic:** Anonymization scope
- **Question:** Can a person have several roles (e.g. Lenker and Beschuldigter)?
- **Decision:** One role per person for now. Further roles of a person are written in the text.
- **Reason:** Decided by the user 20261113.
- **Rejected alternatives:** Several roles per person
- **References:** D-013

### 20261113 (2)

#### D-017 Term "Privatdaten"
- **Status:** Active
- **Topic:** Terms
- **Question:** Which term names the data that are anonymized?
- **Decision:** "Privatdaten" (EN: private data), not "Stammdaten".
- **Reason:** Decided by the user 20261113; fits better for this program.
- **Rejected alternatives:** Stammdaten, Personendaten
- **References:** ProjectStandards 7

#### D-016 General KI instruction
- **Status:** Active
- **Topic:** KI exchange
- **Question:** How does the KI learn what is expected in general (e.g. not all chapters must be filled)?
- **Decision:** An additional field "Allgemeine KI-Anweisung" on top of the chapters, independent of the report, stored with the field descriptions. The export contains the fixed technical rules of the program (placeholders, markers) plus this text.
- **Reason:** Requested by the user 20261113. The technical rules are fixed so that the import cannot be broken by an edited instruction (proposed by Claude).
- **Rejected alternatives:** Fully editable instruction including the technical rules
- **References:** ToDo #3

#### D-015 All chapters have an input field, none is mandatory
- **Status:** Superseded by D-034
- **Topic:** Report structure
- **Question:** Which headings of the structure get an input field?
- **Decision:** Every heading of `RapportStruktur.md`, including main headings and headings with sub chapters. No field is mandatory.
- **Reason:** Decided by the user 20261113.
- **Rejected alternatives:** Only the lowest chapter level
- **References:** D-008

#### D-014 Vehicle = plate + driver
- **Status:** Superseded by D-021
- **Topic:** Anonymization scope
- **Question:** Which fields does a vehicle have?
- **Decision:** Two fields: plate (anonymized) and driver (link to a person with role "Lenker/in"). The placeholder legend tells the KI which driver belongs to which vehicle.
- **Reason:** Decided by the user 20261113.
- **Rejected alternatives:** Plate only; brand / colour (not anonymized, D-005)
- **References:** D-005, D-013

#### D-013 Placeholder with role
- **Status:** Superseded by D-022
- **Topic:** KI exchange
- **Question:** How are private data shown in the text sent to the KI?
- **Decision:** Person: role + number per role, e.g. `[[Lenker1]]`, `[[Beschuldigter1]]`, `[[Auskunftsperson2]]`. Vehicle: `[[Kennzeichen<n>]]`. Gender in the legend. Chapters marked with `=== [<chapter number>] <title> ===`. The role list is editable.
- **Reason:** The user wants the role visible in the placeholder (20261113). Double brackets are kept unchanged by chat KIs. Format proposed by Claude.
- **Rejected alternatives:** `[[P1]]` without role (D-012)
- **References:** ToDo #10, ToDo #11

### 20261113

#### D-012 Placeholder format
- **Status:** Superseded by D-013
- **Topic:** KI exchange
- **Question:** How are master data shown in the text sent to the KI?
- **Decision:** `[[P<n>]]` for persons, `[[F<n>]]` for vehicles. Chapters are marked with `=== [<chapter number>] <title> ===`.
- **Reason:** Double brackets do not occur in normal text and are kept unchanged by chat KIs; the markers allow the answer to be split back into the chapters. Proposed by Claude.
- **Rejected alternatives:** `[[P1.Name]]` (only one field per type, D-005); `{P1}`, `<P1>` (more often changed by KIs or Markdown)
- **References:** ToDo #3

#### D-011 Undo and redo for every change on the page
- **Status:** Active
- **Topic:** User interface
- **Question:** What does "vor / zurück" mean?
- **Decision:** Undo / redo like in Word (Ctrl+Z / Ctrl+Y) over all changes: text, data chips, master data, KI import. The KI import is one undo step; in addition each chapter can be reset to its text before the import.
- **Reason:** Decided by the user 20261113; mainly needed to reject KI changes.
- **Rejected alternatives:** Browser-native undo only (does not cover data chips, master data and the KI import)
- **References:** D-007

#### D-010 One page without tabs
- **Status:** Superseded by D-024
- **Topic:** User interface
- **Question:** Steps as tabs or everything on one page?
- **Decision:** One page: master data on the left, all chapters on the right, toolbar on top. KI import and field description open as dialogs.
- **Reason:** Decided by the user 20261113.
- **Rejected alternatives:** Tabs per work step
- **References:** -

#### D-009 Copy to the official tool per chapter as plain text
- **Status:** Superseded by D-041
- **Topic:** Output
- **Question:** How does the report get into the official tool?
- **Decision:** One copy button per chapter. Plain text, de-anonymized, without any formatting or highlighting of master data. No automation in the first version.
- **Reason:** Decided by the user 20261113; the official tool takes the chapters one by one.
- **Rejected alternatives:** Whole report as one text; Word output; automatic transfer
- **References:** -

#### D-008 Universal report structure from RapportStruktur.md
- **Status:** Superseded by D-041
- **Topic:** Report structure
- **Question:** One or several report types?
- **Decision:** One universal structure, taken from `Doku/RapportStruktur.md`. The structure is kept as a data table so that more types can be added later.
- **Reason:** Decided by the user 20261113.
- **Rejected alternatives:** -
- **References:** ToDo #6

#### D-007 Data chips for master data in the text
- **Status:** Active
- **Topic:** User interface
- **Question:** How are master data stored in the report text?
- **Decision:** An accepted suggestion is stored as a data chip linked to the master data entry. Before the export the plain text is also searched for master data and similar words; a hit blocks the export until the user resolves it.
- **Reason:** Exact anonymization without search and replace; spelling mistakes cannot reach the KI. Proposed by Claude 20261113, user confirmation open (ToDo #1).
- **Rejected alternatives:** Plain text with search and replace only
- **References:** ToDo #1

#### D-006 Gender of a person may be sent to the KI
- **Status:** Superseded by D-023
- **Topic:** Anonymization scope
- **Question:** Which person attributes may go to the KI?
- **Decision:** Optional gender per person, shown in the placeholder legend. Role, age and similar are not master data; they stay in the text as written.
- **Reason:** Decided by the user 20261113; needed for correct pronouns.
- **Rejected alternatives:** -
- **References:** D-005

#### D-005 Only full name and plate are anonymized
- **Status:** Active
- **Topic:** Anonymization scope
- **Question:** Which data are anonymized?
- **Decision:** Person: full name as one field (first name and family name not separated). Vehicle: plate. Place, date, time, vehicle brand and colour are not anonymized. Addresses, birth dates and similar do not occur in the report.
- **Reason:** Decided by the user 20261113; only data contained in `RapportStruktur.md`.
- **Rejected alternatives:** Separate first name / family name; address, phone, AHV number, place
- **References:** ToDo #2

#### D-004 KI freely selectable
- **Status:** Active
- **Topic:** KI exchange
- **Question:** Which KI is used?
- **Decision:** No specific KI. The exported text is plain text that works in any chat KI.
- **Reason:** Decided by the user 20261113.
- **Rejected alternatives:** Optimisation for one KI
- **References:** D-003

#### D-003 KI exchange over the clipboard only
- **Status:** Active
- **Topic:** KI exchange
- **Question:** Direct connection to a KI or copy and paste?
- **Decision:** Copy and paste by the user. No API connection.
- **Reason:** Decided by the user 20261113; a direct connection is not possible at the moment.
- **Rejected alternatives:** API connection
- **References:** D-002

#### D-002 No network access
- **Status:** Active
- **Topic:** Platform
- **Question:** How is it ensured that no data leave the computer?
- **Decision:** Content-Security-Policy `default-src 'none'` with inline script and style only; no external resources.
- **Reason:** Personal data must never leave the computer in plain text. Proposed by Claude.
- **Rejected alternatives:** -
- **References:** T-001

#### D-001 Single HTML file, no installation
- **Status:** Active
- **Topic:** Platform
- **Question:** Which technology runs on every PC without installation and admin rights?
- **Decision:** One HTML file with inline CSS and JavaScript, opened in Chrome or Edge. No build step.
- **Reason:** Decided by the user 20261113; Chrome and Edge are available. EXE files are often blocked on government PCs.
- **Rejected alternatives:** Portable EXE; local web server
- **References:** -
