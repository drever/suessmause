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

Original: Kindle-Ausgabe, zitiert als `[SB, Kapitel, K. n]` ("Page n of 148";
Kindle-Seiten können von den Anzeigeeinstellungen abhängen).
Abgleich Vorwort (K. 12–18) mit [ES, S. 11–14]: Die Paraphrase ist inhaltlich
meist treu, *fügt aber Prognosen hinzu*. Im Original-Vorwort steht nicht, ihre
Zeit sei vorbei. [ES] ist deshalb für P7 kein Beleg.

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
  /-- Feigheit: dem Konflikt mit dem Milieu ausweichen [ES, S. 9].
      Dazu gehört bei Poschardt die Angst, uncool oder altmodisch zu wirken. -/
  feige        : Akteur → Prop

/-- Axiome, die Poschardt (nach unserer Lesart) vertritt. -/
structure Theorie extends Signatur where
  /-- P1: Der Zeitgeist ist, was das Shitbürgertum vertritt.
      [SB, Vorwort, K. 15]: Es hat kulturelle Hegemonie aufgebaut (explizit
      nach Gramsci), kontrolliert weite Teile des Kultur- und
      Wissenschaftsbetriebs, nahezu alle Amtskirchen, rund vier Fünftel der
      NGOs; dem ÖRR kommt eine besondere Rolle zu. K. 12: "Marsch durch die
      Institutionen"; K. 17: freiwillige "Gleichschaltung" der vierten Gewalt.
      Kodierungsproblem: Poschardt sagt "weite Teile", "nahezu alle",
      "vier Fünftel", nicht "alle". Der Allquantor ist zu stark
      (bei Moldbugs K4 ebenso). -/
  hegemonie : ∀ t i, zeitgeist t i ↔ ∀ a, shitbuerger a → vertritt a t i
  /-- P2: Bückbürger sind Bürgerliche, die den Zeitgeist wider ihre
      Überzeugung vertreten. [ES, S. 10]: Die Mitte habe sich zu lange
      gebückt und nicht gewehrt. Das "wider Überzeugung" stammt aus dem
      Klappentext von "Bückbürgertum", nicht aus [ES].
      Beispiel [SB, Vorwort, K. 17]: Merkels "bemerkenswert frühe
      Selbstaufgabe" nach dem liberalen Leipziger Parteitag 2003. -/
  bueck_def : ∀ a, bueckbuerger a ↔
    buergerlich a ∧ ∃ t i, zeitgeist t i ∧ vertritt a t i ∧ ¬ ueberzeugt a i
  /-- P3: Psychologische Ursache des Bückens. [ES, S. 9]: Der Autor nennt
      seine eigenen Annäherungsversuche an das Milieu im Rückblick feige.
      Das entspricht Schelskys "Herrschaftsfeigheit" (S. 161). -/
  motiv : ∀ a, bueckbuerger a → feige a

/-- P7 (Kandidat, noch kein Axiom): Umkehr.
    Dafür: "Vibe Change" [ES, S. 7] und politischer Wechsel [ES, S. 10],
    beides aus dem Vorvorwort, am Original noch zu prüfen.
    Dagegen: Im Original-Vorwort ist die Umkehr eine *Forderung*, keine
    Prognose. Das Shitbürgertum müsse eingehegt und zerlegt werden; Selbstkritik
    sei zu wünschen, davon könne er aber nicht ausgehen [SB, Vorwort, K. 17f.].
    Neu dafür, jetzt aus dem Original: In den USA falle nach Trumps Sieg 2024
    "der neue Zeitgeist" über das Shitbürgertum her; dessen Hybris habe es
    angreifbar gemacht [SB, Der Freiheitsneid, K. 92]. Damit ist P7 für die USA
    belegt, als Beschreibung, nicht nur als Forderung.
    Bemerkenswert: Nach [SB, K. 15] deutet das Shitbürgertum selbst Fukuyamas
    Ende der Geschichte als Auftrag für ein "ewig währendes" Regime. Den
    Ratchet glaubt also das Milieu, nicht Poschardt. -/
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
  feige        := fun _ => False
  hegemonie    := fun _ _ => ⟨fun h _ _ => h, fun h => h () trivial⟩
  bueck_def    := fun _ => ⟨fun h => h.elim, fun h => h.1.elim⟩
  motiv        := fun _ h => h

theorem zeitgeist_nicht_monoton :
    ∃ (P : Theorie) (t : Nat) (i : P.Idee),
      P.zeitgeist t i ∧ ¬ P.zeitgeist (t + 1) i :=
  ⟨ohneRatchet, 0, (), by show (0 : Nat) = 0; rfl,
   by intro h; exact Nat.succ_ne_zero 0 h⟩

/-! ## Freiheitsneid ([SB, Der Freiheitsneid, K. 91–95])

Kandidat, als eigene Erweiterung, damit die bestehenden Übersetzungen nicht
brechen. Neid ist eine *Relation*: `a` beneidet `b`. -/

structure Freiheitsneid (P : Theorie) where
  /-- Frei: lebt und genießt seine Freiheit; lässt sich nicht zum "Exemplar
      seines Milieus" degradieren (K. 94f.). -/
  frei      : P.Akteur → Prop
  neidisch  : P.Akteur → P.Akteur → Prop
  /-- Verfolgt totalitäre, autoritäre oder egalitäre Bestrebungen (K. 95). -/
  egalitaer : P.Akteur → Prop
  /-- N1 (K. 95): Nichts quält unfreie Menschen mehr als der Anblick freier.
      Kodierung zu stark: aus "quält" wird "beneidet". -/
  qual      : ∀ a b, ¬ frei a → frei b → neidisch a b
  /-- N2 (K. 95): Der Freiheitsneid ist der Antrieb aller totalitären,
      autoritären und egalitären Bestrebungen. Neid als *Ursache*. -/
  antrieb   : ∀ a, egalitaer a → ∃ b, frei b ∧ neidisch a b

/-- Aus N1 folgt: Sobald es einen einzigen freien Menschen gibt, ist jeder
    Unfreie neidisch. Das zeigt, wie stark N1 ist, und dass man für die
    Neid-Diagnose nichts über die einzelne Person wissen muss außer "unfrei". -/
theorem Freiheitsneid.alle_unfreien_neidisch {P : Theorie} (F : Freiheitsneid P)
    (b : P.Akteur) (hb : F.frei b) :
    ∀ a, ¬ F.frei a → ∃ c, F.neidisch a c :=
  fun a ha => ⟨b, F.qual a b ha hb⟩

/-! ## Aufstieg ([SB, Aufstiegsneid, K. 97–103])

Poschardt unterscheidet zwei Arten von Aufstieg:
* den staatlich geförderten Aufstieg nach 1968 (BAföG), der Loyalitäten
  konstruiert (K. 97), und
* den disruptiven, "virtuosen" Aufstieg aus dem Rand: HipHop, "Gangster",
  Musk (K. 99–103), Schumpeters schöpferische Zerstörung.

Neid kommt in den gelesenen Seiten kaum ausdrücklich vor, nur als Misstrauen des
Aufsteigers gegenüber denen, die in Wohlstand hineingeboren wurden (K. 97). -/

structure Aufstieg (P : Theorie) where
  /-- Über staatliche Förderung aufgestiegen (BAföG, K. 97). -/
  staatsaufsteiger : P.Akteur → Prop
  /-- Disruptiver Aufstieg, der sich Freiheiten "erkämpft" (K. 102). -/
  disruptiv        : P.Akteur → Prop
  /-- A1 (K. 97): Die staatliche Förderung konstruiert Loyalitäten zur Agenda
      der 68er; der Aufsteiger wird zum "Bückling im Marsch durch die
      Institutionen". Kodierung: dieselbe Form wie Moldbugs K5 (`outer_party`),
      mit `konservativ` ↦ `staatsaufsteiger`. -/
  loyalitaet : ∀ a t i, staatsaufsteiger a → P.zeitgeist t i →
                 ∃ t', t ≤ t' ∧ P.vertritt a t' i

/-- **Bücken ohne Feigheit.** Ein staatlich geförderter Aufsteiger, der eine
    herrschende Idee nicht teilt, vertritt sie trotzdem irgendwann, ohne dass
    dafür `feige` gebraucht wird. Poschardt hat also auch einen *strukturellen*
    Mechanismus des Bückens (Abhängigkeit), allerdings für eine andere Gruppe
    als die Bückbürger aus P2: Der Staatsaufsteiger ist nicht `buergerlich`. -/
theorem Aufstieg.bueckt_ohne_feigheit {P : Theorie} (A : Aufstieg P)
    (a : P.Akteur) (t : Nat) (i : P.Idee)
    (hs : A.staatsaufsteiger a) (hz : P.zeitgeist t i) (hu : ¬ P.ueberzeugt a i) :
    ∃ t', t ≤ t' ∧ P.vertritt a t' i ∧ ¬ P.ueberzeugt a i := by
  obtain ⟨t', hle, hv⟩ := A.loyalitaet a t i hs hz
  exact ⟨t', hle, hv, hu⟩

end Kathedrale.Poschardt
