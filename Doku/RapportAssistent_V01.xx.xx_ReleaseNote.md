# RapportAssistent – Release Note

| | |
|---|---|
| Projekt | RapportAssistent |
| Produkt | Programm zum Anonymisieren von Polizeirapporten für die Prüfung durch eine KI |
| Programmversion | 01.00.11 (Prototyp, noch nicht freigegeben) |
| Dokumentversion | 0.17 |
| Datum | 20261116 |

## Änderungsverlauf des Dokuments

| Version | Datum | Kürzel | Änderung | Programmversion |
|---|---|---|---|---|
| 0.18 | 20261116 | CldSCS | Beim Einfügen werden Privatdaten, die genau passen, ohne Rückfrage durch Daten-Chips ersetzt | 01.00.12 (Prototyp) |
| 0.17 | 20261116 | CldSCS | Überschriften im Rapport automatisch nummeriert (1, 1.1, 1.1.1); Nummern beim Kopieren nach Word als Text | 01.00.11 (Prototyp) |
| 0.16 | 20261116 | CldSCS | Neue Funktion Rapportart: Auswahl neben „Rapport“, eigene KI-Anweisung pro Rapportart, Rapportarten bearbeiten, neu erstellen und löschen | 01.00.10 (Prototyp) |
| 0.15 | 20261116 | CldSCS | Neues Konzept: ein Feld „Rapport“ mit Formatierung (aus Word einfügen, nach Word kopieren) statt der Kapitelfelder; Formatierung geht als Auszeichnung an die KI, die KI gibt den ganzen Rapport zurück; Höhe von Notizen und Rapport einstellbar | 01.00.09 (Prototyp) |
| 0.14 | 20261114 | CldSCS | Start im App-Modus von Edge oder Chrome; Button „Info“ zur Synchronisierung der Zwischenablage | 01.00.08 (Prototyp) |
| 0.13 | 20261114 | CldSCS | Rechtschreibprüfung des Browsers in allen Feldern ausgeschaltet | 01.00.07 (Prototyp) |
| 0.12 | 20261114 | CldSCS | Begriff „Löschen“ statt „Clear“ und „Leeren“ | 01.00.06 (Prototyp) |
| 0.11 | 20261114 | CldSCS | „Nur Rapport kopieren“ kopiert nur die seit der letzten Übernahme geänderten Felder; die KI gibt nur geänderte Kapitel zurück | 01.00.05 (Prototyp) |
| 0.10 | 20261114 | CldSCS | Button „Leeren“ bei den Notizen; „Übernehmen“ leert das Feld „Anonymisierter Rapport von KI“ | 01.00.04 (Prototyp) |
| 0.9 | 20261114 | CldSCS | Auch „Angetroffene Situation“ und „Fahrzeug und Spuren“ nur als Überschrift; KI erhält die Gliederung | 01.00.03 (Prototyp) |
| 0.8 | 20261114 | CldSCS | Hauptkapitel (Ausgangslage, Ermittlungen, Ergebnis) nur noch als Überschrift ohne Eingabefeld | 01.00.02 (Prototyp) |
| 0.7 | 20261114 | CldSCS | Kapitelmarkierungen ohne Nummer in der KI-Antwort werden erkannt | 01.00.01 (Prototyp) |
| 0.6 | 20261114 | CldSCS | Prototyp umgesetzt: Bedienung und Meldungen aller Funktionen ergänzt; Einschränkungen des Prototyps nachgeführt (Ctrl+Z gesperrt, Öffnen ohne Rückfrage, nicht erfasste Kennzeichen sperren den Export nicht); Sicherung der Einstellungen als Datei im Prototyp nicht vorhanden | 01.00.00 (Prototyp) |
| 0.5 | 20261114 | CldSCS | Version 01.00.00 als Prototyp; Einschränkungen des Prototyps; Speichern als Download, falls nötig | 01.00.00 (Prototyp) |
| 0.4 | 20261114 | CldSCS | Vorschlagstext der allgemeinen KI-Anweisung; nicht zuordenbare Notizen unter „Hinweise der KI“ | 01.00.00 (in Arbeit) |
| 0.3 | 20261114 | CldSCS | Seitenaufbau gemäss Rapportstruktur; Rollen mit Objekt; Notizen; Kopfzeile Öffnen / Speichern / Speichern unter / Vor / Zurück / Clear | 01.00.00 (in Arbeit) |
| 0.2 | 20261113 | CldSCS | Zwei Kopier-Buttons für den Export; eine Rolle pro Person | 01.00.00 (in Arbeit) |
| 0.1 | 20261113 | CldSCS | Dokument erstellt, Inhalt gemäss Konzept | 01.00.00 (in Arbeit) |

## Inhaltsverzeichnis

1. [Version 01.00.00](#1-version-010000)

---

## 1. Version 01.00.00

### 1.1 Übersicht

REF: CldSCS 20261114

Erste Version, als Prototyp für die Prüfung durch den Key User. Der Rapport wird in Word geschrieben.
Der Bediener erfasst die Privatdaten (Beschuldigte, Geschädigte, Auskunftspersonen und Objekte),
entwirft in den Notizen und fügt den Rapport aus Word in das Feld „Rapport“ ein; fett, kursiv,
unterstrichen, Überschriften und Listen bleiben erhalten. Das Programm erkennt Namen und Objekte beim
Tippen und schlägt sie vor. Der Rapport wird anonymisiert in die Zwischenablage kopiert, in einer
beliebigen Chat-KI geprüft, zurückkopiert und automatisch wieder ent-anonymisiert. Danach wird er mit
Formatierung zurück nach Word kopiert.

Das Programm ist eine einzelne HTML-Datei. Es braucht keine Installation und keine Adminrechte und
läuft in Chrome und Edge. Es stellt keine Verbindung ins Internet her. Gestartet wird es mit
„RapportAssistent_Start.cmd“ in einem eigenen Fenster ohne Erweiterungen (siehe Service).

### 1.2 Neue Optionen

Keine.

### 1.3 Neue Einstellungen

| Einstellung | Bedeutung |
|---|---|
| Allgemeine KI-Anweisung | Text, der jedem Export „Kopieren mit Anweisungen“ mitgegeben wird |
| Feldbeschreibungen | Beschreibung für die Felder „Notizen“ und „Rapport“, was darin enthalten sein muss |
| Rapportarten | Liste der Rapportarten (z. B. Unfall, Einbruch, Schadenmeldung) mit je einer KI-Anweisung |

Die Einstellungen gelten für alle Rapporte und sind im Browser gespeichert. Die Sicherung als Datei
fehlt im Prototyp.

### 1.4 Funktionen

#### 1.4.1 Privatdaten

- **Status:** Prototyp, noch nicht getestet
- **Zweck:** Alle Namen und Objekte vor dem Schreiben erfassen, damit sie sicher ersetzt werden.
- **Funktionsbeschreibung:** Je eine Zeile für Beschuldigter, Geschädigter und Auskunftsperson mit Name
  und freiwilligem Objekt (z. B. Kennzeichen). Zeilen „Objekt P“ für Objekte ohne Person. [+] fügt eine
  weitere Zeile derselben Rolle hinzu. Eine Änderung wirkt sofort überall im Rapport. Die Nummern
  bleiben fest: wird Beschuldigter 1 gelöscht, bleibt der andere Beschuldigter 2.
- **Bedienung:** Bereich „Privatdaten“ oben auf der Seite; [+] für eine weitere Zeile, ✕ löscht die
  Zeile. [Screenshot-Platzhalter]
- **Hinweise zur Anwendung:** Namen immer voll ausgeschrieben erfassen. Pro Person nur eine Rolle.
  Wird ein Eintrag gelöscht, der im Rapport vorkommt, werden seine Daten-Chips zu normalem Text; der
  Export bleibt gesperrt, bis diese Stellen bereinigt sind.
- **Meldungen:**
  - „Gleicher Name in mehreren Zeilen: … (…). Eine Rolle pro Person.“
  - „Gleiches Objekt in mehreren Zeilen: … (…).“
  - Rückfrage: „… wird im Rapport verwendet. Trotzdem löschen? Die Daten-Chips werden zu normalem
    Text und sperren den Export, bis die Stellen bereinigt sind.“

#### 1.4.2 Notizen

- **Status:** Prototyp, noch nicht getestet
- **Zweck:** Den Rapport frei entwerfen, bevor der Inhalt in den Rapport eingearbeitet wird.
- **Funktionsbeschreibung:** Eingabefeld mit derselben Erkennung wie der Rapport, ohne Formatierung.
  Die Notizen gehen anonymisiert an die KI, welche den Inhalt an der passenden Stelle in den Rapport
  einarbeitet.
- **Bedienung:** Feld „Notizen“. „Löschen“ im Kopf des Feldes löscht die Notizen nach einer Rückfrage.
  Die Höhe des Feldes lässt sich mit dem Griff unten rechts verändern. [Screenshot-Platzhalter]
- **Hinweise zur Anwendung:** Die Übernahme der KI-Antwort verändert die Notizen nicht. Dieses
  „Löschen“ betrifft nur die Notizen. Text aus anderen Programmen wird ohne Formatierung eingefügt;
  aus dem Rapport kopierter Text behält seine Daten-Chips. Nach dem Neuladen der Seite hat das Feld
  wieder die Anfangshöhe.
- **Meldungen:**
  - Rückfrage: „Notizen löschen? Rapport, Privatdaten und KI-Felder bleiben erhalten.“

#### 1.4.3 Rapport erfassen

- **Status:** Prototyp, noch nicht getestet
- **Zweck:** Den Rapport aus Word mit seiner Formatierung übernehmen und bearbeiten, ohne dass falsch
  geschriebene Namen unerkannt bleiben.
- **Funktionsbeschreibung:** Ein Feld „Rapport“ direkt unter den Notizen. Beim Einfügen aus Word
  bleiben fett, kursiv, unterstrichen, Überschriften (drei Stufen) sowie Aufzählungen und nummerierte
  Listen erhalten. Schriftgrösse, Schriftart, Farbe und Abstände werden nicht übernommen; Tabellen
  werden zu Absätzen, Bilder fallen weg. Ausgeblendeter Text und Kommentare aus Word werden nicht
  übernommen. Vorschläge ab dem dritten Buchstaben; Namen oder Objekte als normaler Text und ähnliche
  Schreibweisen werden rot unterstrichen; nicht erfasste Kennzeichen werden orange markiert.
  Übernommene Namen und Objekte erscheinen als farbige Daten-Chips. Beim Einfügen (Ctrl+V oder
  Ziehen) werden Namen, Vornamen, Nachnamen und Objekte, die genau den Privatdaten entsprechen, ohne
  Rückfrage durch Daten-Chips ersetzt; ähnliche Schreibweisen und nicht erfasste Kennzeichen bleiben
  zur Entscheidung markiert. Überschriften werden automatisch
  nummeriert (1, 1.1, 1.1.1); die Nummer ist nicht Teil des Textes und passt sich bei jeder Änderung
  sofort an. Fehlt eine Stufe, steht dort 0 (Überschrift 3 direkt nach Überschrift 1: 1.0.1). Die KI
  erhält die Überschriften ohne Nummer.
- **Bedienung:** Rapport in Word markieren, kopieren und im Feld „Rapport“ einfügen (Ctrl+V).
  Formatleiste über dem Feld: F (fett), K (kursiv), U (unterstrichen), Ü1, Ü2, Ü3 (Überschrift),
  Normal (normaler Absatz), • Liste, 1. Liste (nochmals klicken schaltet die Liste aus). Ctrl+B, Ctrl+I
  und Ctrl+U wie F, K und U. Vorschlag mit Pfeiltasten wählen, mit Tab oder Enter übernehmen, Esc
  schliesst die Liste. Klick auf eine markierte Stelle öffnet die Auswahl „Ersetzen durch ‹…›“,
  „Als Objekt … erfassen“ oder „Kein Privatdatum“. Die Höhe des Feldes lässt sich mit dem Griff unten
  rechts verändern. [Screenshot-Platzhalter]
- **Hinweise zur Anwendung:** Die Rücktaste löscht einen Daten-Chip als Ganzes. Ein Daten-Chip
  übernimmt die Formatierung des ersetzten Textes. Wird Text innerhalb des Programms kopiert, bleiben
  die Daten-Chips erhalten. „Kein Privatdatum“ gilt für dieses Wort im ganzen Rapport. Kennzeichen
  werden nur in Grossbuchstaben erkannt (z. B. „ZH 123456“). Die Markierungen erscheinen kurz nach
  einer Tipp-Pause. Die Rechtschreibprüfung des Browsers ist ausgeschaltet, damit kein Text an Google
  oder Microsoft gesendet wird; die Rechtschreibung korrigiert die KI.
- **Meldungen:** „Zurück“ und „Vor“ sind im Prototyp nicht verfügbar. (bei Ctrl+Z oder Ctrl+Y)
  - „1 Privatdatum beim Einfügen durch einen Daten-Chip ersetzt.“ / „n Privatdaten beim Einfügen
    durch Daten-Chips ersetzt.“ (nach dem Einfügen)

#### 1.4.4 Feldbeschreibungen und allgemeine KI-Anweisung

- **Status:** Prototyp, noch nicht getestet
- **Zweck:** Der KI mitteilen, was generell und pro Feld erwartet wird.
- **Funktionsbeschreibung:** Feld „Allgemeine KI-Anweisung“ im Bereich KI (aufklappbar); Schaltfläche
  [ⓘ] bei den Notizen und beim Rapport für die Feldbeschreibung. Beides bleibt nach „Löschen“
  erhalten.
- **Bedienung:** „Allgemeine KI-Anweisung“ anklicken zum Aufklappen; [ⓘ] öffnet das Feld der
  Feldbeschreibung. [Screenshot-Platzhalter]
- **Hinweise zur Anwendung:** Eine farbige Schaltfläche [ⓘ] zeigt, dass eine Beschreibung erfasst ist.
  Die allgemeine KI-Anweisung enthält beim ersten Start einen Vorschlag. Zeitform und Erzählperspektive
  des Rapports dort selbst ergänzen. Wird der Text ganz gelöscht, bleibt das Feld leer.
  Feldbeschreibungen der früheren Kapitelfelder werden nicht mehr verwendet.
- **Meldungen:** keine

#### 1.4.5 Anonymisierter Rapport für KI

- **Status:** Prototyp, noch nicht getestet
- **Zweck:** Den Rapport ohne Privatdaten an eine KI übergeben.
- **Funktionsbeschreibung:** Das Feld zeigt laufend Notizen und Rapport mit Platzhaltern wie
  `[[Beschuldigter 1]]` und `[[Objekt B1]]`. Die Formatierung steht als Auszeichnung im Text:
  `# Überschrift`, `- Aufzählung`, `1. nummerierte Liste`, `**fett**`, `*kursiv*`,
  `<u>unterstrichen</u>`. „Kopieren mit Anweisungen“ kopiert zusätzlich die Regeln, die allgemeine
  KI-Anweisung, die gewählte Rapportart mit ihrer KI-Anweisung und die Feldbeschreibungen; „Nur Rapport kopieren“ nur die Felder (Notizen, Rapport),
  die seit der letzten Übernahme der KI-Antwort geändert wurden (vor der ersten Übernahme beide). Ein
  Rapport, der wegen eines Fehlers nicht übernommen wurde, wird wieder mitgeschickt.
- **Bedienung:** „Kopieren mit Anweisungen“ für einen neuen Chat, „Nur Rapport kopieren“ für einen
  fortgesetzten Chat; danach in der KI einfügen. [Screenshot-Platzhalter]
- **Hinweise zur Anwendung:** Steht noch ein Name oder ein ähnliches Wort als normaler Text im
  Rapport, sind beide Buttons gesperrt und die Stellen sind über dem Feld aufgelistet. Mit
  „Anzeigen“ springt das Programm zur Stelle; dort in einen Daten-Chip umwandeln oder als „kein
  Privatdatum“ markieren. Leere Absätze werden nicht an die KI geschickt.
- **Meldungen:**
  - „Anonymisierter Rapport in die Zwischenablage kopiert.“
  - „Geänderte Felder in die Zwischenablage kopiert: ….“
  - „Keine Änderungen seit der letzten Übernahme. Es wurde nichts kopiert.“
  - „Export gesperrt: Privatdaten als normaler Text gefunden. Stelle in einen Daten-Chip umwandeln
    oder als „kein Privatdatum“ markieren.“
  - „Kopieren in die Zwischenablage nicht möglich.“

#### 1.4.6 Anonymisierter Rapport von KI

- **Status:** Prototyp, noch nicht getestet
- **Zweck:** Den verbesserten Rapport mit den echten Namen und der Formatierung übernehmen.
- **Funktionsbeschreibung:** Die KI gibt immer den ganzen Rapport zurück. „Übernehmen“ ersetzt den
  Inhalt des Feldes „Rapport“; Platzhalter werden durch Namen und Objekte ersetzt, die Auszeichnungen
  wieder zu Formatierung. Fehlende, unbekannte oder veränderte Platzhalter werden gemeldet. Ein
  geänderter Rapport hat einen violetten Rand und die Marke „Von KI übernommen“.
- **Bedienung:** Antwort in das Feld einfügen, „Übernehmen“. Beim Rapport zeigt „Änderungen anzeigen“
  den Text vorher und nachher; „Original wiederherstellen“ setzt den Rapport auf den Stand vor der
  letzten Übernahme zurück. [Screenshot-Platzhalter]
- **Hinweise zur Anwendung:** Die Hinweise der KI erscheinen unter „Hinweise der KI“, ebenso Notizen,
  die die KI nicht in den Rapport einarbeiten konnte. Ein Rapport mit unbekanntem Platzhalter wird
  nicht übernommen. Übliche Abweichungen der KI (Markierungszeile ohne Klammern, andere Listenzeichen,
  Leerzeilen, Codeblock) werden toleriert. Leere Absätze des Rapports fehlen nach der Übernahme. Nach
  „Übernehmen“ ist das Feld leer und bereit für die nächste Antwort; die Meldungen bleiben darunter
  stehen. Ist das Feld leer oder fehlen die Markierungszeilen, bleibt der Text im Feld.
- **Meldungen:**
  - „KI-Antwort übernommen: Rapport geändert.“ / „KI-Antwort übernommen: Rapport unverändert.“
  - „Keine Markierungszeile gefunden. Es wurde nichts übernommen.“
  - „Das Feld „Anonymisierter Rapport von KI“ ist leer.“
  - „Text vor der ersten Markierungszeile wurde nicht übernommen.“
  - „Kein Block === [RAPPORT] === in der Antwort. Der Rapport bleibt unverändert.“
  - „Unbekannter Block […] in der Antwort: nicht übernommen.“
  - „Block […] kommt mehrmals vor: nur der erste wurde übernommen.“
  - „Rapport nicht übernommen wegen Fehler.“ / „Warnungen beim Rapport.“
  - Beim Rapport: „Unbekannter Platzhalter …: Rapport nicht übernommen.“, „Platzhalter … fehlt in
    der Antwort.“, „Platzhalter korrigiert: … → …“, „Markierungszeile „…“ als […] erkannt.“

#### 1.4.7 Zurück und Vor

- **Status:** im Prototyp nicht vorhanden
- **Zweck:** Änderungen zurücknehmen, vor allem nicht gewünschte Änderungen der KI.
- **Funktionsbeschreibung:** Geplant wie in Word, für alle Änderungen auf der Seite. Im Prototyp sind
  die Schaltflächen grau; der Rapport kann mit „Original wiederherstellen“ auf den Stand vor der KI
  zurückgesetzt werden.
- **Bedienung:** Schaltflächen „Zurück“ und „Vor“, Ctrl+Z und Ctrl+Y (im Prototyp gesperrt).
- **Hinweise zur Anwendung:** -
- **Meldungen:** „„Zurück“ und „Vor“ sind im Prototyp nicht verfügbar.“

#### 1.4.8 Übertrag nach Word

- **Status:** Prototyp, noch nicht getestet
- **Zweck:** Den fertigen Rapport zurück in den Word-Rapport übertragen.
- **Funktionsbeschreibung:** Kopiert den ganzen Rapport mit ausgeschriebenen Namen und Objekten und mit
  Formatierung (fett, kursiv, unterstrichen, Überschriften, Listen), ohne Hervorhebung der Daten-Chips.
  Schriftart und Schriftgrösse werden nicht mitgegeben, damit Word die Formatvorlagen des Dokuments
  verwendet. Programme ohne Formatierung erhalten reinen Text. Die Überschriften erhalten ihre Nummer
  als Text (z. B. „1.2 Angetroffene Situation“), auch in einem kopierten Teil des Rapports.
- **Bedienung:** Schaltfläche [⧉] im Kopf des Feldes „Rapport“, danach in Word einfügen. Auch ein
  markierter Teil des Rapports kann mit Ctrl+C mit Formatierung kopiert werden.
- **Hinweise zur Anwendung:** „✓ kopiert“ zeigt, dass der Rapport kopiert wurde. Die Marke
  verschwindet, sobald sich der Text ändert.
- **Meldungen:** „Rapport mit Formatierung in die Zwischenablage kopiert.“

#### 1.4.9 Öffnen, Speichern, Löschen

- **Status:** Prototyp, noch nicht getestet
- **Zweck:** Einen Rapport über mehrere Sitzungen bearbeiten, ohne Daten zu verlieren.
- **Funktionsbeschreibung:** „Öffnen“ lädt eine Rapportdatei, „Speichern“ schreibt in die geöffnete
  Datei, „Speichern unter“ fragt nach einem neuen Namen. Zwischenstand automatisch im Browser; beim
  nächsten Start wird die Wiederherstellung angeboten. „Löschen“ in der Kopfzeile löscht Rapport, Notizen, Privatdaten
  und KI-Felder nach Rückfrage; Einstellungen bleiben.
- **Bedienung:** Schaltflächen in der Kopfzeile; der Name der geöffneten Datei steht neben der
  Versionsnummer.
- **Hinweise zur Anwendung:** Die Rapportdatei enthält Privatdaten im Klartext. Sie gehört nur in
  einen geschützten Ordner. „Öffnen“ ersetzt den aktuellen Rapport ohne Rückfrage: vorher speichern.
  Eine Rapportdatei der Version 01.00.08 oder älter wird umgewandelt: jedes Kapitel mit Text erscheint
  mit seiner Überschrift (z. B. „Personen“, automatisch nummeriert) und den übergeordneten Überschriften im Feld
  „Rapport“; leere Kapitel fallen weg.
- **Meldungen:**
  - „Rapport geöffnet: …“, „Rapport gespeichert: …“, „Rapport als Download gespeichert: …“
  - „Die Datei ist kein gültiger Rapport. Der aktuelle Rapport bleibt unverändert.“
  - „Die Datei wurde mit der neueren Programmversion … gespeichert. Angaben, die diese Version nicht
    kennt, gehen beim Speichern verloren.“
  - „Schreiben in die Datei nicht erlaubt. Der Rapport wurde nicht gespeichert.“
  - „Ein automatisch gespeicherter Zwischenstand vom … ist vorhanden.“ mit „Wiederherstellen“ /
    „Verwerfen“; danach „Zwischenstand wiederhergestellt.“
  - Rückfrage: „Rapport, Notizen, Privatdaten und KI-Felder löschen? Allgemeine KI-Anweisung,
    Rapportarten und Feldbeschreibungen bleiben erhalten.“; danach „Rapport gelöscht. Allgemeine
    KI-Anweisung, Rapportarten und Feldbeschreibungen sind erhalten.“

#### 1.4.10 Info

- **Status:** Prototyp, noch nicht getestet
- **Zweck:** Den Bediener darauf hinweisen, dass kopierter Text nicht an Microsoft gesendet werden darf.
- **Funktionsbeschreibung:** „Info“ in der Kopfzeile öffnet einen Hinweis: Das Programm kopiert über
  die Windows-Zwischenablage. Ist deren Synchronisierung eingeschaltet, wird jeder kopierte Text an
  Microsoft gesendet. Das Programm kann diese Windows-Einstellung nicht selbst prüfen.
- **Bedienung:** „Info“ öffnet den Hinweis; „Schliessen“, Esc oder ein Klick neben den Hinweis
  schliesst ihn. Ausschalten in Windows: Einstellungen → System → Zwischenablage → „Auf allen
  Geräten synchronisieren“.
- **Meldungen:** keine

#### 1.4.11 Rapportart

- **Status:** Prototyp, noch nicht getestet
- **Zweck:** Der KI je nach Art des Rapports (z. B. Unfall, Einbruch, Schadenmeldung) passende
  Anweisungen mitgeben, ohne sie bei jedem Rapport neu zu schreiben.
- **Funktionsbeschreibung:** Neben der Überschrift „Rapport“ steht die Auswahl „Rapportart“. Jede
  Rapportart hat einen Namen und eine eigene KI-Anweisung. „Kopieren mit Anweisungen“ gibt der KI
  nach der allgemeinen KI-Anweisung die gewählte Rapportart und ihre KI-Anweisung mit. Beim ersten
  Start sind die Rapportarten Unfall, Einbruch und Schadenmeldung mit einem Vorschlag vorhanden. Die
  Rapportarten gelten für alle Rapporte; der Rapport speichert nur die gewählte Rapportart.
- **Bedienung:** Rapportart in der Liste wählen. [✎] öffnet das Feld zum Bearbeiten der gewählten
  Rapportart: „Name der Rapportart“, „KI-Anweisung der Rapportart“, „Neue Rapportart“ und
  „Rapportart löschen“. [Screenshot-Platzhalter]
- **Hinweise zur Anwendung:** Eine farbige Schaltfläche [✎] zeigt, dass die gewählte Rapportart eine
  KI-Anweisung hat. „Nur Rapport kopieren“ schickt die Rapportart nicht mit: nach einem Wechsel der
  Rapportart „Kopieren mit Anweisungen“ verwenden. Ein Rapport mit einer gelöschten oder auf diesem PC
  nicht vorhandenen Rapportart zeigt „… (nicht vorhanden)“; die KI erhält dann nur den Namen.
  „Löschen“ in der Kopfzeile setzt die Rapportart auf „– keine –“, die Liste bleibt.
- **Meldungen:**
  - „Bitte einen Namen eingeben.“, „Eine Rapportart mit diesem Namen gibt es schon.“
  - Rückfrage: „Rapportart „…“ mit ihrer KI-Anweisung löschen? Rapporte mit dieser Rapportart
    behalten den Namen, aber ohne Anweisung.“; danach „Rapportart „…“ gelöscht.“

### 1.5 Fehlerbehebungen

Keine (erste Version).

### 1.6 Einschränkungen

- Das Programm ist ein Prototyp. Keine Funktion ist bisher vom Bediener getestet.
- Im Prototyp fehlen „Zurück“ und „Vor“ (Ctrl+Z und Ctrl+Y sind in den Textfeldern gesperrt) sowie
  die Sicherung der Einstellungen als Datei. Der Rapport kann mit „Original wiederherstellen“ auf den
  Stand vor der Übernahme der KI-Antwort zurückgesetzt werden.
- Im Rapport bleiben nur fett, kursiv, unterstrichen, Überschriften und Listen erhalten. Leere Absätze
  gehen bei der Übernahme der KI-Antwort verloren.
- Wie Word die kopierten Absätze, Überschriften und Listen den Formatvorlagen des offiziellen Rapports
  zuordnet, ist noch nicht geprüft.
- Ob jede KI die Auszeichnungen der Formatierung unverändert zurückgibt, ist noch nicht geprüft.
- Die Höhe von Notizen und Rapport wird nicht gespeichert.
- „Änderungen anzeigen“ zeigt den alten und den neuen Text, ohne die Unterschiede zu markieren.
- Kann der Browser nicht in die geöffnete Datei schreiben, lädt „Speichern“ die Datei herunter.
- Nicht erfasste Kennzeichen werden markiert, sperren den Export aber nicht. Vor dem Kopieren die
  orange markierten Stellen prüfen.
- Die Erkennung ähnlicher Wörter markiert auch gewöhnliche Wörter, die einem Namen gleichen (z. B.
  „frei“ bei einer Person „Frei“ oder „Haus“ bei „Hans“). Diese mit „Kein Privatdatum“ freigeben.
- „Öffnen“ fragt nicht nach, ob der aktuelle Rapport gespeichert ist.
- Eine Person kann nur eine Rolle haben.

### 1.7 Service

- **Start:** „RapportAssistent_Start.cmd“ im selben Ordner wie die HTML-Datei doppelklicken und
  „1“ (Edge) oder „2“ (Chrome) wählen. Für eine Verknüpfung ohne Auswahl wird „edge“ oder „chrome“
  angehängt, z. B. `RapportAssistent_Start.cmd edge`. Das Programm öffnet sich in einem eigenen
  Fenster mit eigenem Browser-Profil: ohne Erweiterungen, ohne Synchronisierung, ohne
  angemeldetes Konto.
- **Einstellungen pro Start-Art:** Allgemeine KI-Anweisung, Rapportarten, Feldbeschreibungen und Zwischenstand
  sind pro Browser-Profil gespeichert. Edge, Chrome und das direkte Öffnen der HTML-Datei haben je
  eigene Einstellungen. Immer auf dieselbe Art starten.
- **Versionsanzeige:** in der Kopfzeile neben dem Programmnamen.
- **Update:** die HTML-Datei am selben Ort durch die neue Version ersetzen. Einstellungen und
  Zwischenstand sind im Browser gespeichert; ob sie auch bei einem anderen Speicherort der Datei
  erhalten bleiben, ist noch nicht geprüft. Wird der Browser-Speicher gelöscht, gehen sie verloren.
- **Dateien:** Rapportdateien `*.rapport.json`. Die Einstellungsdatei
  `RapportAssistent_Einstellungen.json` gibt es im Prototyp noch nicht.
