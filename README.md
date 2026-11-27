# suessmause

Experiment: Parallelen zwischen philosophisch-politischen Theorien als
**Theoriemorphismen** formalisieren statt sie nur zu interpretieren.
Erster Fall: Curtis Yarvins (Mencius Moldbug) "Kathedrale" und Ulf Poschardts
"Shitbürgertum" / "Bückbürgertum".

Die Formalisierung ist Interpretation. Der Gewinn: Man kann über die
Kodierung streiten, und die Korrespondenz ist danach überprüfbar.

## Aufbau

| Datei | Inhalt |
|---|---|
| `Kathedrale/Moldbug.lean` | Signatur + Axiome K1–K5, Monotonie-Lemma, Konsistenzmodell |
| `Kathedrale/Poschardt.lean` | Signatur + Axiome P1–P3, Gegenmodell "kein Ratchet" |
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
  Moldbug kennt weder innere Überzeugung noch Statusangst.
- Transfersatz `konservativ_ohne_ueberzeugung_bueckt`: In Moldbugs Welt
  ist das Bücken strukturell unvermeidlich.
- Gegenrichtung: Poschardts Axiome erzwingen keinen Ratchet
  (`zeitgeist_nicht_monoton`).

## Offene Fragen / TODO

- [ ] Quellen für alle K* und P* nachtragen
- [ ] Behauptet Poschardt einen Ratchet? Dann P4.
- [ ] Moldbugs Normativität (Souveränität, Formalismus) vs. Poschardts Mündigkeit: wo scheitert der Morphismus?
- [ ] Dritter Knoten: Schelsky, "Die Arbeit tun die anderen" (1975). Gibt es Morphismen Schelsky → Moldbug und Schelsky → Poschardt?
- [ ] Build-Skript wie im Zorn-Projekt (kein `sorry`, `#print axioms`)

## Bauen

```
lake build
```
