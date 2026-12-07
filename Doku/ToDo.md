# ToDo - RapportAssistent

Open points of RapportAssistent only. Every point has an open action. Done points move to
`Doku/ToDo_Archive.md` (same number, one line with date, initials and version); what changed is in the
version history, why in the DecisionLog, the test status in the TestCatalog.

Rules:

- Numbers are continuous and never reused. New points at the end of their section.
- A point names the open action and refers to decisions (D-xxx) and tests (T-xxx) by ID; it does not
  repeat them.
- Test results are not written here: the status is in `TestCatalog.md`.

## Table of contents

1. [Concept](#1-concept)
2. [Implementation](#2-implementation)

---

## 1. Concept

| # | Point | Where |
|---|---|---|
| 5 | Test the start values for similar words and the Swiss plate pattern with real-like examples; adjust if needed. Refs: D-007, D-031, T-021, T-022 | ProjectDocumentation 4.3 |
| 13 | Later: decide with the user whether each person gets a gender field in the private data, so that the KI can use pronouns; adapt rule 3 of the export text. Refs: D-023, D-029 | ProjectDocumentation 2.1, 2.4, 4.1 |
| 15 | Validate the prototype with the key user; record the feedback as decisions or ToDo points; the user confirms the release of V 01.00.00. Refs: D-030 | - |
| 16 | User confirms or changes the details of the prototype implementation (D-032), especially: unknown plates do not block the export; "Öffnen" without confirmation; Ctrl+Z blocked. Refs: D-032 | ProjectDocumentation 4.3, 4.5, 4.7, 4.9 |
| 19 | Check with the KIs the key user uses that the formatting markup and the complete Rapport come back (T-104); adapt rule 8 or the import if a KI changes the markup. Refs: D-043 | ProjectDocumentation 2.2, 2.4 |
## 2. Implementation

| # | Point | Where |
|---|---|---|
| 12 | Verify that "Speichern" can write into the opened file from `file://` in Chrome and Edge (File System Access API); fallback download (D-031). Refs: D-026, T-083 | ProjectDocumentation 4.9 |
| 14 | After the key user validation: implement the functions left out of the prototype (undo / redo, settings export / import, differences in "Änderungen anzeigen"); replace the Ctrl+Z block (T-062). Refs: D-030, D-032 | `RapportAssistent.html` (`dispatch()`) |
| 17 | Run the manual tests of V 01.00.00 in Chrome and Edge and report the results for `TestCatalog.md`. Refs: T-001 - T-090 | `TestCatalog.md` |
| 18 | Paste the copied Rapport in the official Word template and check the styles of paragraphs, headings and lists (T-101); adapt `richToHtml()` if Word does not use the template styles. Refs: D-041 | `RapportAssistent.html` (`richToHtml()`) |
