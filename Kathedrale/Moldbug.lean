/-!
# Moldbug: die Kathedrale

Eigene Signatur, unabhängig von Poschardt formuliert.
Jedes Axiom trägt eine Quellenangabe (`Quelle: TODO`), die aus den Texten
nachzutragen ist. Primärtexte (Kandidaten):
* "A Gentle Introduction to Unqualified Reservations" (2009)
* "An Open Letter to Open-Minded Progressives" (2008)

Zeit ist diskret (`Nat`); das ist bereits eine Brückenannahme.
-/

namespace Kathedrale.Moldbug

/-- Grundbegriffe. -/
structure Signatur where
  Akteur      : Type
  Idee        : Type
  /-- Gehört zur Kathedrale (Universitäten, Presse, NGOs …). -/
  kathedrale  : Akteur → Prop
  /-- Nomineller Gegner der Kathedrale ("outer party"). -/
  konservativ : Akteur → Prop
  /-- Akteur `a` vertritt zum Zeitpunkt `t` die Idee `i`. -/
  vertritt    : Akteur → Nat → Idee → Prop
  /-- Idee `i` ist zum Zeitpunkt `t` herrschender Konsens. -/
  konsens     : Nat → Idee → Prop
  /-- Idee vergrößert die Macht derer, die sie vertreten. -/
  ermaechtigt : Idee → Prop
  /-- Es gibt eine zentrale Koordination (Verschwörung). -/
  koordiniert : Prop

/-- Axiome, die Moldbug (nach unserer Lesart) vertritt. -/
structure Theorie extends Signatur where
  /-- K1: Keine Verschwörung; der Konsens entsteht dezentral.
      Quelle: TODO -/
  dezentral   : ¬ koordiniert
  /-- K2: Selektion. Ideen, die ihre Träger ermächtigen, werden Konsens.
      (Strukturelle, nicht psychologische Erklärung.) Quelle: TODO -/
  selektion   : ∀ i, ermaechtigt i → ∃ t, konsens t i
  /-- K3: Ratchet. Einmal Konsens, immer Konsens. Quelle: TODO -/
  ratchet     : ∀ t i, konsens t i → konsens (t + 1) i
  /-- K4: Konsens ist, was die ganze Kathedrale vertritt.
      Brückenannahme: "ganz" als Allquantor. Quelle: TODO -/
  konsens_def : ∀ t i, konsens t i ↔ ∀ a, kathedrale a → vertritt a t i
  /-- K5: Outer Party. Konservative übernehmen den Konsens mit Verzögerung.
      Quelle: TODO -/
  outer_party : ∀ a t i, konservativ a → konsens t i →
                  ∃ t', t ≤ t' ∧ vertritt a t' i

/-- Aus K3: Konsens ist monoton in der Zeit. -/
theorem Theorie.konsens_mono (M : Theorie) {t t' : Nat} {i : M.Idee}
    (h : M.konsens t i) (hle : t ≤ t') : M.konsens t' i := by
  induction hle with
  | refl => exact h
  | step _ ih => exact M.ratchet _ _ ih

/-- Konsistenzcheck: die Axiome haben ein (triviales) Modell. -/
def spielzeug : Theorie where
  Akteur      := Unit
  Idee        := Unit
  kathedrale  := fun _ => True
  konservativ := fun _ => True
  vertritt    := fun _ _ _ => True
  konsens     := fun _ _ => True
  ermaechtigt := fun _ => True
  koordiniert := False
  dezentral   := fun h => h
  selektion   := fun _ _ => ⟨0, trivial⟩
  ratchet     := fun _ _ _ => trivial
  konsens_def := fun _ _ => ⟨fun _ _ _ => trivial, fun _ => trivial⟩
  outer_party := fun _ t _ _ _ => ⟨t, Nat.le_refl t, trivial⟩

end Kathedrale.Moldbug
