/-!
# Schelsky: Priesterherrschaft der Intellektuellen

Helmut Schelsky, *Die Arbeit tun die anderen. Klassenkampf und
Priesterherrschaft der Intellektuellen*, 2. Aufl., Westdeutscher Verlag 1975.
Seitenzahlen nach der Druckausgabe.

Bauplan des Buches, wie wir ihn lesen:
* **Teil I** (S. 19–70) entwickelt im Anschluss an Max Weber eine *abstrakte*
  Theorie der Herrschaft durch Sinngebung (Hierokratie).
* **Grundthesen** (S. 12–16) und **Teil II** behaupten, dass die moderne
  "Reflexionselite" ein *Modell* dieser Theorie ist. Laut Schelsky entspricht
  sie dem früheren Klerus "in geradezu lächerlicher Ähnlichkeit" (S. 13).

Schelsky behauptet also selbst einen Theoriemorphismus (Klerus ↔ Intellektuelle).
Deshalb trennen wir `Hierokratie` (Teil I) von `Grundthesen` (der moderne Fall).
-/

namespace Kathedrale.Schelsky

/-- Teil I: Herrschaft durch Sinngebung, nach Weber. -/
structure Hierokratie where
  Akteur         : Type
  /-- Verfügt über die Leitbilder, nach denen andere ihr Leben führen (S. 40). -/
  sinnvermittler : Akteur → Prop
  /-- Politische Herrschaft, gestützt auf physischen Zwang (S. 19ff., 53). -/
  politisch      : Akteur → Prop
  /-- Lebt in wirklichem oder vermeintlichem Elend, ist der Welt nicht gewachsen (S. 41f.). -/
  ohnmaechtig    : Akteur → Prop
  /-- Folgt der angebotenen Sinngebung. -/
  unterwirftSich : Akteur → Prop
  /-- Die Herrschaftssysteme sind institutionalisiert ("Establishment", S. 54). -/
  etabliert      : Prop
  stuetzt        : Akteur → Akteur → Prop
  /-- H1 (S. 41f.): Wer am stärksten in Ohnmacht und Unsicherheit lebt, ist der
      Herrschaft durch Sinngebung am ehesten ausgeliefert.
      Kodierung: aus "am ehesten" wird eine Implikation (Brücke!). -/
  ohnmacht       : ∀ a, ohnmaechtig a → unterwirftSich a
  /-- H2 (S. 54): Sind geistliche und politische Herrschaft etabliert, stützen
      sie sich gegenseitig. -/
  gegenseitigkeit : etabliert → ∀ a b, sinnvermittler a → politisch b →
                      stuetzt a b ∧ stuetzt b a

/-- Grundthesen (S. 12–16): Die Reflexionselite als moderner Fall. -/
structure Grundthesen extends Hierokratie where
  /-- Äußerungen, Bücher, Debatten. -/
  Beitrag         : Type
  /-- Der Beitrag argumentiert auf der Ebene von Ideologie/Ideologiekritik. -/
  ideologisch     : Beitrag → Prop
  staerktElite    : Beitrag → Prop
  /-- Dient der Produktion lebenswichtiger Güter (S. 14). -/
  produzent       : Akteur → Prop
  /-- Monopol auf Information, Bildung, Öffentlichkeit (S. 14). -/
  monopol         : Prop
  /-- Die Herrschaft wird nicht als Klassenherrschaft bewusst (S. 14). -/
  maskiert        : Prop
  /-- Die Aufklärungskritik hat noch einen realen Gegner
      (dogmatische Kirche, absoluter Staat) (S. 16). -/
  realerGegner    : Prop
  /-- Die Kritik schlägt in einen eigenen Herrschaftsanspruch um (S. 16). -/
  herrschaftsanspruch : Prop
  /-- G1 Tarnung (S. 12f.): Wer den Konflikt als ideologischen führt, fördert
      auf Dauer die Herrschaft der "ideologisierenden Klasse", auch wenn er
      Gegenideologien produziert. -/
  tarnung         : ∀ b, ideologisch b → staerktElite b
  /-- G2 Neuer Klassengegensatz (S. 14): Sinnvermittler gegen Produzenten. -/
  klassengegensatz : ∀ a, sinnvermittler a → ¬ produzent a
  /-- G2' (S. 14): Die neue Klasse gründet auf dem Monopol der
      Vermittlungsmittel. -/
  monopol_gilt    : monopol
  /-- G3 Maskierung (S. 14): Weil die Herrschaft das Bewusstsein der anderen
      betrifft, gelingt ihre Verdeckung. -/
  maskierung      : monopol → maskiert
  /-- G4 Umschlag (S. 16): Kritik ohne realen Gegner wird zum
      Herrschaftsanspruch. -/
  umschlag        : ¬ realerGegner → herrschaftsanspruch
  /-- G4' (S. 16): Die Gegner der Aufklärung haben ihre Stellungen geräumt. -/
  gegner_geraeumt : ¬ realerGegner

/-- Aus G4 und G4' folgt der Herrschaftsanspruch der Reflexionselite. -/
theorem Grundthesen.anspruch (S : Grundthesen) : S.herrschaftsanspruch :=
  S.umschlag S.gegner_geraeumt

/-- Aus G2' und G3 folgt die Maskierung. -/
theorem Grundthesen.maskiert_gilt (S : Grundthesen) : S.maskiert :=
  S.maskierung S.monopol_gilt

/-- **Selbstanwendung.** Gilt eine Polemik gegen die Reflexionselite als
    *ideologischer* Beitrag, dann stärkt sie nach G1 die Elite, die sie angreift.
    Anwendung: Poschardts "Shitbürgertum"/"Bückbürgertum" oder auch
    Moldbugs Kathedralen-Kritik.

    Formal ist das trivial. Die ganze Last liegt auf der Brückenannahme
    `h : ideologisch b`. Schelsky selbst entgeht G1 nur, wenn seine Analyse
    als *soziologisch* (Herrschaft, Klasse) und nicht als ideologisch zählt.
    Das ist dieselbe Reflexivitätsfrage wie im Zorn-Projekt. -/
theorem polemik_staerkt (S : Grundthesen) (b : S.Beitrag)
    (h : S.ideologisch b) : S.staerktElite b :=
  S.tarnung b h

/-- Konsistenzcheck: die Axiome haben ein (triviales) Modell. -/
def spielzeug : Grundthesen where
  Akteur           := Unit
  sinnvermittler   := fun _ => True
  politisch        := fun _ => True
  ohnmaechtig      := fun _ => False
  unterwirftSich   := fun _ => True
  etabliert        := True
  stuetzt          := fun _ _ => True
  ohnmacht         := fun _ _ => trivial
  gegenseitigkeit  := fun _ _ _ _ _ => ⟨trivial, trivial⟩
  Beitrag          := Unit
  ideologisch      := fun _ => True
  staerktElite     := fun _ => True
  produzent        := fun _ => False
  monopol          := True
  maskiert         := True
  realerGegner     := False
  herrschaftsanspruch := True
  tarnung          := fun _ _ => trivial
  klassengegensatz := fun _ _ h => h
  monopol_gilt     := trivial
  maskierung       := fun _ => trivial
  umschlag         := fun _ => trivial
  gegner_geraeumt  := fun h => h

/-! ## Teil II.7: Die politische Herrschaft als Gegner (S. 157–162)

Wie Politiker der Heilsherrschaft nachgeben. Dieser Abschnitt enthält
*beide* Mechanismen: Moldbugs strukturellen (Zustimmungsgewinnung in der
Demokratie, S. 162) und Poschardts psychologischen ("Herrschaftsfeigheit",
S. 161). Eigene Signatur, damit Moldbug und Poschardt hineinübersetzt werden
können (`Kathedrale/Kospan.lean`). -/

/-- Signatur von II.7 (getrennt von den Axiomen, damit man Übersetzungen
    auf Signaturebene untersuchen kann, siehe `Degeneriert.lean`). -/
structure PolitikSig where
  Akteur          : Type
  /-- Argumente und Fragestellungen der sozialen Heilslehre. -/
  Lehre           : Type
  heilsverkuender : Akteur → Prop
  politiker       : Akteur → Prop
  vertritt        : Akteur → Nat → Lehre → Prop
  /-- `l` gehört zum Zeitpunkt `t` zur öffentlich herrschenden Heilsargumentation. -/
  heilslehre      : Nat → Lehre → Prop
  ueberzeugt      : Akteur → Lehre → Prop
  /-- "Auseinandersetzungsscheu und Herrschaftsfeigheit" (S. 161). -/
  herrschaftsfeige : Akteur → Prop
  /-- Mit `l` lässt sich in der Demokratie Zustimmung gewinnen (S. 162). -/
  gewinntZustimmung : Lehre → Prop
structure Politik extends PolitikSig where
  /-- S1 (S. 162): Die Heilsverkünder bestimmen die öffentlichen Fragestellungen.
      Kodierung wie Moldbug K4: herrschend = von allen Heilsverkündern vertreten. -/
  hegemonie   : ∀ t l, heilslehre t l ↔ ∀ a, heilsverkuender a → vertritt a t l
  /-- S2 (S. 162): Weil sich politische Führung über Zustimmung legitimieren muss,
      werden Gläubigkeiten "fast unvermeidlich" zum Machtgewinn ausgebeutet.
      Kodierung: Was Zustimmung gewinnt, wird herrschende Lehre. -/
  ausbeutung  : ∀ l, gewinntZustimmung l → ∃ t, heilslehre t l
  /-- S3 (S. 162): Diese Bündnisse sind langfristig immer zugunsten der
      Heilsherrschaft ausgegangen. Kodierung: Ratchet. -/
  langfristig : ∀ t l, heilslehre t l → heilslehre (t + 1) l
  /-- S4 (S. 162): Alle Parteien übernehmen die heilsverheißende Argumentation. -/
  anpassung   : ∀ a t l, politiker a → heilslehre t l →
                  ∃ t', t ≤ t' ∧ vertritt a t' l
  /-- S5 (S. 161): Wer als Politiker die Heilslehre gegen die eigene Überzeugung
      vertritt, ist herrschaftsfeige. Kodierung zu stark: Bei Schelsky
      "mischt sich" Feigheit nur "ein", neben liberaler Toleranz. -/
  feigheit    : ∀ a, politiker a →
                  (∃ t l, heilslehre t l ∧ vertritt a t l ∧ ¬ ueberzeugt a l) →
                  herrschaftsfeige a

end Kathedrale.Schelsky
