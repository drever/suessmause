# Nutzerperspektive

*Lebendes Dokument. Stand: 01.12.2026.*

Wie kann jemand, der weder Lean noch Kategorientheorie kennt, mit dem Modell
arbeiten? Dieses Dokument sammelt die Wege dorthin und die Fälle, die wir
durchgespielt haben.

## Wozu das Ganze

Stehen sich zwei gegenüber, die einander vorwerfen, nur Machtinteressen zu
vertreten, entsteht ein Patt (siehe [HYPOTHESEN.md](HYPOTHESEN.md), H3). Das
Modell soll einen anderen Streit ermöglichen: nicht über Motive, sondern über
Axiome. Wer anderer Meinung ist, zeigt auf eine Zeile und sagt: „Dieses Axiom
gibt den Text falsch wieder.“ Dann ändert man die Zeile, und `lake build` zeigt,
welche Folgerungen noch halten.

Dafür muss das Modell für Leserinnen und Leser zugänglich sein, die selbst nicht
formalisieren.

## Zugang 1: Eine Frage an das Modell stellen

Man stellt eine Frage in normaler Sprache. Die Antwort übersetzt sie in Begriffe
des Modells, zeigt die passenden Lean-Zeilen und erklärt sie in Worten. Sie sagt
auch, was das Modell *nicht* zeigt.

### Beispiel: Kathedrale und Shitbürgertum

> Poschardt Analysen klingen wie 'die Kathedrale' von Modlbug. Kannst du bitte
> zeigen, wie diese Ansichten zusammenhängen?

Die ausführliche Antwort steht als Blogpost unter
[Kathedrale und Shitbürgertum in Lean](https://drever.github.io/posts/2026-kathedrale-in-lean.html).
Kurz:

1. **Gleicher Kern:** Poschardts P1 ist in der Übersetzung wörtlich Moldbugs K4
   (`hegemonie := M.konsens_def`).
2. **Verschiedene Erklärungen:** Bei Moldbug ist das Nachgeben der Konservativen
   strukturell unvermeidlich (`konservativ_ohne_ueberzeugung_bueckt`). Bei
   Poschardt ist es Feigheit, ein Begriff, den Moldbug nicht hat
   (Brückenannahmen in `Bruecke`).
3. **Entgegengesetzte Prognosen:** Moldbug hat einen Ratchet, Poschardts Axiome
   erzwingen keinen (`zeitgeist_nicht_monoton`).

**Was eine gute Antwort ausmacht:**

* Sie gibt dem Autor recht, wo die Struktur trägt.
* Sie macht Lücken sichtbar, ohne zu werten (z. B. Feigheit als Zusatzannahme).
* Sie nennt die Schwächen der eigenen Formalisierung (z. B. Allquantor statt
  „weite Teile“).
* Sie trennt Strukturgleichheit von Abstammung.
* Sie endet mit einer Einladung, über Axiome zu streiten.

## Zugang 2: Zitate von außen einbringen

Man bringt eine Aussage *über* eine der Theorien ins Spiel: einen Tweet, einen
Kommentar, eine Rezension. Ziel ist nicht, eigene Meinungen hineinzutragen,
sondern das Modell an fremden Deutungen zu prüfen. Ein Zitat kann das Modell
bestätigen, herausfordern oder eine Erweiterung nötig machen.

**Ablauf** (Details in [ARBEITSPROZESSE.md](ARBEITSPROZESSE.md)):

1. Zitat mit Quelle, Datum und Kontext festhalten.
2. Die Behauptung in Begriffe des Modells übersetzen.
3. Prüfen: Hat das Modell den Begriff? Was folgt daraus? Wo widerspricht es?
4. Ergebnis eintragen: *bestätigt*, *widerspricht*, *erweitert* oder *offen*.

### Fall 1: Neid (@WallStreetMav, 01.12.2026)

**Kontext:** In einem Interview zu *Shitbürgertum* und *Bückbürgertum* wurde
Poschardt nach großartigen Unternehmern gefragt. Er nannte Musk und Thiel, das
Publikum lachte. Der X-Account @WallStreetMav deutete das Lachen als Zeichen,
dass die Deutschen neidisch seien.

*Der Wortlaut des Posts ist noch nachzutragen, ebenso das Interview.*

**Übersetzung ins Modell:** Behauptet wird ein Prädikat `neidisch` auf Akteuren,
das ein beobachtetes Verhalten (Lachen) erklären soll. Zugeschrieben wird es
einer *Nation*.

**Was das Modell bisher sagt:**

* Das Lean-Modell hat keinen Begriff von Neid. → *erweitert* (Bedarf)
* Poschardts Buch hat ihn sehr wohl: Kapitel „Der Freiheitsneid“ und
  „Aufstiegsneid“, davor „Abspaltung von Fleiß und Ehrgeiz“ (laut
  Inhaltsverzeichnis, noch nicht gelesen). Dem Anschein nach schreibt Poschardt
  Neid einem *Milieu* zu, nicht der Nation. In seinem Modell wäre das Lachen
  dann ein Symptom des Shitbürgertums. → *offen*
* Schelsky hat das Kapitel „Die Verleumdung der Leistung“ (S. 181). Neid kommt
  bei ihm als *Folge* der Herrschaft vor: Die „Betreuungsherrschaft“ erzeugt
  einen neuen Untertan, dessen vergebliches Aufbegehren sich als Ressentiment
  äußert, unter anderem als Neid (S. 371). → *offen*: Versteht Poschardt Neid
  als Ursache oder als Folge?
* Methodisch: „Die lachen, weil sie neidisch sind“ ist eine Zuschreibung von
  Motiven, also eine Instanz des Entlarvungsschemas (H3). Ohne ein unabhängiges
  Kriterium dafür, wann jemand neidisch ist, ist ein Axiom wie „wer Musk belacht,
  ist neidisch“ nicht widerlegbar. Für das Lachen gibt es konkurrierende
  Erklärungen, etwa die politische Umstrittenheit der Genannten.

**Nächster Schritt:** Die Kapitel „Freiheitsneid“ und „Aufstiegsneid“ lesen und
`neidisch` als Kandidat in `Poschardt.lean` aufnehmen.

## Ideen

* Eine Sammlung von Fragen, die Nutzer typischerweise stellen, mit
  Musterantworten.
* Eine Übersicht „Modell auf einer Seite“: alle Axiome in Worten, ohne Lean.
