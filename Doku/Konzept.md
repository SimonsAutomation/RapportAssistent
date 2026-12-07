# Konzept RapportAssistent

Stand: 20261116 · Status: Entwurf zur Diskussion

Konzept für den Bediener. Es beschreibt, wie das Programm aussieht und bedient wird. Die verbindliche
technische Beschreibung steht in `ProjectDocumentation.md`, die Entscheide mit Begründung in
`DecisionLog.md`, die offenen Punkte in `ToDo.md`. Der Seitenaufbau folgt `RapportStruktur.md`.

## Inhalt

1. [Ziel](#1-ziel)
2. [Rahmenbedingungen](#2-rahmenbedingungen)
3. [Bildschirmaufbau](#3-bildschirmaufbau)
4. [Privatdaten](#4-privatdaten)
5. [Notizen und Rapport erfassen](#5-notizen-und-rapport-erfassen)
6. [Anonymisierter Rapport für KI](#6-anonymisierter-rapport-für-ki)
7. [Anonymisierter Rapport von KI](#7-anonymisierter-rapport-von-ki)
8. [Zurück und Vor](#8-zurück-und-vor)
9. [Übertrag nach Word](#9-übertrag-nach-word)
10. [Öffnen, Speichern, Löschen](#10-öffnen-speichern-löschen)
11. [Änderungsverlauf](#11-änderungsverlauf)

---

## 1. Ziel

Ein Polizeirapport wird in Word geschrieben, mit seiner Formatierung ins Programm übernommen, vor dem
Versand an eine KI anonymisiert, von der KI geprüft und verfeinert, nach dem Zurückkopieren wieder
ent-anonymisiert und mit Formatierung zurück nach Word kopiert. Privatdaten verlassen den Computer nie
im Klartext.

## 2. Rahmenbedingungen

| Bedingung | Umsetzung |
|---|---|
| Keine Installation, keine Adminrechte | Eine einzelne HTML-Datei, die per Doppelklick in Chrome oder Edge läuft. Kein Server, keine Bibliotheken aus dem Internet. |
| Kein Datenabfluss | Das Programm macht keine Netzwerkverbindungen (technisch gesperrt). Der Austausch mit der KI geschieht nur über die Zwischenablage. |
| KI frei wählbar | Keine direkte Anbindung. Der Text funktioniert mit jeder Chat-KI. |
| Ein Bediener | Einstellungen und Feldbeschreibungen gelten für einen Bediener. |

## 3. Bildschirmaufbau

Alles auf **einer Seite**, von oben nach unten in der Reihenfolge der Rapportstruktur:

```
┌──────────────────────────────────────────────────────────────────────┐
│ RapportAssistent 01.00.09                                            │
│ [Öffnen] [Speichern] [Speichern unter] [Vor] [Zurück] [Löschen]      │
├──────────────────────────────────────────────────────────────────────┤
│ PRIVATDATEN                                                          │
│ Beschuldigter 1    [Hans Müller       ]  Objekt B1 [ZH 123456  ] [+] │
│ Geschädigter 1     [Anna Keller       ]  Objekt G1 [BE 98765   ] [+] │
│ Auskunftsperson 1  [Peter Frei        ]  Objekt A1 [           ] [+] │
│ Objekt P1          [AG 4567           ]                          [+] │
├──────────────────────────────────────────────────────────────────────┤
│ NOTIZEN                                               [Löschen] [ⓘ] │
│ ┌──────────────────────────────────────────────────────────────────┐ │
│ │ Freier Entwurf ...                                               │ │
│ └─────────────────────────────────────────────────────────────── ◢┘ │
├──────────────────────────────────────────────────────────────────────┤
│ RAPPORT   Rapportart [Unfall          ▾] [✎]                         │
│ [F][K][U] [Ü1][Ü2][Ü3][Normal] [• Liste][1. Liste]          [ⓘ] [⧉] │
│ ┌──────────────────────────────────────────────────────────────────┐ │
│ │ Ausgangslage (Überschrift)                                       │ │
│ │ Der Lenker ‹Hans Müller› fuhr ...                                │ │
│ └─────────────────────────────────────────────────────────────── ◢┘ │
├──────────────────────────────────────────────────────────────────────┤
│ KI                                                                   │
│ Allgemeine KI-Anweisung                                        [▾]  │
│ Anonymisierter Rapport für KI  [Kopieren mit Anweisungen] [Nur Rapport kopieren] │
│ ┌──────────────────────────────────────────────────────────────────┐ │
│ │ === [RAPPORT] === # Ausgangslage ... **[[Beschuldigter 1]]**     │ │
│ └──────────────────────────────────────────────────────────────────┘ │
│ Anonymisierter Rapport von KI                         [Übernehmen]  │
│ ┌──────────────────────────────────────────────────────────────────┐ │
│ │ (Antwort der KI hier einfügen)                                   │ │
│ └──────────────────────────────────────────────────────────────────┘ │
│ Hinweise der KI                                                      │
└──────────────────────────────────────────────────────────────────────┘
 [ⓘ] = Feldbeschreibung   [⧉] = Rapport mit Formatierung nach Word kopieren   [✎] = Rapportarten bearbeiten
 ◢ = Griff zum Verändern der Höhe
```

## 4. Privatdaten

### 4.1 Erfassung

| Zeile | Name (wird anonymisiert) | Objekt (wird anonymisiert, freiwillig) |
|---|---|---|
| Beschuldigter 1, 2, … | voll ausgeschriebener Name | Objekt B1, B2, … |
| Geschädigter 1, 2, … | voll ausgeschriebener Name | Objekt G1, G2, … |
| Auskunftsperson 1, 2, … | voll ausgeschriebener Name | Objekt A1, A2, … |
| Objekt P1, P2, … | – | Objekt ohne dazugehörige Person |

- Jede Person hat **eine Rolle**. Alles Weitere (z. B. dass der Beschuldigte das Fahrzeug lenkte)
  steht im Text; die KI entnimmt es dem Zusammenhang.
- Das **Objekt** ist z. B. das Kennzeichen eines Fahrzeugs. Art, Marke und Farbe stehen im Text und
  werden nicht anonymisiert.
- **[+]** hinter einer Rolle fügt eine weitere Person derselben Rolle hinzu (z. B. Beschuldigter 2
  mit Objekt B2).
- Die **Nummern bleiben fest**: Wird Beschuldigter 1 gelöscht, bleibt der andere Beschuldigter 2. So
  verwechselt die KI in einem fortgesetzten Chat keine Personen.

### 4.2 Platzhalter

```
[[Beschuldigter 1]]  [[Objekt B1]]
[[Geschädigter 1]]   [[Objekt G1]]
[[Auskunftsperson 1]] [[Objekt A1]]
[[Objekt P1]]
```

`[[Objekt B1]]` gehört zu `[[Beschuldigter 1]]`. Dieses Schema erklärt das Programm der KI einmal
in den festen Regeln. Eine zusätzliche Legende gibt es nicht.

## 5. Notizen und Rapport erfassen

### 5.1 Notizen

Ein Feld für den freien Entwurf, ohne Formatierung. Alles, was hier steht, gehört schlussendlich in
den Rapport. Die Notizen gehen anonymisiert an die KI; die KI arbeitet den Inhalt an der passenden
Stelle in den Rapport ein und meldet unter „Hinweise der KI“, was sie nicht einarbeiten konnte. Die
Notizen selbst bleiben unverändert. „Löschen“ im Kopf des Feldes löscht nur die Notizen nach einer
Rückfrage, z. B. für den nächsten Entwurf. Die Höhe des Feldes lässt sich mit dem Griff unten rechts
verändern.

### 5.2 Rapport

Der Rapport wird in Word geschrieben. Der Bediener kopiert ihn (oder einen Teil) aus Word und fügt ihn
im Feld „Rapport“ direkt unter den Notizen ein. Erhalten bleiben:

- fett, kursiv, unterstrichen
- Überschriften in drei Stufen
- Aufzählungen und nummerierte Listen

Schriftgrösse, Schriftart, Farbe und Abstände werden nicht übernommen: Die KI könnte sie nicht
zuverlässig erhalten, und beim Zurückkopieren sollen die Formatvorlagen des Word-Dokuments gelten.
Tabellen werden zu Absätzen, Bilder, Kommentare und ausgeblendeter Text fallen weg. Die Kapitel sind
die Überschriften im Text; das Programm hat keine eigenen Kapitelfelder mehr.

Über dem Feld liegt eine Formatleiste: F, K, U, Ü1, Ü2, Ü3, Normal, • Liste, 1. Liste. Ctrl+B, Ctrl+I
und Ctrl+U wirken wie in Word. Die Höhe des Feldes lässt sich mit dem Griff unten rechts verändern.
Überschriften werden automatisch nummeriert (1, 1.1, 1.1.1); fehlt eine Stufe, steht dort 0 (1.0.1).

### 5.3 Erkennen von Privatdaten (Notizen und Rapport)

1. **Vorschlag beim Tippen:** Ab dem dritten passenden Buchstaben erscheint eine Liste („Mül…“ →
   *Hans Müller – Beschuldigter 1*). Mit Tab oder Enter übernehmen.
2. **Tippfehler-Erkennung:** Wörter, die einem erfassten Namen oder Objekt ähnlich, aber nicht gleich
   sind („Hans Müler“, „ZH 12345“), werden rot unterstrichen. Ein Klick ersetzt sie. Das gilt auch
   für Namen, die aus Word eingefügt wurden.
3. **Nicht erfasste Kennzeichen** werden markiert mit dem Angebot „als Objekt erfassen“.

### 5.4 Daten-Chips

Ein übernommener Vorschlag erscheint farbig hinterlegt: `‹Hans Müller›`. Das Programm weiss bei jedem
Chip genau, welcher Eintrag der Privatdaten gemeint ist; daraus wird beim Export sicher
`[[Beschuldigter 1]]`. Die Rücktaste löscht den Chip als Ganzes. Wird der Name in den Privatdaten
korrigiert, ändert er sich überall. Ein Chip übernimmt die Formatierung des ersetzten Textes (z. B.
fett). Beim Kopieren nach Word wird der Chip zu normalem Text ohne Hervorhebung.

### 5.5 Allgemeine KI-Anweisung und Feldbeschreibungen

- **Allgemeine KI-Anweisung** (im Bereich KI): was der Bediener von der KI generell erwartet. Beim
  ersten Start steht ein Vorschlag im Feld (sachlich, neutral, Schweizer Rechtschreibung, Aussagen in
  indirekter Rede, leere Kapitel bleiben leer). Zeitform und Erzählperspektive legt der Bediener dort
  selbst fest.
- **Feldbeschreibung [ⓘ]** bei den Notizen und beim Rapport: was in dieses Feld gehört.
- **Rapportart** neben der Überschrift „Rapport“: Auswahl der Art des Rapports (z. B. Unfall,
  Einbruch, Schadenmeldung). Jede Rapportart hat eine eigene KI-Anweisung, die bei „Kopieren mit
  Anweisungen“ nach der allgemeinen KI-Anweisung mitgeht. Mit [✎] bearbeitet der Bediener Name und
  KI-Anweisung, erstellt neue Rapportarten oder löscht sie. Der Rapport speichert die gewählte
  Rapportart.
- Allgemeine KI-Anweisung, Feldbeschreibungen und Rapportarten gelten für alle Rapporte und bleiben
  nach „Löschen“ erhalten.

## 6. Anonymisierter Rapport für KI

Das Feld zeigt laufend den anonymisierten Text: Notizen und Rapport mit Markierungen. Die
Formatierung steht als Auszeichnung im Text, die jede Chat-KI kennt.

```
=== [NOTIZEN] ===
[[Beschuldigter 1]] fuhr mit dem PW [[Objekt B1]] ...
=== [RAPPORT] ===
# Ausgangslage
Um 14:20 Uhr meldete **[[Auskunftsperson 1]]** ...
- erster Punkt
```

| Formatierung | Auszeichnung |
|---|---|
| Überschrift 1 / 2 / 3 | `# `, `## `, `### ` am Zeilenanfang |
| Aufzählung / nummerierte Liste | `- ` / `1. ` am Zeilenanfang |
| fett / kursiv / unterstrichen | `**fett**`, `*kursiv*`, `<u>unterstrichen</u>` |

Zwei Kopier-Buttons:

| Button | Wann | Kopiert |
|---|---|---|
| Kopieren mit Anweisungen | Neuer Chat mit der KI | Feste Regeln, allgemeine KI-Anweisung, Feldbeschreibungen, Feldinhalt |
| Nur Rapport kopieren | Chat wird fortgesetzt | Hinweiszeile und nur die Felder (Notizen, Rapport), die seit der letzten Übernahme geändert wurden |

Die **festen Regeln** erklären der KI das Platzhalter-Schema und verlangen:

- Platzhalter und Markierungen unverändert lassen; Pronomen (er, sie) nur, wenn das Geschlecht aus dem
  Text klar ist.
- Die Notizen in den Rapport einarbeiten; immer den ganzen Rapport zurückgeben, Gliederung und
  Überschriften beibehalten. Überschriften ohne Nummern; die Nummern setzt das Programm.
- Nichts erfinden. Fehlende oder unklare Angaben und nicht eingearbeitete Notizen am Ende unter
  `=== [HINWEISE] ===` auflisten.
- Nur die oben genannten Auszeichnungen verwenden und beibehalten; ein Absatz pro Zeile; neue Listen
  nur, wenn sie verlangt werden.

Die festen Regeln kann der Bediener nicht ändern, damit die Übernahme der Antwort immer funktioniert.

Steht noch ein erfasster Name oder ein ähnliches Wort als normaler Text im Rapport, erscheint über dem
Feld eine Warnung mit der Stelle, und beide Buttons sind gesperrt. Der Bediener wandelt die Stelle in
einen Daten-Chip um oder markiert sie mit „kein Privatdatum“.

## 7. Anonymisierter Rapport von KI

1. Antwort der KI in das Feld einfügen, „Übernehmen“ drücken.
2. Das Programm ersetzt den Inhalt des Feldes „Rapport“ durch den Rapport der Antwort, macht aus den
   Auszeichnungen wieder Formatierung und ersetzt die Platzhalter durch Daten-Chips.
3. **Kontrolle:**
   - Platzhalter fehlt → Warnung beim Rapport
   - Unbekannter Platzhalter (z. B. `[[Beschuldigter 9]]`) → Fehler, Rapport wird nicht übernommen
   - Leicht veränderter Platzhalter (`[Beschuldigter 1]`, `[[Beschuldigte 1]]`) → wird korrigiert, mit Hinweis
   - Kein Rapport in der Antwort → Warnung, Rapport bleibt unverändert
4. Ein geänderter Rapport wird mit einem Rand markiert; „Änderungen anzeigen“ zeigt alten und neuen
   Text; „Original wiederherstellen“ bringt den Stand vor der Übernahme zurück.
5. Die Hinweise der KI erscheinen unter „Hinweise der KI“.
6. Das Feld „Anonymisierter Rapport von KI“ wird geleert und ist bereit für die nächste Antwort.
   Wurde keine Markierung gefunden, bleibt der Text im Feld.

## 8. Zurück und Vor

Wie in Word: „Zurück“ (Ctrl+Z) macht die letzte Änderung rückgängig, „Vor“ (Ctrl+Y) stellt sie wieder
her. Das gilt für alles auf der Seite: Text, Daten-Chips, Privatdaten, Notizen und die Übernahme der
KI-Antwort. Die ganze Übernahme ist ein Schritt; einmal „Zurück“ stellt den Rapport vor der KI wieder
her. Zusätzlich kann der Rapport mit „Original wiederherstellen“ zurückgesetzt werden.

## 9. Übertrag nach Word

- Der Kopier-Button [⧉] im Kopf des Feldes „Rapport“ kopiert den ganzen Rapport.
- Kopiert wird mit Formatierung (fett, kursiv, unterstrichen, Überschriften, Listen), aber ohne
  Schriftart und Schriftgrösse, damit Word die Formatvorlagen des Dokuments verwendet. Namen und
  Objekte sind ausgeschrieben, ohne jede Hervorhebung.
- Die Überschriften erhalten ihre Nummer als Text.
- Ein markierter Teil kann mit Ctrl+C ebenso kopiert werden.
- Ein kopierter Rapport wird mit einem Haken markiert.

## 10. Öffnen, Speichern, Löschen

| Button | Wirkung |
|---|---|
| Öffnen | Lädt eine gespeicherte Rapportdatei |
| Speichern | Speichert in die geöffnete Datei; ist keine geöffnet, wie „Speichern unter“ |
| Speichern unter | Fragt nach einem neuen Dateinamen |
| Löschen | Löscht Rapport, Notizen, Privatdaten und KI-Felder nach Rückfrage. Allgemeine KI-Anweisung und Feldbeschreibungen bleiben. |

Zusätzlich speichert das Programm den Zwischenstand automatisch im Browser, damit nichts verloren
geht, wenn das Fenster zugeht. Die allgemeine KI-Anweisung und die Feldbeschreibungen lassen sich als
Datei sichern.

## 11. Änderungsverlauf

| Datum | Kürzel | Änderung |
|---|---|---|
| 20261113 | CldSCS | Erster Entwurf |
| 20261113 | CldSCS | Antworten des Bedieners eingearbeitet: eine Seite ohne Reiter, Rückgängig/Wiederholen, nur Name und Kennzeichen anonymisiert, Kopieren pro Kapitel ohne Formatierung |
| 20261113 | CldSCS | Begriff „Privatdaten“; Rolle im Platzhalter; Fahrzeug mit Lenker; Eingabefeld für jedes Kapitel; allgemeine KI-Anweisung |
| 20261113 | CldSCS | Eine Rolle pro Person; feste Platzhalter-Nummern; zweiter Kopier-Button „Nur Rapport kopieren“ |
| 20261114 | CldSCS | Seitenaufbau gemäss Rapportstruktur (Kopfzeile, Privatdaten, Notizen, KI, Kapitel); Rollen Beschuldigter, Geschädigter, Auskunftsperson mit Objekt; Objekt P; kein Lenker, kein Geschlecht, keine Legende; Notizen gehen an die KI |
| 20261114 | CldSCS | Feste Regeln für die KI und Vorschlagstext der allgemeinen KI-Anweisung; nicht zuordenbare Notizen unter „Hinweise der KI“ |
| 20261114 | CldSCS | Hauptkapitel und Kapitel mit Unterkapiteln ohne Eingabefeld |
| 20261114 | CldSCS | „Nur Rapport kopieren“ nur mit geänderten Feldern; KI gibt nur geänderte Kapitel zurück |
| 20261116 | CldSCS | Neues Konzept nach Rückmeldung des Key Users: Rapport in Word; ein Feld „Rapport“ mit Formatierung unter den Notizen statt der Kapitelfelder; Formatierung als Auszeichnung an die KI; KI gibt den ganzen Rapport zurück; Übertrag nach Word mit Formatierung; Höhe von Notizen und Rapport einstellbar |
| 20261116 | CldSCS | Rapportart neben „Rapport“ mit eigener KI-Anweisung; Rapportarten bearbeiten, neu erstellen, löschen |
| 20261116 | CldSCS | Überschriften automatisch nummeriert; nach Word mit Nummer, an die KI ohne Nummer |
