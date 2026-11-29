import Kathedrale.Morphismus
import Kathedrale.Schelsky

/-!
# Kospan Moldbug → Schelsky ← Poschardt

Schelsky II.7 ist reicher als Moldbug und Poschardt: Er enthält beide
Mechanismen. Deshalb übersetzen sich *beide* in Schelsky
(aus jedem Schelsky-Modell entsteht ein Moldbug- und ein Poschardt-Modell).
Schelsky steht also nicht als Vorfahr (Span-Spitze) über den beiden,
sondern als Synthese (Kospan-Spitze).

| Moldbug       | Schelsky II.7      | Poschardt              |
|---------------|--------------------|------------------------|
| kathedrale    | heilsverkuender    | shitbuerger            |
| konservativ   | politiker          | buergerlich            |
| konsens       | heilslehre         | zeitgeist              |
| ermaechtigt   | gewinntZustimmung  | –                      |
| –             | herrschaftsfeige   | fuerchtetStatusverlust |
| –             | ueberzeugt         | ueberzeugt             |

**Vorsicht, degenerierte Übersetzung:** Schelsky hat keinen Begriff
`koordiniert`. Wir setzen ihn auf `False`, dann gilt Moldbugs K1 trivial.
Das ist ein Beispiel für einen billigen Morphismus. Ein Kriterium gegen solche
Übersetzungen fehlt noch (TODO).
-/

namespace Kathedrale

open Schelsky (Politik)

/-- Moldbug → Schelsky, zunächst nur auf Signaturebene. -/
def sigAlsMoldbug (σ : Schelsky.PolitikSig) : Moldbug.Signatur where
  Akteur      := σ.Akteur
  Idee        := σ.Lehre
  kathedrale  := σ.heilsverkuender
  konservativ := σ.politiker
  vertritt    := σ.vertritt
  konsens     := σ.heilslehre
  ermaechtigt := σ.gewinntZustimmung
  koordiniert := False            -- degeneriert, siehe oben und `Degeneriert.lean`

/-- Moldbug → Schelsky: die Axiome K1–K5 gelten in jedem Schelsky-Modell. -/
def alsMoldbug (S : Politik) : Moldbug.Theorie where
  toSignatur  := sigAlsMoldbug S.toPolitikSig
  dezentral   := fun h => h
  selektion   := S.ausbeutung
  ratchet     := S.langfristig
  konsens_def := S.hegemonie
  outer_party := S.anpassung

/-- Poschardt → Schelsky. -/
def alsPoschardt (S : Politik) : Poschardt.Theorie where
  Akteur       := S.Akteur
  Idee         := S.Lehre
  shitbuerger  := S.heilsverkuender
  buergerlich  := S.politiker
  bueckbuerger := fun a => S.politiker a ∧
    ∃ t l, S.heilslehre t l ∧ S.vertritt a t l ∧ ¬ S.ueberzeugt a l
  vertritt     := S.vertritt
  ueberzeugt   := S.ueberzeugt
  zeitgeist    := S.heilslehre
  fuerchtetStatusverlust := S.herrschaftsfeige
  hegemonie    := S.hegemonie
  bueck_def    := fun _ => Iff.rfl
  motiv        := fun a h => S.feigheit a h.1 h.2

/-- Schelsky liefert genau die Brücke, die Moldbug fehlte:
    B1 = Überzeugung, B2 = Herrschaftsfeigheit, B3 = S5. -/
def bruecke (S : Politik) : Bruecke (alsMoldbug S) where
  ueberzeugt := S.ueberzeugt
  furcht     := S.herrschaftsfeige
  motiv      := fun a h => by
    unfold bueckIn at h
    exact S.feigheit a h.1 h.2

/-- **Das Dreieck kommutiert.** Erst Poschardt → Moldbug (mit Schelskys
    Brücke), dann Moldbug → Schelsky, ergibt dasselbe wie direkt
    Poschardt → Schelsky. -/
theorem dreieck (S : Politik) :
    interpretation (alsMoldbug S) (bruecke S) = alsPoschardt S := rfl

/-- Der Transfersatz aus `Morphismus.lean`, jetzt aus Schelsky:
    Jeder Politiker, der eine zustimmungsträchtige Lehre nicht teilt,
    wird zum Bückbürger. -/
theorem schelsky_bueckbuerger (S : Politik) (a : S.Akteur) (l : S.Lehre)
    (hp : S.politiker a) (hz : S.gewinntZustimmung l)
    (hu : ¬ S.ueberzeugt a l) :
    (alsPoschardt S).bueckbuerger a :=
  -- Kein `rw [← dreieck]`: `a : S.Akteur` hängt von der Struktur ab, das Motiv
  -- wäre nicht typkorrekt. Da `dreieck` per `rfl` gilt, reicht Definitionsgleichheit.
  konservativ_ohne_ueberzeugung_bueckt (alsMoldbug S) (bruecke S) a l hp hz hu

end Kathedrale
