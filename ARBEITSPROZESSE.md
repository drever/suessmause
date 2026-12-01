# Arbeitsprozesse

*Lebendes Dokument. Stand: 01.12.2026.*

Wie wir in diesem Projekt arbeiten. Beteiligt sind Johannes und Claude.

## Rollen

* **Johannes:** besorgt die Quellen (PDFs, Screenshots), baut und prüft
  lokal (`lake build`), gibt Branches zum Merge frei, entscheidet über Axiome
  und Richtung.
* **Claude:** liest die Quellen, schlägt Axiome und Übersetzungen vor, schreibt
  Lean-Code und Dokumentation, pusht auf Branches und mergt sie nach Freigabe. Claude kann in seiner Umgebung
  kein Lean installieren. Alles, was Claude pusht, ist ungebaut, bis Johannes es
  gebaut hat.

## Grundsätze

* **Keine eigenen Meinungen hineintragen.** Positionen kommen aus Texten oder
  aus Zitaten von außen und werden am Modell geprüft.
* **Erst getrennt formalisieren, dann übersetzen.** Jede Theorie bekommt ihre
  eigene Signatur, bevor wir einen Morphismus suchen. Sonst ist die Parallele
  schon in die Kodierung eingebaut.
* **Struktur ist nicht Abstammung.** Ein Morphismus zeigt Verwandtschaft der
  Struktur, keine Übernahme. Einfluss ist eine historische Frage.
* **Gegenmodelle sind Ergebnisse.** Wo eine Übersetzung scheitert, halten wir das
  als Satz fest.

## Schichten von Annahmen

Jede Aussage im Modell gehört zu genau einer Schicht:

| Schicht | Bedeutung | Beispiel |
|---|---|---|
| Text | Was der Autor sagt, mit Beleg | K1–K5, P1–P3, S1–S5 |
| Paraphrase | Fremde Wiedergabe des Textes | [ES]: Leseprobe in einfacher Sprache |
| Kodierung | Unsere Entscheidungen beim Formalisieren | diskrete Zeit, Allquantor |
| Brücke | Was eine Übersetzung braucht, aber kein Text liefert | B1–B3 |

Paraphrasen sind durch das Original zu ersetzen. Der Abgleich des Vorworts hat
gezeigt, dass [ES] eigene Prognosen hinzufügt.

## Textstellen als Lesarten

Jede Textstelle, auf die sich das Modell stützt, bekommt in
`Kathedrale/Stellen.lean` einen Namen und eine **Lesart**, eine Aussage über
eine Signatur (`Stelle`).

* Ob eine Lesart den Text trifft, prüft man durch Nachlesen. Alles danach ist
  Beweis.
* Mehrere Lesarten derselben Stelle stehen nebeneinander, z. B.
  `sb_k15_stark` und `sb_k15_schwach`. Sätze der Form „A ⇒ B“ ordnen sie.
* Sätze nehmen Lesarten als Hypothesen. An der Signatur eines Satzes sieht man,
  auf welchen Stellen er steht. Ändert man die Lesart, zeigt `lake build`, was
  noch hält.
* Ziel: Die Axiome der Theorien schrittweise als Bündel von Lesarten ausdrücken.

## Quellen und Belege

* **Belegformat:** `[SB, Kapitel, K. n]` für Poschardts *Shitbürgertum*
  (Kindle-Seite), `[ES, S. n]` für die Leseprobe, Seitenzahl der Druckausgabe
  für Schelsky.
* **Screenshots:** kapitelweise, mit sichtbarer Seitenangabe.
* **Urheberrecht:** Das Repo ist öffentlich. Wörtlich übernehmen wir nur kurze
  Zitate, alles andere paraphrasieren wir.

## Ablauf: Kapitel lesen

1. Johannes schickt die Screenshots oder das PDF eines Kapitels.
2. Claude meldet, welche Axiome das Kapitel stützt, verschärft oder widerlegt,
   und welche neuen Kandidaten es gibt.
3. Claude trägt die Belege ein (Kommentare in Lean, README).
4. Johannes entscheidet, welche Kandidaten Axiome werden.

## Ablauf: Zitat von außen prüfen

1. Zitat mit Quelle, Datum und Kontext in
   [NUTZERPERSPEKTIVE.md](NUTZERPERSPEKTIVE.md) festhalten.
2. Die Behauptung in Begriffe des Modells übersetzen.
3. Prüfen, was das Modell dazu sagt, und gegebenenfalls in den Texten
   nachlesen.
4. Ergebnis eintragen: *bestätigt*, *widerspricht*, *erweitert*, *offen*.
5. Wenn nötig: neuen Kandidaten im Lean-Code anlegen.

## Ablauf: Code

1. **Ein Branch pro Aufgabe**, immer von `main` abgezweigt, nicht von einem
   anderen offenen Branch. So entstehen keine Ketten.
2. Claude pusht auf den Branch. Die Commits sind als ungeprüft markiert.
3. Johannes pullt, baut (`lake build`) und prüft. Fehler meldet er zurück,
   Claude behebt sie auf demselben Branch.
4. Läuft alles ohne Fehler und ohne `sorry` durch, gibt Johannes Bescheid, und
   **Claude mergt nach `main`**. Danach beginnt die nächste Aufgabe wieder
   von `main`.

## Qualitätskriterien für Übersetzungen

Siehe README, Abschnitt „Problem: degenerierte Übersetzungen“:

1. *Nichttrivialität:* übersetzte Begriffe sind auf Signaturebene kontingent
   (`Kathedrale/Degeneriert.lean`).
2. *Textdeckung:* jeder Begriff wird auf einen belegten Begriff abgebildet.
3. *Buchführung:* Brückenannahmen werden markiert und gezählt.

## Hypothesen

Die Hypothesen stehen in [HYPOTHESEN.md](HYPOTHESEN.md). Ergebnisse gleichen wir
dort ab. Reihenfolge: zuerst H2 und H4, H3 im Hintergrund.
