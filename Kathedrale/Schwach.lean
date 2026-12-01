import Kathedrale.Stellen

/-!
# P1 schwach gelesen

Poschardt schreibt "weite Teile", "nahezu alle Amtskirchen", "vier Fünftel der
NGOs" ([SB, Vorwort, K. 15]). Unser P1 sagt "alle". Diese Datei legt eine
Variante von Poschardts Theorie an, die nur die schwache Lesart
`sb_k15_schwach` voraussetzt, und prüft, was dann noch hält.

## Ergebnis

* **Kein bisheriger Satz hängt an der Stärke von P1.** Der Transfersatz
  (`bueckt_schwach`), das Gegenmodell ohne Ratchet und `keine_umkehr`
  gehen auch schwach durch. Der Allquantor in P1 ist bisher nicht tragend.
* **Die Übersetzung aus Moldbug braucht eine neue Brücke B0:** Die Kathedrale
  ist nicht leer (`interpretationSchwach`).
* **Die starke Lesart hat ein degeneriertes Modell:** Ohne Shitbürger ist
  *jede* Idee Zeitgeist (`stark_leere_elite`). Die schwache Lesart schließt das
  aus: Sie erzwingt, dass es Shitbürger gibt (`schwach_elite_nichtleer`).
  Auch das spricht für die schwache Lesart als die textnähere.
* **Die schwache Lesart ist echt schwächer** (`schwach_nicht_stark`).
-/

namespace Kathedrale

open Stellen

/-- Poschardt mit schwacher Lesart von P1. P2 und P3 wie bisher. -/
structure TheorieSchwach extends Poschardt.Signatur where
  /-- P1 schwach, = `sb_k15_schwach` (siehe `p1_stelle`). -/
  p1 : ∀ t i,
    ((∀ a, shitbuerger a → vertritt a t i) → zeitgeist t i) ∧
    (zeitgeist t i → ∃ a, shitbuerger a ∧ vertritt a t i)
  bueck_def : ∀ a, bueckbuerger a ↔
    buergerlich a ∧ ∃ t i, zeitgeist t i ∧ vertritt a t i ∧ ¬ ueberzeugt a i
  motiv : ∀ a, bueckbuerger a → feige a

theorem TheorieSchwach.p1_stelle (P : TheorieSchwach) :
    sb_k15_schwach.lesart P.toSignatur :=
  P.p1

/-! ## Von stark zu schwach -/

/-- Jede Poschardt-Theorie mit starkem P1 ist auch eine mit schwachem,
    sobald es einen Shitbürger gibt. -/
def Poschardt.Theorie.alsSchwach (P : Poschardt.Theorie)
    (a₀ : P.Akteur) (h₀ : P.shitbuerger a₀) : TheorieSchwach where
  toSignatur := P.toSignatur
  p1         := sb_k15_stark_schwach P.toSignatur P.hegemonie a₀ h₀
  bueck_def  := P.bueck_def
  motiv      := P.motiv

/-! ## Die Übersetzung aus Moldbug -/

/-- Moldbug → Poschardt (schwach). Neue Brückenannahme **B0**: Es gibt
    mindestens ein Mitglied der Kathedrale. -/
def interpretationSchwach (M : Moldbug.Theorie) (B : Bruecke M)
    (a₀ : M.Akteur) (h₀ : M.kathedrale a₀) : TheorieSchwach :=
  (interpretation M B).alsSchwach a₀ h₀

/-- Der Transfersatz gilt auch schwach: Bei Moldbug wird jeder Konservative,
    der eine ermächtigende Idee nicht teilt, zum Bückbürger. -/
theorem bueckt_schwach (M : Moldbug.Theorie) (B : Bruecke M)
    (a₀ : M.Akteur) (h₀ : M.kathedrale a₀)
    (a : M.Akteur) (i : M.Idee)
    (hk : M.konservativ a) (he : M.ermaechtigt i) (hu : ¬ B.ueberzeugt a i) :
    (interpretationSchwach M B a₀ h₀).bueckbuerger a :=
  konservativ_ohne_ueberzeugung_bueckt M B a i hk he hu

/-! ## Leere Elite -/

/-- Starke Lesart: Gibt es keinen Shitbürger, ist *jede* Idee Zeitgeist
    (der Allquantor ist leer erfüllt). Ein degeneriertes Modell. -/
theorem stark_leere_elite (σ : Poschardt.Signatur)
    (h : sb_k15_stark.lesart σ) (hleer : ∀ a, ¬ σ.shitbuerger a) :
    ∀ t i, σ.zeitgeist t i :=
  fun t i => (h t i).2 (fun a ha => (hleer a ha).elim)

/-- Schwache Lesart: Sie erzwingt, dass es Shitbürger gibt
    (sofern es überhaupt Ideen gibt). -/
theorem schwach_elite_nichtleer (σ : Poschardt.Signatur)
    (h : sb_k15_schwach.lesart σ) (t : Nat) (i : σ.Idee) :
    ∃ a, σ.shitbuerger a :=
  Classical.byContradiction fun hne =>
    match (h t i).2 ((h t i).1 (fun a ha => (hne ⟨a, ha⟩).elim)) with
    | ⟨a, ha, _⟩ => hne ⟨a, ha⟩

/-! ## Die schwache Lesart ist echt schwächer -/

/-- Zwei Shitbürger; nur einer vertritt die Idee, und sie ist trotzdem
    Zeitgeist. Schwach erfüllt, stark nicht. -/
def zweiShitbuerger : Poschardt.Signatur where
  Akteur       := Bool
  Idee         := Unit
  shitbuerger  := fun _ => True
  buergerlich  := fun _ => False
  bueckbuerger := fun _ => False
  vertritt     := fun a _ _ => a = true
  ueberzeugt   := fun _ _ => True
  zeitgeist    := fun _ _ => True
  feige        := fun _ => False

theorem schwach_nicht_stark :
    sb_k15_schwach.lesart zweiShitbuerger ∧
    ¬ sb_k15_stark.lesart zweiShitbuerger :=
  ⟨fun _ _ => ⟨fun _ => trivial, fun _ => ⟨true, trivial, rfl⟩⟩,
   fun h => absurd (show false = true from (h 0 ()).1 trivial false trivial) (by decide)⟩

end Kathedrale
