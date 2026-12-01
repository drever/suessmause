# suessmause 😻😻😻

Experiment: Parallelen zwischen philosophisch-politischen Theorien als
**Theoriemorphismen** formalisieren statt sie nur zu interpretieren.
Erster Fall: Curtis Yarvins (Mencius Moldbug) "Kathedrale" und Ulf Poschardts
"Shitbürgertum" / "Bückbürgertum".

Die Formalisierung ist Interpretation. Der Gewinn: Man kann über die
Kodierung streiten, und die Korrespondenz ist danach überprüfbar.

## Dokumente

- [HYPOTHESEN.md](HYPOTHESEN.md): was wir zeigen wollen
- [NUTZERPERSPEKTIVE.md](NUTZERPERSPEKTIVE.md): wie man mit dem Modell arbeitet, Fragen und Zitate von außen
- [ARBEITSPROZESSE.md](ARBEITSPROZESSE.md): wie wir vorgehen

## Aufbau

| Datei | Inhalt |
|---|---|
| `Kathedrale/Moldbug.lean` | Signatur + Axiome K1–K5, Monotonie-Lemma, Konsistenzmodell |
| `Kathedrale/Poschardt.lean` | Signatur + Axiome P1–P3, Gegenmodell "kein Ratchet" |
| `Kathedrale/Schelsky.lean` | Teil I als abstrakte Hierokratie (H1–H2), Grundthesen G1–G4 mit Seitenzahlen, Selbstanwendungssatz |
| `Kathedrale/Kospan.lean` | Moldbug → Schelsky ← Poschardt, kommutierendes Dreieck |
| `Kathedrale/Degeneriert.lean` | Kriterium 1 (Kontingenz auf Signaturebene), `alsMoldbug` scheitert an `koordiniert` |
| `Kathedrale/Stellen.lean` | Textstellen als benannte Lesarten (Pilot: SB K. 15, K. 92) |
| `Kathedrale/Schwach.lean` | Poschardt mit schwacher Lesart von P1; was hält, was bricht |
| `Kathedrale/AlleSchwach.lean` | K4, P1, S1 alle schwach (`HegSchwach`); Kospan und Dreieck ohne Brücke B0 |
| `Kathedrale/Morphismus.lean` | Brückenannahmen B1–B3, Interpretation Moldbug ⇒ Poschardt, erster Transfersatz |

## Methode

1. Jede Theorie bekommt ihre **eigene Signatur** und wird *unabhängig*
   formalisiert, bevor der Morphismus gesucht wird.
2. Drei Schichten von Annahmen, streng getrennt:
   - **Text** (K*, P*): mit Quellenangabe (Seite / Post).
   - **Kodierung**: Entscheidungen wie diskrete Zeit oder "ganze Kathedrale" = Allquantor.
   - **Brücke** (B*): was die Übersetzung braucht, aber keiner der Texte liefert.
3. Wo der Morphismus scheitert, kommt ein **Gegenmodell** hinein.

## Stand

- Interpretation Moldbug ⇒ Poschardt geht durch, *aber nur mit* B1–B3:
  Moldbug kennt weder innere Überzeugung noch Feigheit.
- Transfersatz `konservativ_ohne_ueberzeugung_bueckt`: In Moldbugs Welt
  ist das Bücken strukturell unvermeidlich.
- Gegenrichtung: Poschardts Axiome erzwingen keinen Ratchet
  (`zeitgeist_nicht_monoton`).

## Problem: degenerierte Übersetzungen

Ein Theoriemorphismus lässt sich billig herstellen. Fehlt der Zieltheorie ein
Begriff der Quelltheorie, kann man ihn in der Übersetzung trivial setzen
(`False` oder `True`). Dann ist das zugehörige Axiom leer erfüllt, und der
Morphismus "beweist" eine Parallele, die im Text gar nicht vorkommt.

**Konkreter Fall** (`Kathedrale/Kospan.lean`, `alsMoldbug`): Moldbugs K1
sagt, die Kathedrale entsteht dezentral (`¬ koordiniert`). Schelskys
Signatur hat keinen Begriff von Koordination. Wir setzen
`koordiniert := False`, damit gilt K1 trivial. Der Morphismus
Moldbug → Schelsky geht durch, aber an dieser Stelle sagt er nichts.

**Mögliche Kriterien:**

1. *Nichttrivialität:* Jedes übersetzte Prädikat ist im Zielmodell weder
   leer noch allumfassend. Zum Beispiel muss es Akteure geben, die es erfüllen,
   und solche, die es nicht erfüllen.
2. *Textdeckung:* Jeder Quellbegriff wird auf einen Begriff abgebildet, den
   der Zieltext selbst hat (mit Seitenzahl), nicht auf eine Konstante.
3. *Buchführung:* Triviale Setzungen sind erlaubt, werden aber explizit als
   Brückenannahmen markiert und gezählt. Dann sieht man, welcher Anteil
   einer Parallele auf Brücken steht.

Kriterium 1 ist in `Kathedrale/Degeneriert.lean` umgesetzt. Gemessen wird auf
*Signaturebene* (Strukturen ohne Axiome), weil K1 ja gerade verlangt, dass die
Zieltheorie `koordiniert` widerlegt. Ergebnis: `alsMoldbug` scheitert genau an
`koordiniert` (`alsMoldbug_degeneriert`), die übrigen fünf Begriffe sind
kontingent. Grenze: Eine Mogel-Übersetzung („koordiniert“ := Negation von S1)
besteht Kriterium 1 (`mogel_kontingent`, `mogel_k1`). Dagegen hilft erst
Kriterium 2.
Kriterium 3 ist am leichtesten umzusetzen. Offen ist, ob man ein Maß für die
"Güte" eines Morphismus definieren kann, z. B. als Verhältnis von
textgedeckten zu gesetzten Begriffen.

## Im Hintergrund: Meta-Ebene und Selbstbezug

Ausführlich in [HYPOTHESEN.md](HYPOTHESEN.md), H3 und H4.

Noch nicht formalisiert, aber im Blick behalten:

- **Immunisierung durch Gattung:** Poschardt rahmt "Shitbürgertum" als Polemik,
  beansprucht aber zugleich "eine Analyse" zu liefern ([SB, Vorwort, K. 14]).
  Wie verhält sich die Formalisierung, die den Text als Theorie behandelt, zu
  einem Text, der sich als Polemik von Theorieansprüchen freistellt?
- **Selbstbezug des Entlarvungsschemas:** Poschardt deutet progressive Moral
  als Machtinteresse. Dasselbe Schema lässt sich auf Poschardt anwenden
  (Buch als Machtstrategie), auf Schelsky und auf uns. Schelskys G1
  (`polemik_staerkt`) ist eine Instanz davon. Ziel: Ein allgemeines
  Entlarvungsschema formal fassen und zeigen, was es selektiv *nicht* leisten kann.
- Verwandt mit der Reflexivitätsfrage im Zorn-Projekt (Hoegls Einwand).

## Offene Fragen / TODO

- [ ] Quellen für alle K* und P* nachtragen
- [x] Behauptet Poschardt einen Ratchet? Nein, eher das Gegenteil: Umkehr (P7, `Poschardt.Umkehr`), siehe `keine_umkehr`
- [ ] Ratchet vergleichen: Moldbug unbedingt, Schelsky bedingt (Frieden + Wohlstand, S. 159), Poschardt umkehrbar
- [ ] Kandidaten aus [SB, Vorwort], als Axiome zu entscheiden:
  - P4 Staat als Beute und Nährboden (K. 12, 14, 15), Ampel "an den Schalthebeln der Macht" (K. 17)
  - P5 Ausschluss: das exklusive "Wir" definiert das Nicht-Wir, Denunziation, mediale Schauprozesse; wer kritische Fragen hatte, gehörte nicht dazu (K. 15f.)
  - P6 Calvinistische Struktur: Erwählte und Sünder, "sündenfreie Eliten", Status über moralische Reinheit, Erwählte erkennen sich am Stil (K. 14); säkularprotestantische Verschiebung nach 1989 (K. 17). Fast wörtlich Moldbugs These, Progressivismus sei säkularisierter Calvinismus/Puritanismus
  - P8 Maskierung: Das Shitbürgertum gibt sich als Bewahrer der Nachkriegsordnung und baut zugleich "kulturelle Umgehungsstraßen" (K. 17). Entspricht Schelskys G3
- [x] Quantoren für P1: schwache Lesart in `Schwach.lean`. Ergebnis: kein bisheriger Satz hängt an der Stärke von P1; Moldbug-Übersetzung braucht B0 (Kathedrale nicht leer); starke Lesart hat ein degeneriertes Modell (leere Elite)
- [x] Quantoren für K4 und S1 ebenso schwächen (`AlleSchwach.lean`): Kospan und Dreieck gelten schwach, B0 entfällt
- [ ] Gramsci (K. 15) und Tocqueville (K. 16) als Span-Kandidaten; Schelsky (1975) beschreibt Poschardts zweite Phase, die "verbeamteten Rebellionsdarsteller nach 1968" (K. 12), als Zeitgenosse
- [ ] Belege aus [ES] durch das Original ersetzen
- [x] Neid: Kapitel "Der Freiheitsneid" (K. 91–95) gelesen, Erweiterung `Freiheitsneid` (N1, N2)
- [x] Kapitel "Aufstiegsneid" (K. 97–103), Erweiterung `Aufstieg` (A1), Satz `bueckt_ohne_feigheit`
- [ ] Poschardt zitiert Schelskys Essay von 1971 (K. 98f.): Kante Schelsky → Poschardt als belegte Rezeption markieren
- [ ] Textstellen: alle Axiome als Lesarten in `Stellen.lean` ausdrücken; Werkzeug, das zu jedem Satz die benutzten Stellen auflistet
- [ ] Kodierung von S3 überdenken: Poschardt liest Schelsky als Prognose eines "Pyrrhussiegs", nicht eines Ratchets
- [ ] Span-Kandidaten Neid: Nietzsche (Ressentiment), Fromm (Furcht vor der Freiheit)
- [ ] Moldbugs Normativität (Souveränität, Formalismus) vs. Poschardts Mündigkeit: wo scheitert der Morphismus?
- [x] Schelsky II.7 als Kospan-Spitze: Moldbug und Poschardt übersetzen sich beide hinein
- [x] Kriterium 1 für `alsMoldbug`
- [ ] Kriterium 1 für `alsPoschardt` und `interpretation`; Kriterium 2 formalisieren
- [ ] Span-Kandidaten für gemeinsame Vorfahren, von Schelsky selbst genannt: Weber (Teil I), Sorel (S. 11), Veblen, Gehlen
- [ ] Strukturelle Ähnlichkeit (Analogie) vs. Abstammung (Homologie) methodisch trennen
- [ ] Klerus als zweites Modell von `Hierokratie` (Schelskys eigene Isomorphie-Behauptung, S. 13)

## Korrespondenz-Hypothesen (noch unbewiesen)

| Schelsky | Moldbug | Poschardt |
|---|---|---|
| Reflexionselite / Sinnvermittler | Kathedrale | Shitbürgertum |
| Monopol auf Information, Bildung, Öffentlichkeit (S. 14) | Universitäten + Presse | – |
| Sozialreligion statt Ideologie (S. 15) | Progressivismus als säkularisiertes Christentum | – |
| Maskierung (S. 14) | Kathedrale als faktischer Souverän | – |
| Produzenten ("die anderen") | – | Leistungsträger? (prüfen) |
| Tarnung G1: Gegenideologie stärkt die Elite (S. 12f.) | Outer Party | Bückbürger? |
| Umschlag ohne realen Gegner (S. 16) | – | – |
- [ ] Build-Skript wie im Zorn-Projekt (kein `sorry`, `#print axioms`)

## Bauen

```
lake build
```
