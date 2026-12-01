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

**Quelle:** [Post von @WallStreetMav auf X](https://x.com/WallStreetMav/status/2127399423172825499),
mit Video eines Ausschnitts aus der Late-Night-Comedy-Show „Journal Deluxe“.

**Kontext:** Poschardt wird gefragt, wer die bedeutendsten visionären
Unternehmer unserer Zeit seien. Er nennt Elon Musk und Peter Thiel. Als der Name
Musk fällt, lacht das Publikum. Laut dem Post fragt Poschardt daraufhin, was
daran so lustig sei.

**Die Deutung des Accounts** (paraphrasiert, englisches Original unter dem Link):

* B1 *Ursache:* Die deutsche Bevölkerung sei durch linke und grüne Ideologie so
  vergiftet, dass sie offensichtliche Tatsachen nicht mehr anerkennen könne, etwa
  Musks unternehmerischen Erfolg mit Tesla und SpaceX.
* B2 *Hintergrund:* Deutschland sei wirtschaftlich stagniert, durch Bürokratie
  und hohe Energiepreise gelähmt; selbst große Konzerne wie Mercedes investierten
  nicht mehr in deutsche Werke.
* B3 *Diagnose:* Das Lachen sei ein Warnsignal für eine Mentalität, die sich in
  Deutschland gebildet habe. Schluss des Posts: „They despise the success of
  others.“

**Übersetzung ins Modell und Prüfung:**

| Behauptung | Im Modell | Ergebnis |
|---|---|---|
| B1: Ideologie bestimmt, was als Tatsache anerkannt wird | P1 (Hegemonie): Der Zeitgeist ist, was das Shitbürgertum vertritt | *bestätigt*, aber mit anderem Träger, siehe unten |
| B1: Träger ist „die deutsche Bevölkerung“ | Poschardt: ein *Milieu*. Aber im Kapitel „Der Freiheitsneid“ auch eine Ebene darüber: Europa gegen Amerika (siehe unten) | *teilweise bestätigt* |
| B2: Stagnation, Bürokratie, Abwanderung | Poschardt: Der Staat wächst, die Privatwirtschaft schrumpft ([SB, Vorwort, K. 13]). Schelsky: Sinnvermittler gegen Produzenten (G2) | *bestätigt* strukturell; die empirischen Behauptungen prüft das Modell nicht |
| B3: Verachtung fremden Erfolgs | Poschardt: Freiheitsneid der Unfreien auf die Freien, als *Ursache* egalitärer Bestrebungen ([SB, Der Freiheitsneid, K. 95]); jetzt als `Freiheitsneid` in `Poschardt.lean`. Schelsky: Neid als *Folge* der Betreuungsherrschaft (S. 371) | *bestätigt*, mit Unterschieden, siehe unten |

**Beobachtungen:**

1. **Vom Milieu zur Nation.** Der Post übersetzt Poschardts `shitbuerger` auf
   *alle* Deutschen. Formal ist das die degenerierte Übersetzung aus
   Kriterium 1: ein Prädikat, das alles umfasst. Dann gibt es keine
   Bürgerlichen mehr, die sich bücken könnten, und Poschardts Unterscheidung
   zwischen Shitbürgern, Bückbürgern und dem Rest bricht zusammen.
   *Korrektur nach Lektüre von „Der Freiheitsneid“:* Poschardt hat selbst eine
   Ebene oberhalb des Milieus. Die Mutigen hätten Europa vor 400 Jahren
   verlassen; seitdem setze sich in Europa die „genetische Disposition zum
   Wettbewerb und zur Eigenverantwortung“ nur geschwächt durch (K. 91, 95). Der
   Post liegt mit der Nation also näher an Poschardt als zunächst angenommen,
   nur dass Poschardt von Europa spricht, nicht von Deutschland, und
   biologisch argumentiert. Ob diese Behauptung stimmt, prüft das Modell nicht;
   einen empirischen Beleg dafür nennt der Text nicht.
2. **Motivzuschreibung.** Vom Lachen auf Verachtung fremden Erfolgs zu
   schließen, ist eine Instanz des Entlarvungsschemas (H3). Ohne unabhängiges
   Kriterium dafür, wann jemand neidisch ist, ist die Deutung nicht widerlegbar.
3. **Konkurrierende Erklärungen,** die das Modell nicht ausschließt: der Rahmen
   einer Comedy-Show, in der das Publikum auf Lacher eingestellt ist (im Post
   nicht erwähnt), und die politische Umstrittenheit der Genannten.
4. **Eine Beobachtung, eine Nation.** Von einer Publikumsreaktion in einem
   Studio auf eine nationale Mentalität zu schließen, ist eine Verallgemeinerung,
   die keines der Modelle trägt.

**Antwort aus „Der Freiheitsneid“ (K. 91–95):** Poschardt versteht Neid als
*Ursache*: Der Freiheitsneid sei der Antrieb aller totalitären, autoritären und
egalitären Bestrebungen (K. 95). Er kehrt damit Schelskys Richtung um, bei dem
Neid ein *Produkt* der Betreuungsherrschaft ist (S. 371). Gemeinsam ist beiden
die Wurzel Angst: Bei Poschardt ist Freiheit eine Zumutung für den, der sie
fürchtet (K. 95), bei Schelsky sind die Ängstlichen und Ohnmächtigen der
Sinngebung am ehesten ausgeliefert (H1, S. 41f.). Strukturell ist das
Nietzsches Ressentiment; Poschardt beruft sich im selben Kapitel auf Nietzsche
(aktiver gegen passiven Nihilismus, K. 92). Span-Kandidaten: Nietzsche,
*Genealogie der Moral*; Fromm, *Die Furcht vor der Freiheit*.

Und: Der Satz `alle_unfreien_neidisch` zeigt, wie stark die Kodierung von N1
ist. Gibt es einen einzigen freien Menschen, ist jeder Unfreie neidisch. Für die
Neid-Diagnose muss man über die einzelne Person nichts wissen außer „unfrei“.
Das ist dieselbe Struktur wie beim Post: von einer Eigenschaft der Gruppe auf
das Motiv der Einzelnen.

**Offene Fragen:**

* Wie hängen „Aufstiegsneid“ und Freiheitsneid zusammen? Nach K. 97–103:
  Neid kommt im Kapitel kaum ausdrücklich vor, nur als Misstrauen des
  Aufsteigers gegenüber den Wohlstandserben (K. 97). Das Kapitel unterscheidet
  vor allem zwei Arten von Aufstieg: den staatlich geförderten (BAföG), der
  Loyalität erzeugt, und den disruptiven aus dem Rand (HipHop, Musk). Bewundert
  wird der zweite. Musk erscheint hier als Vorbild des disruptiven Aufsteigers,
  das Lachen im Studio wäre in Poschardts Modell also eher Abwehr des
  Disruptiven als Neid auf Reichtum. → *offen*
* Würde Poschardt das Lachen selbst als Neid deuten oder als Milieu-Reflex?
  Seine Rückfrage im Video deutet auf Irritation, nicht auf eine Diagnose.

## Ideen

* Eine Sammlung von Fragen, die Nutzer typischerweise stellen, mit
  Musterantworten.
* Eine Übersicht „Modell auf einer Seite“: alle Axiome in Worten, ohne Lean.
