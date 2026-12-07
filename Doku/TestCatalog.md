# Test Catalog - RapportAssistent

Test cases of RapportAssistent with fixed IDs. Tests are kept after they pass, so they can be run again
(e.g. after a browser update or a change of the function) and later be automated. This file is the only
place for the test status.

## Table of contents

1. [Rules](#1-rules)
2. [Test types](#2-test-types)
3. [Platform](#3-platform)
4. [Private data](#4-private-data)
5. [Report entry](#5-report-entry)
6. [Field description](#6-field-description)
7. [Export to the KI](#7-export-to-the-ki)
8. [Import of the KI answer](#8-import-of-the-ki-answer)
9. [Undo and redo](#9-undo-and-redo)
10. [Copy to Word](#10-copy-to-word)
11. [Open, save, clear](#11-open-save-clear)
12. [Notes](#12-notes)
13. [Rapport field](#13-rapport-field)

---

## 1. Rules

- IDs `T-xxx` are continuous and never reused. A test that is no longer valid gets the result
  `Obsolete` and the reason.
- Every new or changed function defines its test cases here, in the same change as the code. The
  version history and the ToDo point refer to the IDs.
- **Last result:** `OK` / `Partly` / `Failed` / `Open` with date, version and initials
  (e.g. `OK 20261111 V 01.00.93 SCS`), remarks after it.
- On a failed test: result `Failed`, open a ToDo point with the finding and refer to it.
- Test data: invented names and plates only (ProjectStandards 8).
- "Automated pre-check OK": checked by Claude with a script in headless Chrome / Edge (no real
  clipboard, no file dialog). The result stays `Open` until the user runs the test.

## 2. Test types

| Type | Meaning |
|---|---|
| M | Manual in Chrome and Edge, file opened locally, user without admin rights |
| A | Automatable (test page in the browser; framework open) |

## 3. Platform

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-001 | No network access | Open file with DevTools network tab; run all functions | No network request; CSP present | M | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-002 |
| T-002 | Runs without installation | Copy file to a PC without admin rights, open in Chrome and Edge | Program works, no prompt | M | Open | D-001 |
| T-003 | No browser spell check | Chrome and Edge with spell check on; type misspelled words in notes, the Rapport, the general KI instruction, a field description and the private data | No red underline of the browser in any field | M | Open | D-038 |
| T-004 | Start in the app mode, Edge | Double click `RapportAssistent_Start.cmd`; select 1; then start with parameter `edge` | Edge window without address bar and tabs; program works; no welcome or sign-in page; no extensions (`edge://extensions` not reachable from the window); settings of the normal profile not present | M | Open (start and command line checked 20261114 V 01.00.08 CldSCS) | D-039 |
| T-005 | Start in the app mode, Chrome | As T-004 with 2 / `chrome` | As T-004 for Chrome | M | Open (start and command line checked 20261114 V 01.00.08 CldSCS) | D-039 |
| T-006 | Info dialog | Click "Info"; close with "Schliessen"; open again, close with Esc; open again, click beside the dialog | Dialog with the hint to the clipboard cloud sync; closed in all three ways | M | Open | D-040 |

## 4. Private data

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-010 | Add and edit | Enter Beschuldigter 1 with object, Auskunftsperson 1; [+] for Beschuldigter 2; change name of Beschuldigter 1 | Lines and numbers as entered; all chips of Beschuldigter 1 show the new name | M, A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-021 |
| T-011 | Delete used entry | Delete a person that is used in the Rapport (also as bold chip) | Confirmation; chips become plain text with their format; export blocked | M | Open | D-007 |
| T-012 | Vehicle with driver | - | - | - | Obsolete 20261114: vehicle with driver replaced by objects (D-021) | D-014 |
| T-013 | Objects | Enter Objekt B1 at Beschuldigter 1 and Objekt P1 without person; use both in a chapter; export | `[[Objekt B1]]` and `[[Objekt P1]]` in the export; same name in two lines gives a warning | M, A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-021, D-022 |

## 5. Report entry

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-020 | Suggestion | Type "Mül" with Beschuldigter 1 "Hans Müller" | Suggestion list with name and "Beschuldigter 1"; Enter inserts chip | M | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-007 |
| T-021 | Misspelling | Type "Hans Müler" as plain text | Underlined; click replaces with chip | M, A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-007 |
| T-022 | Unknown plate | Type "BE 987654" not in private data | Marked with "als Objekt erfassen" | M, A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-007 |
| T-023 | Chip deletion | Backspace after a chip | Whole chip removed | M | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-007 |
| T-024 | Kein Privatdatum | Peter Frei as Auskunftsperson 1; type "die Strasse war frei"; click "frei", "Kein Privatdatum" | Mark removed in all fields; export released; still so after "Speichern unter" and "Öffnen" | M, A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-032 |
| T-025 | Als Objekt erfassen | Type "BE 987654" (not in private data); click it, "Als Objekt P2 erfassen" (or of a person without object) | Entry filled in Privatdaten; text becomes a chip; export shows `[[Objekt P2]]` | M, A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-007, D-032 |

## 6. Field description

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-030 | Kept independent of report | Enter description for Rapport and for Notizen; "Löschen" (header); reload page | Descriptions still there; buttons coloured | M | Open | - |
| T-031 | General KI instruction | Enter general KI instruction; "Löschen" (header); reload; "Kopieren mit Anweisungen" | Text still there and contained in the export under "ALLGEMEINE ANWEISUNG" after the technical rules (ProjectDocumentation 2.4) | M, A | Open | D-016, D-029 |
| T-032 | Rapportart default list and export | New browser profile; open the list beside "Rapport"; choose "Unfall"; "Kopieren mit Anweisungen"; "Nur Rapport kopieren"; choose "– keine –"; "Kopieren mit Anweisungen" | List "– keine –", Unfall, Einbruch, Schadenmeldung. First export: "RAPPORTART: Unfall" and its instruction after "ALLGEMEINE ANWEISUNG", before "FELDBESCHREIBUNGEN". Short export without Rapportart. With "– keine –": no RAPPORTART block | M, A | Open (automated pre-check OK 20261116 V 01.00.10 CldSCS: logic, not the screen) | D-044 |
| T-033 | New, rename, instruction | [✎]; "Neue Rapportart" twice; rename the second to "Brand"; then to "unfall"; then empty; leave the field; type an instruction; reload | "Neue Rapportart", "Neue Rapportart 2" chosen with selected name; "Brand" in the list at once; "unfall" and empty give the message under the field and are not taken over; after leaving the field "Brand" again; [✎] coloured with an instruction; after reload list, choice and instruction kept | M, A | Open (automated pre-check OK 20261116 V 01.00.10 CldSCS: logic, not the screen) | D-044 |
| T-034 | Delete Rapportart | Choose "Brand"; "Speichern unter"; "Rapportart löschen"; "Abbrechen"; again, confirm; "Öffnen" the saved file | After "Abbrechen" unchanged; after confirmation "Brand" removed, list on "– keine –", message "Rapportart „Brand“ gelöscht."; opened file shows "Brand (nicht vorhanden)"; export "RAPPORTART: Brand" without instruction | M, A | Open (automated pre-check OK 20261116 V 01.00.10 CldSCS: logic, not the screen) | D-044 |
| T-035 | Rapportart in file and on clear | Choose "Einbruch"; "Speichern unter"; "Löschen" (header); "Öffnen" the file; open a file of V 01.00.09 | After "Löschen": "– keine –", list kept. Opened file: "Einbruch". File of V 01.00.09: "– keine –" | M, A | Open (automated pre-check OK 20261116 V 01.00.10 CldSCS: file round trip) | D-044 |

## 7. Export to the KI

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-040 | Anonymized export | Notes and Rapport with chips of 2 persons and 1 object and formats; "Kopieren mit Anweisungen"; paste in editor | No name or object in the text; text and order as ProjectDocumentation 2.4; placeholders, markers, formatting markup, field descriptions present | M, A | Open | D-022, D-029, D-043 |
| T-041 | Export blocked | Plain text "Hans Müller" in the Rapport, half of it bold | Hit listed above the field; both copy buttons blocked | M, A | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) | D-007, D-041 |
| T-042 | Placeholders with role | - | - | - | Obsolete 20261114: format replaced, see T-045 | D-013 |
| T-043 | Report only | New report without import; "Nur Rapport kopieren" | Rule line of ProjectDocumentation 2.4, NOTIZEN and RAPPORT; no technical rules, no general KI instruction, no field descriptions; no name or object | M, A | Open | D-027, D-043 |
| T-044 | Fixed placeholder numbers | Beschuldigter 1 and 2; export; delete Beschuldigter 1; add a new Beschuldigter; export | Remaining one stays Beschuldigter 2 (Objekt B2); new one is Beschuldigter 3 | A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-020 |
| T-045 | Placeholder format | Beschuldigter 1 with object, Geschädigter 1, Auskunftsperson 1 with object, Objekt P1; export | `[[Beschuldigter 1]]`, `[[Objekt B1]]`, `[[Geschädigter 1]]`, `[[Auskunftsperson 1]]`, `[[Objekt A1]]`, `[[Objekt P1]]`; no legend | A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-022, D-023 |
| T-046 | Live field | Change the Rapport text or a format | "Anonymisierter Rapport für KI" shows the change at once | M | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) | D-024 |
| T-047 | Default general KI instruction | New browser profile (no settings); open the program | Field "Allgemeine KI-Anweisung" contains the default text of ProjectDocumentation 2.4 | M | Open | D-029 |
| T-049 | Report only, changed fields | "Kopieren mit Anweisungen"; import an answer; change the notes only; "Nur Rapport kopieren"; import an answer with `[[Beschuldigter 9]]`; "Nur Rapport kopieren"; then import a correct answer and "Nur Rapport kopieren" without changes | First short copy: NOTIZEN only, message lists "Notizen". After the error import: RAPPORT is sent again. Without changes: message "Keine Änderungen seit der letzten Übernahme. Es wurde nichts kopiert.", clipboard unchanged | M, A | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) | D-036, D-043 |
| T-048 | Empty blocks left out | Clear the general KI instruction, no field descriptions; "Kopieren mit Anweisungen" | No "ALLGEMEINE ANWEISUNG" and no "FELDBESCHREIBUNGEN" heading; technical rules and RAPPORT present | A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-029 |

## 8. Import of the KI answer

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-050 | Normal round trip | Export, change text in an editor keeping placeholders and markup, paste in "Anonymisierter Rapport von KI", "Übernehmen" | Rapport replaced, chips and formats restored, marker shown; notes unchanged | M, A | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) | D-022, D-028, D-043 |
| T-051 | Unknown placeholder | Answer contains `[[Beschuldigter 9]]` | Error; Rapport not taken over | A | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) | D-022 |
| T-052 | Variant placeholder | Answer contains `[Beschuldigter 1]`, `[[beschuldigter1]]`, `[[Beschuldigte 1]]`, `[[ObjektB1]]` | Corrected with a note | A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-022 |
| T-053 | Missing placeholder | Remove one placeholder from the RAPPORT block | Warning for the placeholder; Rapport taken over | A | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) | D-022 |
| T-054 | Show changes and restore | After T-050: "Änderungen anzeigen"; then "Original wiederherstellen" | Old and new text side by side (differences not marked, D-030); restore brings back the Rapport with its formats before the import, marker removed | M | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) | D-030, D-032 |
| T-055 | Hinweise der KI | Answer with `=== [HINWEISE] ===` and a line with `[[Geschädigter 1]]` | Line shown under "Hinweise der KI" with the name; chapters not changed by it | M, A | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-028 |
| T-056 | Marker without number | - | - | - | Obsolete 20261116: chapter markers replaced by the block RAPPORT (D-043); loose block markers in T-104 | D-033 |
| T-057 | Headings without field | - | - | - | Obsolete 20261116: no chapter fields any more (D-041) | D-034 |
| T-059 | Answer with changed chapters only | - | - | - | Obsolete 20261116: the KI returns the complete Rapport (D-043) | D-036 |
| T-058 | KI answer field cleared | Paste KI answer with markers; "Übernehmen"; then paste a text without marker; "Übernehmen"; then "Übernehmen" with empty field | First: Rapport taken over, field "Anonymisierter Rapport von KI" empty, messages under the field. Second: error "Keine Markierungszeile gefunden. …", text stays. Third: error "… ist leer." | M, A | Open | D-035 |

## 9. Undo and redo

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-060 | Undo KI import | Import KI answer; "Zurück" | Rapport as before the import; "Vor" restores | M | Open | D-011, D-026 |
| T-061 | Undo mixed changes | Type, insert chip, edit private data; Ctrl+Z 3 times | Changes reverted in reverse order | M | Open | D-011 |
| T-062 | Prototype: no undo | In the notes and the Rapport press Ctrl+Z and Ctrl+Y | Text unchanged; message "„Zurück“ und „Vor“ sind im Prototyp nicht verfügbar."; buttons disabled. Obsolete with ToDo #14 | M | Open | D-030, D-032 |

## 10. Copy to Word

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-070 | Plain text | - | - | - | Obsolete 20261116: copy per chapter replaced by the copy of the Rapport with formats, see T-101 (D-041) | D-009 |
| T-071 | Copied mark | [⧉] of the Rapport; change its text | Mark shown, removed after the change | M | Open | D-041 |

## 11. Open, save, clear

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-080 | Save and open | "Speichern unter"; "Löschen" (header); "Öffnen" the file | Same private data, notes, Rapport with formats and headings, chips | M | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS: file round trip) | D-026 |
| T-081 | Auto save | Type text; close tab; open file again | Restore offered and works | M | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | - |
| T-082 | Invalid file | Open a non-report JSON file | Error message; current report unchanged | M | Open | - |
| T-083 | Save into opened file | Open a report; change text; "Speichern" | Opened file overwritten without file dialog (Chrome and Edge, `file://`) | M | Open | D-026, ToDo #12 |
| T-084 | Clear | Report with text; "Löschen" (header); "Abbrechen"; "Löschen" (header) again; confirm | After "Abbrechen" unchanged; after confirmation report, notes, private data and KI fields empty; general KI instruction and field descriptions kept | M | Open (automated pre-check OK 20261114 V 01.00.00 CldSCS) | D-026 |

## 12. Notes

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-090 | Notes in the export | Notes with chips; export | Notes under `=== [NOTIZEN] ===`, anonymized; rules ask the KI to work them into the Rapport and to list what it cannot place under `=== [HINWEISE] ===` | M, A | Open | D-028, D-043 |
| T-091 | Clear notes | Notes with text and chips; "Löschen" (notes); "Abbrechen"; "Löschen" (notes) again; confirm | After "Abbrechen" unchanged; after confirmation notes empty, Rapport, private data and KI fields unchanged; with empty notes "Löschen" (notes) does nothing | M, A | Open | D-035 |

## 13. Rapport field

| ID | Test | Steps | Expected result | Type | Last result | Ref. |
|---|---|---|---|---|---|---|
| T-100 | Paste from Word | In Word: heading 1, paragraph with bold, italic and underlined words, a bulleted list, a numbered list, a table, an image, a comment, hidden text, font size 16 and colour red on a word; select all, copy; paste in "Rapport" | Heading, bold, italic, underline and both lists kept; table cells as paragraphs; image, comment and hidden text missing; size and colour not kept; no list bullet characters in the text | M | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) (with a Word HTML sample) | D-041 |
| T-101 | Copy to Word | Rapport with heading 1 - 3, paragraphs, bold / italic / underline, both lists and data chips; [⧉]; paste in the official Word template (normal paste and "Nur den Text übernehmen") | Names and objects written out; formats and lists kept; headings get the heading styles of the template, paragraphs the style "Standard"; no highlighting, no other font or size. Plain paste: text with "- " / "1. " | M | Open (HTML content checked 20261116 V 01.00.09 CldSCS; Word not tested) | D-041 |
| T-102 | Format bar and keys | Select words: F, K, U, again F; Ctrl+B / Ctrl+I / Ctrl+U; caret in a line with a data chip: Ü1, Ü2, Ü3, Normal; select two lines: • Liste, again • Liste, 1. Liste; Enter at the end of a list item | Formats set and removed; block types set also on lines with data chips; second click switches the list off; Enter gives a new list item; the export shows the markup at once | M | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) | D-041 |
| T-103 | Field height | Drag the handle at the bottom right of "Notizen" and of "Rapport" down and up; reload | Height follows the handle, content scrolls inside; after reload the start height (200 px / 480 px) | M | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS: resize active) | D-042 |
| T-104 | Formatting markup through the KI | Rapport with all formats, "Lenker*innen", a paragraph "12. März …" and one "- kein Listenpunkt"; "Kopieren mit Anweisungen" in a real KI (ChatGPT, Copilot, Gemini); paste the answer; "Übernehmen". Also an answer with `=== RAPPORT ===`, `* ` list, `2)`, `<b>`, code fence and empty lines | Formats, lists and headings back as before; "Lenker*innen", "12. März" and "- kein Listenpunkt" stay text; variants recognised (info note for the marker); empty lines skipped | M, A | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) (round trip and variants; real KI not tested) | D-043 |
| T-105 | Open a file of V 01.00.08 | Open a report file saved with V 01.00.08 with text in 1.1 and 1.2.2 | Rapport: "Ausgangslage" (heading 1), "Meldung und Ausrückung" (heading 2), text, "Angetroffene Situation" (heading 2), "Fahrzeuge" (heading 3), text with chips; headings without number in the text, shown as 1, 1.1, 1.2, 1.2.1; empty chapters left out | M, A | Open (changed 20261116 V 01.00.11 CldSCS) | D-041, D-045 |
| T-106 | Copy within the program | Copy a line with a chip from the Rapport, paste in Notizen and in the Rapport; open another report and paste again | Within the report: chip kept (in Notizen without format). Other report with another person under the same number: plain text, marked by the check | M, A | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) (same report) | D-041 |
| T-107 | Answer without RAPPORT block | Answer with only `=== [HINWEISE] ===` | Warning "Kein Block === [RAPPORT] === in der Antwort. Der Rapport bleibt unverändert."; Hinweise shown; Rapport unchanged | A | Open (automated pre-check OK 20261116 V 01.00.09 CldSCS) | D-043 |
| T-108 | Heading numbers | Rapport with the lines Ü1, Ü2, Ü3, Ü3, Ü1, Ü3, Ü2 (with text); insert a Ü2 after the first Ü1; delete it again; caret at the start of a heading and type; [⧉] and paste in Word; select from the second Ü1 to the end, Ctrl+C, paste in Word; "Kopieren mit Anweisungen" | Editor shows 1, 1.1, 1.1.1, 1.1.2, 2, 2.0.1, 2.1; numbers change at once on insert and delete; the number cannot be selected or changed, typed text goes before the heading text; Word: number as text before each heading; the copied part starts with 2, 2.0.1, 2.1; KI text: headings without numbers, rule 6 with "Überschriften ohne Nummern" | M | Open | D-045 |
| T-109 | Paste replaces exact private data | Beschuldigter 1 "Hans Müller" with object "ZH 12345", Auskunftsperson 1 "Peter Frei", "frei" as "Kein Privatdatum"; in Word: "Hans Mueller fuhr mit **ZH 12345**. Peter traf Müller und Hans Müler; BE 999 und frei."; paste in the Rapport and in Notizen | "Hans Mueller", "ZH 12345" (bold chip), "Peter", "Müller" become data chips without asking; message "4 Privatdaten beim Einfügen durch Daten-Chips ersetzt."; "Hans Müler" and "BE 999" stay marked; "frei" unchanged | M, A | Open (automated pre-check OK 20261116 V 01.00.12 CldSCS: `replaceExactHits()`) | D-046 |
