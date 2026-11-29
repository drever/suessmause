/-!
# Poschardt: Shitbürgertum und Bückbürgertum

Eigene Signatur, unabhängig von Moldbug formuliert.
Primärtexte:
* "Shitbürgertum" (Westend 2025)
* "Bückbürgertum" (Westend 2026)

Vorläufige Quelle: die Leseprobe "Shitbürgertum in einfacher Sprache"
(Westend 2025), zitiert als `[ES, S. n]`. Das ist eine *Paraphrase des Verlags*
in dritter Person ("Der Autor meint …"), also eine eigene Schicht zwischen Text
und Kodierung. Belege sind später durch das Original zu ersetzen.

Anders als bei Moldbug gibt es hier `ueberzeugt` (innere Überzeugung,
getrennt vom öffentlichen Vertreten) und ein psychologisches Motiv.
-/

namespace Kathedrale.Poschardt

/-- Grundbegriffe. -/
structure Signatur where
  Akteur       : Type
  Idee         : Type
  /-- Gehört zum (links-grünen, staatstreuen) Shitbürgertum. -/
  shitbuerger  : Akteur → Prop
  /-- Konservativ oder liberal. -/
  buergerlich  : Akteur → Prop
  bueckbuerger : Akteur → Prop
  /-- Öffentliches Vertreten von `i` zum Zeitpunkt `t`. -/
  vertritt     : Akteur → Nat → Idee → Prop
  /-- Innere Überzeugung. -/
  ueberzeugt   : Akteur → Idee → Prop
  zeitgeist    : Nat → Idee → Prop
  /-- Angst, uncool, altmodisch, nicht auf der Höhe der Zeit zu sein. -/
  fuerchtetStatusverlust : Akteur → Prop

/-- Axiome, die Poschardt (nach unserer Lesart) vertritt. -/
structure Theorie extends Signatur where
  /-- P1: Der Zeitgeist ist, was das Shitbürgertum vertritt.
      [ES, S. 12]: Das Shitbürgertum hat den Staat erobert und kontrolliert
      Kultur, Medien, Bildung, Kirchen und staatsnahe NGOs, vor allem dort,
      wo es um Sprache, Werte und Moral geht. -/
  hegemonie : ∀ t i, zeitgeist t i ↔ ∀ a, shitbuerger a → vertritt a t i
  /-- P2: Bückbürger sind Bürgerliche, die den Zeitgeist wider ihre
      Überzeugung vertreten. [ES, S. 10]: Die Mitte habe sich zu lange
      gebückt und nicht gewehrt. Das "wider Überzeugung" stammt aus dem
      Klappentext von "Bückbürgertum", nicht aus [ES]. -/
  bueck_def : ∀ a, bueckbuerger a ↔
    buergerlich a ∧ ∃ t i, zeitgeist t i ∧ vertritt a t i ∧ ¬ ueberzeugt a i
  /-- P3: Psychologische Ursache des Bückens. [ES, S. 9]: Der Autor nennt
      seine eigenen Annäherungsversuche an das Milieu im Rückblick feige.
      Feigheit passt besser zu Schelskys "Herrschaftsfeigheit" (S. 161) als
      der Name `fuerchtetStatusverlust`. -/
  motiv : ∀ a, bueckbuerger a → fuerchtetStatusverlust a

/-- P7 (Kandidat, noch kein Axiom): Umkehr. Poschardt erwartet, dass die
    Dominanz endet: "Vibe Change" [ES, S. 7], ihre Zeit sei vorbei [ES, S. 11],
    ein politischer Wechsel stehe bevor [ES, S. 10]. -/
abbrev Umkehr (P : Theorie) : Prop :=
  ∃ t i, P.zeitgeist t i ∧ ¬ P.zeitgeist (t + 1) i

/-- Gegenmodell: Poschardts Axiome erzwingen *keinen* Ratchet.
    Der Zeitgeist kann wieder verschwinden. Ob Poschardt einen Ratchet
    behauptet, ist am Text zu prüfen; wenn ja, ist er als P4 zu ergänzen. -/
def ohneRatchet : Theorie where
  Akteur       := Unit
  Idee         := Unit
  shitbuerger  := fun _ => True
  buergerlich  := fun _ => False
  bueckbuerger := fun _ => False
  vertritt     := fun _ t _ => t = 0
  ueberzeugt   := fun _ _ => True
  zeitgeist    := fun t _ => t = 0
  fuerchtetStatusverlust := fun _ => False
  hegemonie    := fun _ _ => ⟨fun h _ _ => h, fun h => h () trivial⟩
  bueck_def    := fun _ => ⟨fun h => h.elim, fun h => h.1.elim⟩
  motiv        := fun _ h => h

theorem zeitgeist_nicht_monoton :
    ∃ (P : Theorie) (t : Nat) (i : P.Idee),
      P.zeitgeist t i ∧ ¬ P.zeitgeist (t + 1) i :=
  ⟨ohneRatchet, 0, (), by show (0 : Nat) = 0; rfl,
   by intro h; exact Nat.succ_ne_zero 0 h⟩

end Kathedrale.Poschardt
