import Kathedrale.Kospan

/-!
# Kriterium 1: Nichttrivialität (am Beispiel `alsMoldbug`)

## Wo muss man messen?

Man könnte verlangen, dass jedes übersetzte Prädikat in den *Modellen* der
Zieltheorie mal gilt und mal nicht. Für `koordiniert` geht das nicht: Moldbugs
K1 verlangt `¬ koordiniert` in *jedem* Bildmodell. Jede gültige Übersetzung
von `koordiniert` wird also von Schelskys Theorie widerlegt, die triviale
genauso wie eine inhaltlich gute.

Deshalb messen wir auf **Signaturebene**. Ein übersetztes Prädikat heißt
*kontingent*, wenn es Schelsky-*Strukturen* gibt (beliebige Interpretationen der
Signatur, ohne Axiome), in denen es gilt, und solche, in denen es nicht gilt.

* `False` ist nie kontingent, es ist schon *logisch* widerlegt.
* Eine echte Übersetzung darf von Schelskys *Theorie* widerlegt werden
  (das verlangt K1 ja), aber nicht von der Logik allein.
-/

namespace Kathedrale

open Schelsky (PolitikSig Politik)

/-! ## Kontingenz -/

/-- Nullstellig: kommt in manchen Strukturen vor, in anderen nicht. -/
abbrev Kontingent0 {Q : Type 1} (f : Q → Prop) : Prop :=
  (∃ q, f q) ∧ (∃ q, ¬ f q)

/-- Einstellig über einer strukturabhängigen Trägermenge. -/
abbrev Kontingent1 {Q : Type 1} {X : Q → Type} (f : (q : Q) → X q → Prop) : Prop :=
  (∃ q x, f q x) ∧ (∃ q x, ¬ f q x)

/-- Kriterium 1 für eine Übersetzung `T` in Moldbugs Signatur:
    Jedes Grundprädikat ist kontingent. -/
structure Nichtdegeneriert {Q : Type 1} (T : Q → Moldbug.Signatur) : Prop where
  kathedrale  : Kontingent1 (fun q => (T q).kathedrale)
  konservativ : Kontingent1 (fun q => (T q).konservativ)
  ermaechtigt : Kontingent1 (fun q => (T q).ermaechtigt)
  konsens     : Kontingent0 (fun q => ∃ t i, (T q).konsens t i)
  vertritt    : Kontingent0 (fun q => ∃ a t i, (T q).vertritt a t i)
  koordiniert : Kontingent0 (fun q => (T q).koordiniert)

/-! ## Zwei Teststrukturen -/

/-- Alles gilt. -/
def sigWahr : PolitikSig where
  Akteur            := Unit
  Lehre             := Unit
  heilsverkuender   := fun _ => True
  politiker         := fun _ => True
  vertritt          := fun _ _ _ => True
  heilslehre        := fun _ _ => True
  ueberzeugt        := fun _ _ => True
  herrschaftsfeige  := fun _ => True
  gewinntZustimmung := fun _ => True

/-- Nichts gilt. -/
def sigFalsch : PolitikSig where
  Akteur            := Unit
  Lehre             := Unit
  heilsverkuender   := fun _ => False
  politiker         := fun _ => False
  vertritt          := fun _ _ _ => False
  heilslehre        := fun _ _ => False
  ueberzeugt        := fun _ _ => False
  herrschaftsfeige  := fun _ => False
  gewinntZustimmung := fun _ => False

/-! ## Buchführung für `alsMoldbug`: fünf Begriffe in Ordnung … -/

theorem kathedrale_kontingent :
    Kontingent1 (fun q => (sigAlsMoldbug q).kathedrale) :=
  ⟨⟨sigWahr, (), trivial⟩, ⟨sigFalsch, (), id⟩⟩

theorem konservativ_kontingent :
    Kontingent1 (fun q => (sigAlsMoldbug q).konservativ) :=
  ⟨⟨sigWahr, (), trivial⟩, ⟨sigFalsch, (), id⟩⟩

theorem ermaechtigt_kontingent :
    Kontingent1 (fun q => (sigAlsMoldbug q).ermaechtigt) :=
  ⟨⟨sigWahr, (), trivial⟩, ⟨sigFalsch, (), id⟩⟩

theorem konsens_kontingent :
    Kontingent0 (fun q => ∃ t i, (sigAlsMoldbug q).konsens t i) :=
  ⟨⟨sigWahr, 0, (), trivial⟩,
   ⟨sigFalsch, fun ⟨_, _, h⟩ => h⟩⟩

theorem vertritt_kontingent :
    Kontingent0 (fun q => ∃ a t i, (sigAlsMoldbug q).vertritt a t i) :=
  ⟨⟨sigWahr, (), 0, (), trivial⟩,
   ⟨sigFalsch, fun ⟨_, _, _, h⟩ => h⟩⟩

/-! ## … und einer nicht -/

/-- `koordiniert := False` gilt in keiner Struktur. -/
theorem koordiniert_nicht_kontingent :
    ¬ Kontingent0 (fun q => (sigAlsMoldbug q).koordiniert) :=
  fun ⟨⟨_, h⟩, _⟩ => h

/-- **Ergebnis:** `alsMoldbug` erfüllt Kriterium 1 nicht, und zwar genau
    an der Stelle `koordiniert` (Moldbugs K1). -/
theorem alsMoldbug_degeneriert : ¬ Nichtdegeneriert sigAlsMoldbug :=
  fun h => koordiniert_nicht_kontingent h.koordiniert

/-! ## Grenze von Kriterium 1

Kriterium 1 fängt *logische* Trivialität, aber nicht jede Mogelei. Setzt man
`koordiniert` auf die Negation eines Schelsky-Axioms (hier S1), ist es auf
Signaturebene kontingent, und K1 folgt trotzdem: aus S1 selbst. Inhaltlich ist
das genauso leer. Gegen diese Mogelei hilft erst Kriterium 2 (Textdeckung):
Schelsky sagt nirgends, Koordination sei das Scheitern von S1. -/

/-- Mogel-Übersetzung: "koordiniert" := S1 gilt nicht. -/
abbrev koordiniertMogel (σ : PolitikSig) : Prop :=
  ¬ ∀ t l, σ.heilslehre t l ↔ ∀ a, σ.heilsverkuender a → σ.vertritt a t l

theorem mogel_kontingent : Kontingent0 koordiniertMogel :=
  ⟨⟨sigFalsch, fun h => (h 0 ()).2 (fun _ hf => hf)⟩,
   ⟨sigWahr, fun h => h (fun _ _ => ⟨fun _ _ _ => trivial, fun _ => trivial⟩)⟩⟩

/-- … und trotzdem gilt K1 in jedem Schelsky-Modell. -/
theorem mogel_k1 (S : Politik) : ¬ koordiniertMogel S.toPolitikSig :=
  fun h => h S.hegemonie

end Kathedrale
