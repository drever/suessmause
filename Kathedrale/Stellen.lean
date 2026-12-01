import Kathedrale.Kospan

/-!
# Textstellen als Lesarten

Der Konnex zum echten Text. Jede Textstelle bekommt einen Namen und eine
**Lesart**: eine Aussage über eine Signatur. Ob die Lesart den Text trifft,
lässt sich nicht beweisen, sondern nur durch Nachlesen der Quelle prüfen. Alles
danach ist Beweis.

Konventionen:

* Name: `<quelle>_<stelle>_<lesart>`, z. B. `sb_k15_stark`.
* Docstring: Beleg, kurzes Zitat oder Paraphrase, und was die Lesart daraus
  macht.
* Mehrere Lesarten derselben Stelle stehen nebeneinander. Sätze der Form
  "Lesart A ⇒ Lesart B" ordnen sie nach Stärke.
* Ein Satz, der eine Textstelle benutzt, nimmt ihre Lesart als *Hypothese*.
  So sieht man an der Signatur jedes Satzes, auf welchen Stellen und welchen
  Lesarten er steht.

Pilot mit zwei Stellen aus Poschardts *Shitbürgertum*.
-/

namespace Kathedrale

/-- Eine Textstelle mit einer Lesart über Signaturen vom Typ `Sig`. -/
structure Stelle (Sig : Type 1) where
  quelle : String
  lesart : Sig → Prop

namespace Stellen

/-! ## [SB, Vorwort, K. 15]: Hegemonie

Poschardt: Das Shitbürgertum hat kulturelle Hegemonie aufgebaut und kontrolliert
"weite Teile" des Kultur- und Wissenschaftsbetriebs, "nahezu alle Amtskirchen"
und rund vier Fünftel der NGOs. -/

/-- Lesart *stark* (so steht P1 bisher im Modell): Zeitgeist ist genau, was
    *alle* Shitbürger vertreten. Stärker als der Text. -/
abbrev sb_k15_stark : Stelle Poschardt.Signatur where
  quelle := "SB, Vorwort, K. 15"
  lesart := fun σ => ∀ t i,
    σ.zeitgeist t i ↔ ∀ a, σ.shitbuerger a → σ.vertritt a t i

/-- Lesart *schwach*, näher an "weite Teile": Was alle Shitbürger vertreten,
    wird Zeitgeist; und Zeitgeist wird von mindestens einem Shitbürger
    vertreten. -/
abbrev sb_k15_schwach : Stelle Poschardt.Signatur where
  quelle := "SB, Vorwort, K. 15"
  lesart := fun σ => ∀ t i,
    ((∀ a, σ.shitbuerger a → σ.vertritt a t i) → σ.zeitgeist t i) ∧
    (σ.zeitgeist t i → ∃ a, σ.shitbuerger a ∧ σ.vertritt a t i)

/-- Die starke Lesart impliziert die schwache, sobald es überhaupt einen
    Shitbürger gibt. -/
theorem sb_k15_stark_schwach (σ : Poschardt.Signatur)
    (h : sb_k15_stark.lesart σ) (a₀ : σ.Akteur) (h₀ : σ.shitbuerger a₀) :
    sb_k15_schwach.lesart σ :=
  fun t i => ⟨(h t i).2, fun hz => ⟨a₀, h₀, (h t i).1 hz a₀ h₀⟩⟩

/-- Poschardts Axiom P1 im Modell *ist* die starke Lesart von K. 15. -/
theorem p1_ist_sb_k15_stark (P : Poschardt.Theorie) :
    sb_k15_stark.lesart P.toSignatur :=
  P.hegemonie

/-! ## [SB, Der Freiheitsneid, K. 92]: Umkehr

Poschardt: Nach Trumps Sieg 2024 falle in den USA "der neue Zeitgeist" über das
Shitbürgertum her; dessen Hybris habe es angreifbar gemacht. -/

/-- Lesart: Es gibt eine Idee, die zu einem Zeitpunkt Zeitgeist ist und danach
    nicht mehr. (P7, `Poschardt.Umkehr`) -/
abbrev sb_k92_umkehr : Stelle Poschardt.Signatur where
  quelle := "SB, Der Freiheitsneid, K. 92"
  lesart := fun σ => ∃ t i, σ.zeitgeist t i ∧ ¬ σ.zeitgeist (t + 1) i

/-- **Von der Textstelle zur Folgerung.** Unter dieser Lesart von K. 92 lässt
    sich Poschardt nicht in Schelsky übersetzen: Schelskys S3 (Ratchet)
    verbietet die Umkehr. Wer den Kospan retten will, muss entweder die Lesart
    von K. 92 bestreiten oder die Kodierung von S3 abschwächen. -/
theorem sb_k92_bricht_kospan (S : Schelsky.Politik) :
    ¬ sb_k92_umkehr.lesart (alsPoschardt S).toSignatur :=
  fun ⟨t, i, h1, h2⟩ => h2 (S.langfristig t i h1)

end Stellen
end Kathedrale
