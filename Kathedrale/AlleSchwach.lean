import Kathedrale.Schwach

/-!
# Alle drei Hegemonie-Axiome schwach

Moldbugs K4, Poschardts P1 und Schelskys S1 haben dieselbe starke Form:
herrschend ↔ *alle* aus der Gruppe vertreten es. Hier werden alle drei
schwach gelesen, mit einer gemeinsamen Definition `HegSchwach`.

## Ergebnis

* Mit allen drei Axiomen schwach geht der Kospan
  Moldbug → Schelsky ← Poschardt wieder durch, und das Dreieck kommutiert
  (`dreieck_schwach`).
* **Die Brücke B0 (Kathedrale nicht leer) verschwindet.** Sie war ein Artefakt
  davon, eine starke Theorie (Moldbug) in eine schwache (Poschardt) zu
  übersetzen. Gleiche Stärke auf beiden Seiten braucht sie nicht.
* Der Transfersatz gilt weiter (`bueckt_alle_schwach`).
-/

namespace Kathedrale

/-! ## Gemeinsame Form -/

/-- Starke Hegemonie: `z` (Konsens, Zeitgeist, Heilslehre) ist genau, was
    *alle* aus der Gruppe `g` vertreten. -/
abbrev HegStark {A I : Type} (g : A → Prop) (v : A → Nat → I → Prop)
    (z : Nat → I → Prop) : Prop :=
  ∀ t i, z t i ↔ ∀ a, g a → v a t i

/-- Schwache Hegemonie: Was alle aus der Gruppe vertreten, wird herrschend;
    was herrschend ist, vertritt mindestens einer aus der Gruppe. -/
abbrev HegSchwach {A I : Type} (g : A → Prop) (v : A → Nat → I → Prop)
    (z : Nat → I → Prop) : Prop :=
  ∀ t i, ((∀ a, g a → v a t i) → z t i) ∧ (z t i → ∃ a, g a ∧ v a t i)

theorem HegStark.schwach {A I : Type} {g : A → Prop} {v : A → Nat → I → Prop}
    {z : Nat → I → Prop} (h : HegStark g v z) (a₀ : A) (h₀ : g a₀) :
    HegSchwach g v z :=
  fun t i => ⟨(h t i).2, fun hz => ⟨a₀, h₀, (h t i).1 hz a₀ h₀⟩⟩

/-! ## Moldbug schwach -/

/-- Moldbug mit schwachem K4, sonst wie `Moldbug.Theorie`. -/
structure Moldbug.TheorieSchwach extends Moldbug.Signatur where
  dezentral       : ¬ koordiniert
  selektion       : ∀ i, ermaechtigt i → ∃ t, konsens t i
  ratchet         : ∀ t i, konsens t i → konsens (t + 1) i
  /-- K4 schwach. -/
  konsens_schwach : HegSchwach kathedrale vertritt konsens
  outer_party     : ∀ a t i, konservativ a → konsens t i →
                      ∃ t', t ≤ t' ∧ vertritt a t' i

theorem Moldbug.TheorieSchwach.konsens_mono (M : Moldbug.TheorieSchwach)
    {t t' : Nat} {i : M.Idee} (h : M.konsens t i) (hle : t ≤ t') :
    M.konsens t' i := by
  induction hle with
  | refl => exact h
  | step _ ih => exact M.ratchet _ _ ih

/-- Brückenannahmen B1–B3 wie in `Morphismus.lean`, für das schwache Moldbug.
    B0 wird nicht gebraucht. -/
structure BrueckeSchwach (M : Moldbug.TheorieSchwach) where
  ueberzeugt : M.Akteur → M.Idee → Prop
  feige      : M.Akteur → Prop
  motiv      : ∀ a, (M.konservativ a ∧
                 ∃ t i, M.konsens t i ∧ M.vertritt a t i ∧ ¬ ueberzeugt a i) →
                 feige a

/-- Poschardt (schwach) → Moldbug (schwach): P1 schwach ist K4 schwach. -/
def interpretationAlleSchwach (M : Moldbug.TheorieSchwach) (B : BrueckeSchwach M) :
    TheorieSchwach where
  toSignatur := {
    Akteur       := M.Akteur
    Idee         := M.Idee
    shitbuerger  := M.kathedrale
    buergerlich  := M.konservativ
    bueckbuerger := fun a => M.konservativ a ∧
      ∃ t i, M.konsens t i ∧ M.vertritt a t i ∧ ¬ B.ueberzeugt a i
    vertritt     := M.vertritt
    ueberzeugt   := B.ueberzeugt
    zeitgeist    := M.konsens
    feige        := B.feige }
  p1        := M.konsens_schwach
  bueck_def := fun _ => Iff.rfl
  motiv     := B.motiv

theorem bueckt_alle_schwach (M : Moldbug.TheorieSchwach) (B : BrueckeSchwach M)
    (a : M.Akteur) (i : M.Idee)
    (hk : M.konservativ a) (he : M.ermaechtigt i) (hu : ¬ B.ueberzeugt a i) :
    (interpretationAlleSchwach M B).bueckbuerger a := by
  obtain ⟨t, ht⟩ := M.selektion i he
  obtain ⟨t', hle, hv⟩ := M.outer_party a t i hk ht
  show M.konservativ a ∧
    ∃ t i, M.konsens t i ∧ M.vertritt a t i ∧ ¬ B.ueberzeugt a i
  exact ⟨hk, t', i, M.konsens_mono ht hle, hv, hu⟩

/-! ## Schelsky schwach und der Kospan -/

/-- Schelsky II.7 mit schwachem S1, sonst wie `Schelsky.Politik`. -/
structure Schelsky.PolitikSchwach extends Schelsky.PolitikSig where
  /-- S1 schwach. -/
  hegemonie_schwach : HegSchwach heilsverkuender vertritt heilslehre
  ausbeutung  : ∀ l, gewinntZustimmung l → ∃ t, heilslehre t l
  langfristig : ∀ t l, heilslehre t l → heilslehre (t + 1) l
  anpassung   : ∀ a t l, politiker a → heilslehre t l →
                  ∃ t', t ≤ t' ∧ vertritt a t' l
  feigheit    : ∀ a, politiker a →
                  (∃ t l, heilslehre t l ∧ vertritt a t l ∧ ¬ ueberzeugt a l) →
                  herrschaftsfeige a

def alsMoldbugSchwach (S : Schelsky.PolitikSchwach) : Moldbug.TheorieSchwach where
  toSignatur      := sigAlsMoldbug S.toPolitikSig
  dezentral       := fun h => h
  selektion       := S.ausbeutung
  ratchet         := S.langfristig
  konsens_schwach := S.hegemonie_schwach
  outer_party     := S.anpassung

def alsPoschardtSchwach (S : Schelsky.PolitikSchwach) : TheorieSchwach where
  toSignatur := {
    Akteur       := S.Akteur
    Idee         := S.Lehre
    shitbuerger  := S.heilsverkuender
    buergerlich  := S.politiker
    bueckbuerger := fun a => S.politiker a ∧
      ∃ t l, S.heilslehre t l ∧ S.vertritt a t l ∧ ¬ S.ueberzeugt a l
    vertritt     := S.vertritt
    ueberzeugt   := S.ueberzeugt
    zeitgeist    := S.heilslehre
    feige        := S.herrschaftsfeige }
  p1        := S.hegemonie_schwach
  bueck_def := fun _ => Iff.rfl
  motiv     := fun a h => S.feigheit a h.1 h.2

def brueckeSchwach (S : Schelsky.PolitikSchwach) :
    BrueckeSchwach (alsMoldbugSchwach S) where
  ueberzeugt := S.ueberzeugt
  feige      := S.herrschaftsfeige
  motiv      := fun a h => S.feigheit a h.1 h.2

/-- **Das Dreieck kommutiert auch schwach**, ohne Brücke B0. -/
theorem dreieck_schwach (S : Schelsky.PolitikSchwach) :
    interpretationAlleSchwach (alsMoldbugSchwach S) (brueckeSchwach S) =
      alsPoschardtSchwach S := rfl

end Kathedrale
