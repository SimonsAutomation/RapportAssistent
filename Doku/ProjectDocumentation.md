# Project Documentation - RapportAssistent

Functional intent of RapportAssistent: what the software must do and why. The program can be
checked against this document. It describes the current state only: no dates, no test status, no
open points. Reasons are in `Doku/DecisionLog.md` (D-xxx), open points in `Doku/ToDo.md`, tests in
`Doku/TestCatalog.md`, rules in `Doku/ProjectStandards.md`.

Chapters 1 - 3 are reference material. Each function in chapter 4 uses the function template below.
A field that does not apply contains "-"; a field not yet documented contains "Open" and has a ToDo
point.

Note: V 01.00.00 is a prototype with a reduced scope (D-030): 4.7 and the settings export / import
of 4.9 are not implemented, "Änderungen anzeigen" (4.6) shows old and new text without marking the
differences. Details chosen for the prototype: D-032.

Implementation (all functions): `RapportAssistent.html`. State object `state` = `{ report, settings }`;
every change is an action passed to `dispatch()`, which calls the pure reducer `reduce()` and then
saves and renders (`afterChange()`). Notes and Rapport content is an array of text strings,
formatted text runs `{ s: <text>, f: 'b' | 'i' | 'u' ... }` (Rapport only) and chips
`{ e: <entry id>, p: 'name' | 'object', f? }`; the entry id is role letter + number (e.g. `B1`). Lines
are separated by `\n`. The Rapport is `{ content, blocks }` with one block type per line (`p`, `h1`,
`h2`, `h3`, `ul`, `ol`), so that recognition and checks work on the same linear text as the notes.

## Table of contents

1. [Overview](#1-overview)
2. [Reference data](#2-reference-data)
3. [Data sources](#3-data-sources)
4. [Functions](#4-functions)
5. [Mapping to the release note](#5-mapping-to-the-release-note)

---

## 1. Overview

RapportAssistent helps a police officer write a report and have it checked by a freely selectable
chat KI without sending private data. The report itself is written in Word (D-041). The user enters
the private data (persons with role, objects), drafts notes, pastes the Rapport from Word with its
formats, copies an anonymized version with formatting markup to the KI, pastes the KI answer back,
and copies the de-anonymized, formatted Rapport back to Word.

- Runtime: one local HTML file in Chrome or Edge, no installation, no network (D-001, D-002).
- Browser spell check is off in all fields; the KI corrects the spelling (D-038).
- Start: `RapportAssistent_Start.cmd` opens the file in the app mode of Edge or Chrome with an own
  profile without extensions and sync (D-039). Settings and auto save are per browser profile.
  Button "Info" in the header: hint to switch off the clipboard cloud sync of Windows (D-040).
- Screen: one page, one column, areas in the order of `Doku/RapportStruktur.md` (D-024):
  header, Privatdaten, Notizen, Rapport, KI (D-041). The heights of Notizen and Rapport are adjustable
  (D-042).
- One user per browser profile.

## 2. Reference data

### 2.1 Private data

| Entry | Fields | Anonymized | Placeholder |
|---|---|---|---|
| Beschuldigter n | Full name; optional object | Name, object | `[[Beschuldigter n]]`, `[[Objekt Bn]]` |
| Geschädigter n | Full name; optional object | Name, object | `[[Geschädigter n]]`, `[[Objekt Gn]]` |
| Auskunftsperson n | Full name; optional object | Name, object | `[[Auskunftsperson n]]`, `[[Objekt An]]` |
| Objekt Pn | Object without person | Object | `[[Objekt Pn]]` |

- Name: always the full name in one field (D-005). One role per person (D-018).
- Object: identifying text of a vehicle or item, usually the plate (e.g. `ZH 123456`). Type, brand and
  colour are not part of the object field and stay in the text (D-005, D-021).
- No gender or other attributes (D-023).
- n is assigned once per role and never reused within the report (D-020). The object of a person has
  the number of its person.

### 2.2 Placeholders and markers

| Element | Format | Example |
|---|---|---|
| Person | `[[<Rolle> <n>]]` | `[[Beschuldigter 1]]` |
| Object of a person | `[[Objekt <B/G/A><n>]]` | `[[Objekt B1]]` |
| Object without person | `[[Objekt P<n>]]` | `[[Objekt P1]]` |
| Notes marker | `=== [NOTIZEN] ===` | - |
| Rapport marker | `=== [RAPPORT] ===` | - |
| KI notes marker | `=== [HINWEISE] ===` | - |

Tolerated variants on import: single brackets, missing or extra spaces, other case, female role form
(`[Beschuldigter 1]`, `[[beschuldigter1]]`, `[[Beschuldigte 1]]`, `[[ObjektB1]]`). They are corrected
and reported (D-022).

Tolerated marker variants on import: marker without brackets, recognised by the block name
(`=== RAPPORT ===`, `=== Notizen ===`, `=== HINWEISE ===`, case ignored), with an info note. A line with
another name stays text (D-043).

Formatting markup of the Rapport (D-043):

| Format | Markup in the export | Also accepted on import |
|---|---|---|
| Heading 1 / 2 / 3 | `# `, `## `, `### ` at the line start | `####` and more as heading 3 |
| Bulleted list | `- ` at the line start | `* `, `+ `, `• ` |
| Numbered list | `1. `, `2. ` ... at the line start | `1) `; any number |
| Bold / italic / both | `**text**`, `*text*`, `***text***` | `<b>`, `<strong>`, `<i>`, `<em>` |
| Underline | `<u>text</u>` | `<ins>` |
| Character that would be markup | `\` before it: `\*`, `\-`, `\#`, `12\.` | - |

One paragraph per line. Empty lines are not exported and are skipped on import, as are code fence
lines (```` ``` ````). A single `*` between two letters stays text (e.g. `Lenker*innen`). An open format
ends with the line.

### 2.3 Chapters

The Rapport has no fixed chapters in the program: its chapters are the headings of the Word text
(D-041). `Doku/RapportStruktur.md` defines the page areas (Kopfzeile, Privatdaten erfassung, Notizen,
Rapport, KI) and lists the chapters of the Word report. The chapter table of V 01.00.08 is kept in the
program (`OUTLINE`) only to convert report files of V 01.00.08 and older (4.9).

### 2.4 KI export text

Exact text of "Kopieren mit Anweisungen" (D-029). The technical rules are fixed in the program and
cannot be edited (D-016). A block whose content is empty (general KI instruction, field descriptions) is
left out together with its heading. The block RAPPORTART is left out when no Rapportart is chosen; its
instruction is left out when it is empty or the Rapportart is not in the settings (D-044). Field descriptions in the order of the page, notes first.

```
Du überarbeitest einen Polizeirapport. Die Personendaten sind durch Platzhalter ersetzt.

TECHNISCHE REGELN (zwingend einhalten)
1. Platzhalter in doppelten eckigen Klammern stehen für echte Personen und Objekte:
   [[Beschuldigter 1]], [[Geschädigter 1]], [[Auskunftsperson 1]] = Person mit Rolle und Nummer.
   [[Objekt B1]] = Objekt (meist Kontrollschild) von Beschuldigter 1; G = Geschädigter,
   A = Auskunftsperson. [[Objekt P1]] = Objekt ohne zugeordnete Person.
2. Platzhalter genau so übernehmen: Klammern, Schreibweise, Rolle und Nummer nie ändern,
   nicht auflösen, keine neuen Platzhalter erfinden.
3. Platzhalter wie Eigennamen verwenden, ohne Artikel. Pronomen (er, sie) nur verwenden, wenn das
   Geschlecht aus dem Text eindeutig hervorgeht; sonst den Platzhalter wiederholen.
4. Jeder Block beginnt mit einer Markierungszeile: === [NOTIZEN] ===, === [RAPPORT] ===,
   === [HINWEISE] ===. Markierungszeilen unverändert übernehmen.
5. Inhalt von === [NOTIZEN] === an der passenden Stelle in den Rapport einarbeiten. Den
   Block NOTIZEN nicht zurückgeben.
6. Antwort: immer den vollständigen Rapport unter === [RAPPORT] ===, auch die unveränderten
   Teile. Gliederung und Überschriften des Rapports beibehalten.
   Überschriften ohne Nummern; die Nummern setzt das Programm.
7. Keine Fakten erfinden oder ergänzen. Fehlende, unklare oder widersprüchliche Angaben
   sowie Notizen, die nicht in den Rapport eingearbeitet werden konnten, am Schluss unter
   === [HINWEISE] === auflisten, ein Hinweis pro Zeile.
8. Formatierung nur mit diesen Auszeichnungen: # Überschrift 1, ## Überschrift 2,
   ### Überschrift 3, "- " Aufzählung, "1. " nummerierte Liste, **fett**, *kursiv*,
   <u>unterstrichen</u>. Vorhandene Auszeichnungen beibehalten. Ein Absatz pro Zeile,
   keine Leerzeilen. Ein Zeichen mit vorangestelltem \ (z.B. \*) unverändert übernehmen.
   Keine andere Formatierung (Tabellen, Links), keine Codeblöcke, kein Text vor der ersten
   Markierungszeile. Keine neuen Listen oder Aufzählungen, ausser sie werden in der
   allgemeinen Anweisung, der Anweisung zur Rapportart oder einer Feldbeschreibung verlangt.

ALLGEMEINE ANWEISUNG
<general KI instruction>

RAPPORTART: <name of the Rapportart>
<KI instruction of the Rapportart>

FELDBESCHREIBUNGEN
[NOTIZEN]: <field description>
[RAPPORT]: <field description>

RAPPORT
=== [NOTIZEN] ===
...
=== [RAPPORT] ===
# Ausgangslage
Der Lenker **[[Beschuldigter 1]]** ...
```

The block headings (TECHNISCHE REGELN, ALLGEMEINE ANWEISUNG, FELDBESCHREIBUNGEN, RAPPORT) have no
`===` marker, so that a heading copied back by the KI is not read as a block on import.

Line of "Nur Rapport kopieren" before the changed fields (D-043):

```
Es gelten die Regeln der ersten Nachricht. Es folgen nur die Felder, die seit deiner letzten Antwort geändert wurden; die übrigen gelten unverändert. Gib wie immer den vollständigen Rapport zurück.
```

Default text of the general KI instruction (filled in when the settings contain no instruction yet;
editable). Tense and point of view are not part of it; the user defines them in this text.

```
Schreibe sachlich und neutral, ohne Wertungen und Vermutungen.
Schweizer Rechtschreibung: ss statt ß.
Verbessere Rechtschreibung, Grammatik und Verständlichkeit; der Inhalt bleibt gleich.
Aussagen von Personen als Aussagen kennzeichnen (indirekte Rede).
Nicht alle Kapitel müssen ausgefüllt sein; leere Kapitel bleiben leer, wenn in den Notizen nichts dazu steht.
```

## 3. Data sources

| Data | Source |
|---|---|
| Private data, notes, Rapport | User input; Rapport pasted from Word; report file `*.rapport.json` |
| Field descriptions, general KI instruction, Rapportarten | User input; `localStorage`; settings file |
| KI answer | Pasted by the user into "Anonymisierter Rapport von KI" |

## 4. Functions

### 4.1 Private data

| Field | Content |
|---|---|
| Purpose / intent | Define all private data before writing, so that they can be recognized and replaced exactly |
| Functional description | Area "Privatdaten" with one line per entry: role and number, name field, object field (Objekt B/G/A with the same number). [+] behind the last line of a role adds the next person of this role. Separate lines "Objekt P" for objects without person, also with [+]. A change of a name or object updates all data chips in the report. Deleting an entry that is used asks for confirmation and converts its data chips to plain text (then blocked by the export check, 4.5). |
| Use / operator | Type name and object; [+] for a further person or object; delete symbol per line |
| Limits and errors | Same name in two lines: warning (one role per person). Same object in two lines: warning. Empty line: ignored. The last line of a role cannot be deleted while it is empty; deleting the last filled line adds a new empty line with the next number. A deleted entry stays in the report as deleted (D-032). |
| Implementation | Actions `entryAdd`, `entryUpdate`, `entryDelete`; `renderPrivList()`, `privateWarnings()` |
| Decisions | D-005, D-017, D-018, D-020, D-021, D-022 |
| Tests | T-010, T-011, T-013 |

### 4.2 Notes

| Field | Content |
|---|---|
| Purpose / intent | Draft the report freely before the content is worked into the Rapport |
| Functional description | Input field "Notizen" with the same recognition and data chips as the Rapport (4.3), plain text without formats. Exported anonymized to the KI under the notes marker; the KI works the content into the Rapport and lists what it cannot place under the KI notes marker (2.4). The import does not change the notes. Button "Löschen" clears the notes after confirmation. Start height 200 px, adjustable with the handle at the bottom right, not saved (D-042). |
| Use / operator | Type in "Notizen"; button "Löschen" in the head of the field; drag the handle at the bottom right |
| Limits and errors | Text pasted from outside the program is pasted as plain text. Text copied from the Rapport keeps its data chips, without formats. Exact private data in pasted text becomes data chips at once (4.3, D-046). |
| Implementation | `buildField()` with key `NOTIZEN` (class `editor notes`), `readNodes()`, `buildContent()`; `clearNotes()` |
| Decisions | D-028, D-035, D-042 |
| Tests | T-090, T-091, T-103 |

### 4.3 Rapport with formats and recognition

| Field | Content |
|---|---|
| Purpose / intent | Take the Rapport from Word with its formats, work on it and give it back to Word; prevent misspelled private data, which would escape the anonymization |
| Functional description | One field "Rapport" directly below "Notizen" (D-041). Paste from Word keeps bold, italic, underline, headings 1 - 3, bulleted and numbered lists; everything else becomes plain text (size, font, colour, spacing; table cells become paragraphs; images are left out). Hidden text, Word comments and the bullet characters of Word lists are left out. Format bar: F, K, U (toggle for the selection; without selection for the next typed text), Ü1, Ü2, Ü3, Normal (for the lines of the selection), • Liste, 1. Liste (on, a second click switches off). Ctrl+B / Ctrl+I / Ctrl+U as F / K / U. Enter makes a new line of the same kind (new list item in a list). Headings are numbered automatically before their text (1, 1.1, 1.1.1); the number is display only, not part of the text, and follows every change at once; a missing level shows 0 (heading 3 directly after heading 1: 1.0.1). The KI export sends the headings without numbers (D-045). Recognition in the notes and the Rapport: suggestion list from the third matching character (name or object; case and umlaut variants ignored: `ue` = `ü`), showing the name and the role with number. Tab / Enter inserts a data chip. Words similar to a private data entry (edit distance <= 1 for words of 4 - 7 letters, <= 2 for longer words; shorter words not checked) are underlined with a correction offer; a name with a format change inside is still found. Text that matches the Swiss plate pattern (2 letters, optional space, 1 - 6 digits) but is not in the private data is marked with "als Objekt erfassen". A data chip that replaces text takes its format. Paste and drop (Rapport and Notizen): exact private data in the pasted text (full name, name word of 4 or more letters, object) is replaced by data chips at once, without asking; a message gives the number of replaced places; similar words and unknown plates stay marked (D-046). Start height 480 px, adjustable, not saved (D-042). |
| Use / operator | Paste from Word (Ctrl+V); format bar above the field; type; select suggestion with arrow keys, Tab or Enter (Esc closes the list); click on marked text for the menu: "Ersetzen durch ‹…›", "Als Objekt … erfassen" (plate pattern: Objekt P or the object of a person without object), "Kein Privatdatum"; drag the handle at the bottom right |
| Limits and errors | Backspace / Delete removes a data chip as a whole. Copy within the program (Rapport, Notizen) keeps data chips; a chip whose entry does not exist in this report or has another text becomes plain text. Text pasted from another program without HTML is pasted as plain paragraphs. Paste of one line keeps the type of the target line; paste of several lines brings their types (except for the parts merged into an existing line, as in Word). Exact private data typed as plain text (full name, a name word of 4 or more letters, object) is marked like a similar word. "Kein Privatdatum" applies to this text in the whole report (D-032). The plate pattern needs capital letters (D-032). Marks are refreshed after a pause of 0.7 s, so that the caret is not moved while typing. |
| Implementation | contenteditable with chip elements (`contenteditable="false"`); Rapport rendered by `buildRich()` (one element per line with `data-ln`), read by `readRich()` (also for pasted HTML: `collapse`, `chipOk`); paste `insertClip()` / `clipToRich()` / `replaceExactHits()` / `spliceRich()`; copy `selectionRich()` / `writeClip()` with type `application/x-rapportassistent+json`; format bar `runFormat()`, `toggleFormat()`, `setBlockType()` in the content model (Chrome's `formatBlock` fails on lines with data chips); `findHits()`, `fieldHits()`, `suggestionsFor()`, `redecorateAll()` |
| Decisions | D-007, D-031, D-032, D-041, D-042 |
| Tests | T-020, T-021, T-022, T-023, T-024, T-025, T-100, T-102, T-103, T-106 |

### 4.4 Field descriptions and general KI instruction

| Field | Content |
|---|---|
| Purpose / intent | Tell the KI what is expected in general and what each field must contain, independent of the single report |
| Functional description | General KI instruction: text field in the area "KI" (collapsible), with a default text (2.4) when the settings contain none. Field description: button in the head of "Notizen" and of "Rapport" opens a text field. Both are stored in the settings, not in the report, and are kept on "Löschen" (header). The button is coloured when a description exists, grey when empty. Field descriptions of the chapters of V 01.00.08 are not loaded any more and are removed at the next change of the settings. |
| Use / operator | Field "Allgemeine KI-Anweisung"; button [ⓘ] next to the field title |
| Limits and errors | An emptied general KI instruction stays empty (the default text is only filled in when the settings contain no instruction). |
| Implementation | Settings in `localStorage` key `RapportAssistent.settings`; actions `setInstruction`, `setDescription` |
| Decisions | D-016, D-029 |
| Tests | T-030, T-031 |

### 4.4a Rapportart

| Field | Content |
|---|---|
| Purpose / intent | Give the KI instructions that depend on the kind of report, without typing them for every report (D-044) |
| Functional description | Selection list "Rapportart" beside the heading "Rapport": "– keine –" and the Rapportarten of the settings. Button [✎] opens and closes a panel for the chosen Rapportart: field "Name der Rapportart", field "KI-Anweisung der Rapportart", buttons "Neue Rapportart" and "Rapportart löschen". "Neue Rapportart" adds "Neue Rapportart" (with a number when the name exists), chooses it and selects its name. The button [✎] is coloured when the chosen Rapportart has an instruction. The list is stored in the settings, the report stores the name of the chosen Rapportart. Default list when the settings contain none: Unfall, Einbruch, Schadenmeldung, each with a short instruction. "Kopieren mit Anweisungen" sends the name and the instruction (2.4). |
| Use / operator | Choose in the list; [✎]; type name and instruction; "Neue Rapportart"; "Rapportart löschen" with confirmation |
| Limits and errors | Name empty or used by another Rapportart (case ignored): message "Bitte einen Namen eingeben." / "Eine Rapportart mit diesem Namen gibt es schon." under the field, the name is not taken over and is shown again on leaving the field. A rename also changes the open report. "Rapportart löschen" sets the open report to "– keine –"; reports saved with this name show "<Name> (nicht vorhanden)" and send the name without instruction. An emptied list stays empty. "Löschen" (header) sets the Rapportart to "– keine –" and keeps the list. "Nur Rapport kopieren" does not send the Rapportart: after a change of the Rapportart use "Kopieren mit Anweisungen". |
| Implementation | `settings.types = [{ name, instruction }]` in `localStorage` key `RapportAssistent.settings`, `DEFAULT_TYPES`, `loadSettings()`; report field `rapportType`; `findType()`, `typeNameError()`, `newTypeName()`; actions `setRapportType`, `typeAdd`, `typeRename`, `typeInstruction`, `typeDelete`; `renderRapportType()` |
| Decisions | D-044 |
| Tests | T-032, T-033, T-034, T-035 |

### 4.5 Export to the KI

| Field | Content |
|---|---|
| Purpose / intent | Give the KI everything it needs, without private data |
| Functional description | Field "Anonymisierter Rapport für KI" (read only) shows the notes and the Rapport with markers, placeholders and the formatting markup of 2.2, updated on every change. Check: plain text (outside data chips) is searched for private data and similar words; hits are listed above the field and block both copy buttons until the user converts them to data chips or marks them "kein Privatdatum". Button "Kopieren mit Anweisungen": export text according to 2.4 (fixed technical rules, general KI instruction, Rapportart with its instruction, field descriptions, then the field content). Button "Nur Rapport kopieren": the line of 2.4, then only the changed fields (NOTIZEN, RAPPORT; D-043). A field counts as changed when its anonymized text differs from what the KI knows: after a copy the sent text, after the import of an answer the returned Rapport; a Rapport not taken over because of an error counts as changed. Before the first import all fields are sent. |
| Use / operator | Buttons in the field "Anonymisierter Rapport für KI"; messages "Anonymisierter Rapport in die Zwischenablage kopiert.", "Geänderte Felder in die Zwischenablage kopiert: <list>." (short export with a part of the fields), "Keine Änderungen seit der letzten Übernahme. Es wurde nichts kopiert." |
| Limits and errors | An empty field is exported with the marker and empty content. Empty lines of the Rapport are not exported (D-043). Unknown plates do not block the copy buttons (D-032). A field description with several lines is exported on one line. The field "Anonymisierter Rapport für KI" always shows all fields. Changes of the private data alone do not make a field changed (placeholders stay the same). |
| Implementation | `reportExportText()`, `fieldExportText()`, `richToMarkup()`, `fullExportText()`, `shortExportText()`, `blockingHits()`; clipboard API, fallback `execCommand('copy')`. Field texts known to the KI in the report: `kiSent` (action `kiSent` after the copy), `kiBase` (action `importKi`); `kiSnapshot()`, `changedKiKeys()` |
| Decisions | D-003, D-004, D-007, D-016, D-022, D-028, D-029, D-043 |
| Tests | T-001, T-040, T-041, T-043, T-045, T-047, T-048, T-049, T-104 |

### 4.6 Import of the KI answer

| Field | Content |
|---|---|
| Purpose / intent | Bring the refined Rapport back with the real data and its formats |
| Functional description | The user pastes the KI answer into the field "Anonymisierter Rapport von KI" and presses "Übernehmen". Split at the block markers, also at tolerated marker variants (2.2, info note); a notes block in the answer is ignored. The RAPPORT block is read with the formatting markup of 2.2 and replaces the Rapport field completely (D-043). Placeholders are converted to data chips with the format of their text; tolerated variants are corrected. Checks: unknown placeholder -> error, Rapport not taken over; missing placeholder (present before, absent now) -> warning; unknown block -> warning; no RAPPORT block -> warning, Rapport unchanged. A taken-over Rapport gets a marker; "Änderungen anzeigen" shows old and new text; "Original wiederherstellen" brings back the Rapport before the import. The KI notes block is shown in the area "KI" under "Hinweise der KI". When block markers were found, the field "Anonymisierter Rapport von KI" is cleared for the next answer (D-035). The whole import is one undo step. |
| Use / operator | Paste into "Anonymisierter Rapport von KI", button "Übernehmen" |
| Limits and errors | Empty field or no block marker found: error, nothing is taken over, the text stays in the field. Text before the first marker is not taken over (warning); a code fence line there is ignored. A RAPPORT block that appears twice: only the first is taken over (warning). The Rapport is marked only when its text or a format changed. Empty lines of the answer are skipped, so empty paragraphs of the Rapport are not kept after an import (D-043). "Original wiederherstellen" returns to the Rapport before the last import (D-032). Placeholders in the KI notes are shown as names. |
| Implementation | Pure `computeImport()`, applied with the action `importKi` (one action = one later undo step); `parseMarkup()`, `markupLineType()`, `parseInline()`, `parsePlaceholders()` |
| Decisions | D-011, D-022, D-032, D-035, D-043 |
| Tests | T-050, T-051, T-052, T-053, T-054, T-055, T-058, T-104, T-107 |

### 4.7 Undo and redo (Zurück / Vor)

| Field | Content |
|---|---|
| Purpose / intent | Revert changes, especially KI changes that are not wanted |
| Functional description | One history for the whole page: text changes (grouped per word / pause), data chips, private data, notes, KI import. "Zurück" (Ctrl+Z) reverts, "Vor" (Ctrl+Y) restores. History is kept until "Löschen" (header) or "Öffnen"; not saved in the file. |
| Use / operator | Buttons "Zurück", "Vor" in the header; Ctrl+Z, Ctrl+Y |
| Limits and errors | History depth 100 steps; a new step after each word or after a pause of 1 s (D-031) |
| Implementation | Not in the prototype (D-030, ToDo #14): buttons disabled; Ctrl+Z / Ctrl+Y in the notes and Rapport fields blocked with a message (D-032). The history is to be written in `dispatch()`. |
| Decisions | D-011, D-026, D-030, D-032 |
| Tests | T-060, T-061, T-062 |

### 4.8 Copy to Word

| Field | Content |
|---|---|
| Purpose / intent | Bring the finished Rapport back into the Word report |
| Functional description | Button [⧉] in the head of "Rapport" copies the whole Rapport as HTML (`text/html`: `<h1>` - `<h3>`, `<p class="MsoNormal">`, `<ul>` / `<ol>`, `<b>`, `<i>`, `<u>`, no fonts, sizes or colours, so that Word uses the styles of its template) and as plain text (`text/plain`: lists with `- ` / `1. `). Data chips as their name or object, no highlighting. Headings with their number as text before the heading text (`1.2 Title`, D-045). Copy (Ctrl+C / Ctrl+X) of a selection in the Rapport gives the same formats; the headings keep the numbers of the whole Rapport. The Rapport gets a "kopiert" mark until its text changes (D-041). |
| Use / operator | Button [⧉] in the head of "Rapport", then paste in Word |
| Limits and errors | A change of a name or object used in the Rapport also removes the mark. How Word maps the paragraphs, headings and lists to the styles of the official template is checked in T-101; a template that numbers its headings itself would show the numbers twice. |
| Implementation | `copyRapport()`, `copyRich()` (copy event of the page, fallback clipboard API), `richToHtml()`, `richToPlain()`; action `markCopied` |
| Decisions | D-041 |
| Tests | T-101, T-071 |

### 4.9 Open, save, save as, clear

| Field | Content |
|---|---|
| Purpose / intent | Keep a report over several sessions and avoid data loss |
| Functional description | "Öffnen" loads a `*.rapport.json` (private data with their numbers, notes, Rapport with formats and block types, Rapport before the last import, "kein Privatdatum" marks, field texts known to the KI of D-043, name of the Rapportart of D-044). A file of V 01.00.08 or older is converted: every chapter with text gets its heading and the headings above it (heading 1 / 2 / 3 by the number of levels, text "Personen", numbered automatically (D-045)), its text follows as paragraphs; empty chapters are left out (D-041). "Speichern" writes into the opened file; without an opened file it works like "Speichern unter". "Speichern unter" asks for a new file name. Auto save of the current report to `localStorage` on every change; restore offer at start. "Löschen" (header) clears report, notes, private data and the KI fields after confirmation; field descriptions, general KI instruction and the list of Rapportarten stay. Settings export / import as file. |
| Use / operator | Buttons "Öffnen", "Speichern", "Speichern unter", "Löschen" (header) in the header |
| Limits and errors | File of a newer program version: warning. Invalid file: error message, current report unchanged. Writing into the file needs the File System Access API of Chrome / Edge; if it is not available, "Speichern" downloads the file (D-031). "Öffnen" asks no confirmation (D-032). Settings export / import not in the prototype (D-030). While the restore offer is open, the auto save is not written. |
| Implementation | File `{ app: "RapportAssistent", type: "rapport", version, saved, report }` with `report.rapport = { content, blocks, original }`, check in `parseReportFile()` (formats `b`, `i`, `u` only), conversion `migrateChapters()`; auto save in `localStorage` key `RapportAssistent.autosave` (same format); confirmation in the page, not a browser dialog |
| Decisions | D-026, D-030, D-031, D-032, D-041 |
| Tests | T-080, T-081, T-082, T-083, T-084, T-105 |

## 5. Mapping to the release note

Release note: `Doku/RapportAssistent_V01.xx.xx_ReleaseNote.md`.

| ProjectDocumentation | Release note chapter |
|---|---|
| 4.1 Private data | 1.4.1 Privatdaten |
| 4.2 Notes | 1.4.2 Notizen |
| 4.3 Rapport with formats and recognition | 1.4.3 Rapport erfassen |
| 4.4 Field descriptions and general KI instruction | 1.4.4 Feldbeschreibungen und allgemeine KI-Anweisung |
| 4.4a Rapportart | 1.4.11 Rapportart |
| 4.5 Export to the KI | 1.4.5 Anonymisierter Rapport für KI |
| 4.6 Import of the KI answer | 1.4.6 Anonymisierter Rapport von KI |
| 4.7 Undo and redo (Zurück / Vor) | 1.4.7 Zurück und Vor |
| 4.8 Copy to Word | 1.4.8 Übertrag nach Word |
| 4.9 Open, save, save as, clear | 1.4.9 Öffnen, Speichern, Löschen |
| 1 Overview (start, Info) | 1.7 Service (Start), 1.4.10 Info |
