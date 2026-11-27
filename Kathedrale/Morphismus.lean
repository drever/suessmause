import Kathedrale.Moldbug
import Kathedrale.Poschardt

/-!
# Theoriemorphismus Poschardt → Moldbug

Semantisch: Aus jedem Modell von Moldbugs Theorie konstruieren wir ein
Modell von Poschardts Theorie (Reduktion von Modellen, kontravariant zur
Übersetzung der Signaturen).

Die Übersetzung der Grundbegriffe:

| Poschardt      | Moldbug       |
|----------------|---------------|
| shitbuerger    | kathedrale    |
| buergerlich    | konservativ   |
| zeitgeist      | konsens       |
| vertritt       | vertritt      |

Moldbug hat keine Begriffe für `ueberzeugt` und `fuerchtetStatusverlust`.
Die liefert die `Bruecke`. Ihre Felder sind genau das, was Moldbug
*nicht* hergibt: Hier liegt der Streit.
-/

namespace Kathedrale

/-- Was ein Moldbug-Modell als Bückbürger zählt, gegeben einen
    Überzeugungsbegriff. -/
def bueckIn (M : Moldbug.Theorie) (ueberzeugt : M.Akteur → M.Idee → Prop)
    (a : M.Akteur) : Prop :=
  M.konservativ a ∧ ∃ t i, M.konsens t i ∧ M.vertritt a t i ∧ ¬ ueberzeugt a i

/-- Brückenannahmen: alles, was nicht aus Moldbug stammt. -/
structure Bruecke (M : Moldbug.Theorie) where
  /-- B1: Innere Überzeugung (bei Moldbug nicht vorgesehen). -/
  ueberzeugt : M.Akteur → M.Idee → Prop
  /-- B2: Statusangst (bei Moldbug nicht vorgesehen). -/
  furcht     : M.Akteur → Prop
  /-- B3: Poschardts psychologisches Motiv als *Zusatzannahme*.
      Folgt nicht aus K1–K5. -/
  motiv      : ∀ a, bueckIn M ueberzeugt a → furcht a

/-- Die Interpretation: jedes Moldbug-Modell plus Brücke ist ein
    Poschardt-Modell. P1 folgt aus K4, P2 per Definition, P3 aus B3. -/
def interpretation (M : Moldbug.Theorie) (B : Bruecke M) : Poschardt.Theorie where
  Akteur       := M.Akteur
  Idee         := M.Idee
  shitbuerger  := M.kathedrale
  buergerlich  := M.konservativ
  bueckbuerger := bueckIn M B.ueberzeugt
  vertritt     := M.vertritt
  ueberzeugt   := B.ueberzeugt
  zeitgeist    := M.konsens
  fuerchtetStatusverlust := B.furcht
  hegemonie    := M.konsens_def
  bueck_def    := fun _ => Iff.rfl
  motiv        := B.motiv

/-- Erster echter Transfer: Nach Moldbug (K2, K3, K5) wird jeder
    Konservative, der eine ermächtigende Idee nicht teilt, im Sinne
    Poschardts zum Bückbürger. Bei Moldbug ist das Bücken also
    *unvermeidlich*, bei Poschardt ein Charakterfehler. -/
theorem konservativ_ohne_ueberzeugung_bueckt
    (M : Moldbug.Theorie) (B : Bruecke M)
    (a : M.Akteur) (i : M.Idee)
    (hk : M.konservativ a) (he : M.ermaechtigt i)
    (hu : ¬ B.ueberzeugt a i) :
    (interpretation M B).bueckbuerger a := by
  obtain ⟨t, ht⟩ := M.selektion i he
  obtain ⟨t', hle, hv⟩ := M.outer_party a t i hk ht
  show bueckIn M B.ueberzeugt a
  exact ⟨hk, t', i, M.konsens_mono ht hle, hv, hu⟩

end Kathedrale
