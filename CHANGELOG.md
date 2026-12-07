# Changelog - RapportAssistent

What changed in which version.
Newest version on top. Increase the last part of the version for every change set.

## V 01.00.12 - 20261116 - CldSCS

- Paste and drop in Notizen and Rapport: exact private data (full name, name word of 4 or more
  letters, object; umlaut variants as in the recognition) is replaced by a data chip at once,
  without the hit menu; the chip takes the format of the text (`replaceExactHits()`, `insertClip()`,
  D-046). Similar words, unknown plates and "Kein Privatdatum" texts are not replaced. Message
  `MSG.pasteReplaced`. Test T-109.

## V 01.00.11 - 20261116 - CldSCS

- Rapport: headings 1 - 3 numbered automatically (1, 1.1, 1.1.1; missing level as 0), display only
  with CSS counters (`.editor.rich h1::before` ..., D-045). Test T-108; T-105 changed.
- Copy to Word ([⧉], Ctrl+C / Ctrl+X, drag): number as text before the heading (`headingNumbers()`,
  `richToHtml()`, `richToPlain()`); a copied part keeps the numbers of the whole Rapport
  (`selectionRich()` sets `headFrom`, `writeClip()`).
- KI export: headings stay without number; rule 6 adds "Überschriften ohne Nummern; die Nummern
  setzt das Programm." (`EXPORT_RULES`).
- Conversion of files of V 01.00.08: heading text without number (`migrateChapters()`).

## V 01.00.10 - 20261116 - CldSCS

- Rapportart: selection list "Rapportart" beside the heading "Rapport" and button [✎] with an edit
  panel (name, KI instruction of the Rapportart, "Neue Rapportart", "Rapportart löschen")
  (`#rtype`, `#typeBox`, `renderRapportType()`, `onTypeNameInput()`, `addType()`, `deleteType()`,
  D-044). Tests T-032 - T-035.
- Settings with the list of Rapportarten `settings.types = [{ name, instruction }]`; default list
  Unfall, Einbruch, Schadenmeldung when the settings contain none (`DEFAULT_TYPES`, `loadSettings()`).
  Actions `setRapportType`, `typeAdd`, `typeRename`, `typeInstruction`, `typeDelete`.
- Report and report file with `rapportType` (name of the Rapportart; `serializeReport()`,
  `parseReportFile()`).
- "Kopieren mit Anweisungen": block "RAPPORTART: <Name>" with the KI instruction of the Rapportart
  after the general KI instruction (`fullExportText()`); rule 8 also names the instruction of the
  Rapportart.
- Messages of "Löschen" (header) name the Rapportarten as kept.

## V 01.00.09 - 20261116 - CldSCS

- One field "Rapport" with formats directly below "Notizen" instead of the fields per chapter
  (`#secRapport`, `RAPPORT_KEY`, D-041). Content model with formatted text runs `{ s, f }`, chips
  with format and one block type per line (`report.rapport = { content, blocks, original, ... }`,
  `splitLines()`, `fixBlocks()`, `newRich()`, `spliceRich()`). Tests T-100 - T-107.
- Paste from Word keeps bold, italic, underline, headings 1 - 3 and lists; hidden text, Word
  comments and list bullets left out (`readRich()`, `clipToRich()`, `insertClip()`). Copy within the
  program keeps data chips (own clipboard type, `writeClip()`, `selectionRich()`); also in Notizen.
- Format bar F / K / U, Ü1 - Ü3, Normal, • Liste, 1. Liste and Ctrl+B / I / U in the Rapport,
  applied in the content model (`buildToolbar()`, `runFormat()`, `toggleFormat()`, `setBlockType()`).
- Button [⧉] copies the whole Rapport as HTML with formats and as plain text for Word
  (`copyRapport()`, `copyRich()`, `richToHtml()`, `richToPlain()`); copy per chapter removed.
- Height of Notizen and Rapport adjustable (CSS `resize: vertical`, D-042).
- KI exchange: blocks NOTIZEN, RAPPORT, HINWEISE; Rapport with formatting markup
  (`richToMarkup()`); rules 4 - 8 and the line of "Nur Rapport kopieren" new; the KI returns the
  complete Rapport; import with `parseMarkup()`, `parseInline()`, `markupLineType()`; loose
  markers by block name (D-043). Messages for the Rapport instead of chapters (`MSG`).
- Hit search over neighbouring text runs (`fieldHits()`), hit menu on any part of a hit (`hitAt()`).
- Report file with `rapport` instead of `chapters`; files of V 01.00.08 and older are converted
  (`parseReportFile()`, `migrateChapters()`). Field descriptions only for Notizen and Rapport.
- Info dialog text: "Rapport mit Privatdaten für Word".

## V 01.00.08 - 20261114 - CldSCS

- New start script `RapportAssistent_Start.cmd`: starts the program in the app mode of Edge or
  Chrome (menu or parameter `edge` / `chrome`) with an own profile folder per browser under
  `%LOCALAPPDATA%\RapportAssistent\`, without extensions and sync (D-039). Tests T-004, T-005.
- Button "Info" in the header: dialog about the clipboard cloud sync of Windows (`#info`,
  `showInfo()`, D-040). Test T-006.

## V 01.00.07 - 20261114 - CldSCS

- Browser spell check off in all fields: `spellcheck="false"` on `<html>`, on the general KI
  instruction (`#instr`), on the notes and chapter editors and on the field descriptions
  (`buildField()`, D-038). Test T-003.

## V 01.00.06 - 20261114 - CldSCS

- Term "Löschen" instead of "Clear" and "Leeren" (D-037): header button "Löschen" with tooltip,
  confirm button "Löschen", notes button "Löschen", hint of the general KI instruction,
  `MSG.notesClearAsk` "Notizen löschen? Kapitel, Privatdaten und KI-Felder bleiben erhalten."

## V 01.00.05 - 20261114 - CldSCS

- "Nur Rapport kopieren" copies only the fields (notes, chapters) whose anonymized text changed
  since the last import; nothing changed: message, nothing copied. The report keeps the field texts
  known to the KI (`kiBase`, `kiSent`, also in the report file); chapters not taken over because
  of an error are sent again (`changedKiKeys()`, `kiSnapshot()`, `reportExportText()`,
  `copyExport()`, actions `kiSent` and `importKi`, `SHORT_EXPORT_LINE`, D-036). Test T-049.
- Export rule 6: the KI returns only the changed chapters, each complete (`EXPORT_RULES`, D-036).
- Import: a chapter missing in the answer is no longer warned (`computeImport()`,
  `MSG.missingChapter` removed, D-036). Tests T-053, T-059.
- Hint text of the field "Anonymisierter Rapport für KI" names the short export behaviour.

## V 01.00.04 - 20261114 - CldSCS

- Button "Leeren" in the head of "Notizen": clears the notes after confirmation
  (`buildField()`, `clearNotes()`, `MSG.notesClearAsk`, D-035). Test T-091.
- "Übernehmen" clears the field "Anonymisierter Rapport von KI" when chapter markers were found;
  on "leer" / "Keine Kapitelmarkierung" the text stays (`computeImport()` returns `parsed`,
  action `importKi`, D-035). Test T-058.

## V 01.00.03 - 20261114 - CldSCS

- Chapters 1.2 Angetroffene Situation and 2.2 Fahrzeug und Spuren also heading only, without input
  field (`OUTLINE`, D-034). Message on import renamed to "Text unter der Überschrift …"
  (`MSG.headingText`).
- Export rule 4 lists the headings without own block, so that the KI knows the outline
  (`EXPORT_RULES`, D-034).
- Import: after a heading marker, a repeated title (Fahrzeuge) resolves to the sub chapter below it
  (`computeImport()`). Tests T-056, T-057.

## V 01.00.02 - 20261114 - CldSCS

- Main chapters 1 Ausgangslage, 2 Ermittlungen, 3 Ergebnis shown as heading without input field;
  not exported, not saved; a main chapter marker in the KI answer is ignored, text below it is
  warned (`OUTLINE`, `CHAPTERS`, `resolveLooseMarker()`, `computeImport()`, `start()`, D-034).
  Test T-057.

## V 01.00.01 - 20261114 - CldSCS

- Import of the KI answer: markers without number in brackets (e.g. `=== Personen ===`) are
  recognised by number or title, with an info note per chapter (`computeImport()`,
  `resolveLooseMarker()`, D-033). Test T-056.
- Export rule 4: number in brackets required also for sub chapters (`EXPORT_RULES`, D-033).

## V 01.00.00 - 20261114 - CldSCS

First version, prototype for the key user validation (ToDo #7, scope D-030, details D-032).
Not released yet (ToDo #15).

- `RapportAssistent.html` created: single file with CSP `default-src 'none'` (D-001, D-002).
- Central state object; every change goes through `dispatch()` with the pure reducer `reduce()`
  (ProjectStandards 3); place for the undo history marked there (ToDo #14).
- Privatdaten: Beschuldigter, Geschädigter, Auskunftsperson with object, Objekt P, [+], delete with
  confirmation, fixed numbers, duplicate warnings. Tests T-010, T-011, T-013, T-044.
- Notizen and chapter fields (19 chapters of `RapportStruktur.md`) with data chips, suggestions,
  similar-word and Swiss plate recognition, "Ersetzen", "Als Objekt erfassen", "Kein Privatdatum".
  Tests T-020 - T-025, T-090.
- Field descriptions [ⓘ] and general KI instruction with default text, stored in `localStorage`.
  Tests T-030, T-031, T-047.
- "Anonymisierter Rapport für KI": live field, export check, "Kopieren mit Anweisungen",
  "Nur Rapport kopieren". Tests T-001, T-040, T-041, T-043, T-045, T-046, T-048.
- "Anonymisierter Rapport von KI": "Übernehmen" with placeholder checks, "Hinweise der KI",
  "Änderungen anzeigen" (old and new text), "Original wiederherstellen". Tests T-050 - T-055.
- Copy per chapter [⧉] as plain text with "kopiert" mark. Tests T-070, T-071.
- Öffnen, Speichern, Speichern unter (File System Access API, download as fallback), Clear with
  confirmation, auto save with restore offer. Tests T-080 - T-084.
- Not included (D-030): Zurück / Vor (buttons shown disabled, Ctrl+Z / Ctrl+Y blocked in the
  chapter fields, T-062), settings export / import.
