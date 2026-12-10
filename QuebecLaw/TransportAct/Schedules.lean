namespace QuebecLaw.TransportAct.Schedules

/-- Schedule A lists territorial units. The unit and its legally applicable
    boundaries must be verified for the relevant time. -/
def contributionTerritories : List String :=
  [ "Communauté métropolitaine de Montréal", "Communauté métropolitaine de Québec",
    "Ville de Gatineau", "Municipalité de Cantley", "Municipalité de Chelsea",
    "Ville de Trois-Rivières", "Paroisse de Saint-Maurice", "Wolinak Indian Reserve",
    "Ville de Saguenay", "Municipalité de Saint-Fulgence", "Municipalité de Saint-Honoré",
    "Canton de Tremblay", "Ville de Sherbrooke", "Municipalité d’Ascot Corner",
    "Canton de Hatley", "Paroisse de Saint-Denis-de-Brompton", "Municipalité de Stoke",
    "Ville de Saint-Jérôme" ]

def withinContributionTerritory (editionApplies locationInTerritorialUnit : Prop)
    (territory : String) : Prop :=
  editionApplies ∧ locationInTerritorialUnit ∧ contributionTerritories.contains territory = true

/-- For the numbered subdivisions of section 165 use `numberedSubdivision`.
    Other text of that section uses `otherSectionText`. -/
inductive PredecessorPart
  | otherSectionText
  | numberedSubdivision (number : Nat)
  | letteredParagraph (label : Char)

def december1977Exception (sectionNumber : Nat) (part : PredecessorPart) : Prop :=
  (126 ≤ sectionNumber ∧ sectionNumber ≤ 144) ∨
    (149 ≤ sectionNumber ∧ sectionNumber ≤ 156) ∨
    (sectionNumber = 165 ∧
      match part with
      | .numberedSubdivision number => 2 ≤ number ∧ number ≤ 4
      | _ => False) ∨
    sectionNumber = 166 ∨ (168 ≤ sectionNumber ∧ sectionNumber ≤ 174) ∨
    (176 ≤ sectionNumber ∧ sectionNumber ≤ 181) ∨ sectionNumber = 186

def december1977VersionRepealed (revisedChapterCommenced partInVersion : Prop)
    (sectionNumber : Nat) (part : PredecessorPart) : Prop :=
  revisedChapterCommenced ∧ partInVersion ∧ ¬ december1977Exception sectionNumber part

/-- The November 1980 schedule repeals entire sections and specific lettered paragraphs. -/
def november1980VersionRepealed (chapterUpdateCommenced partInVersion : Prop)
    (sectionNumber : Nat) (part : PredecessorPart) : Prop :=
  chapterUpdateCommenced ∧ partInVersion ∧
    ((127 ≤ sectionNumber ∧ sectionNumber ≤ 129) ∨
      (131 ≤ sectionNumber ∧ sectionNumber ≤ 134) ∨
      (136 ≤ sectionNumber ∧ sectionNumber ≤ 141) ∨ sectionNumber = 143 ∨
      match part with
      | .letteredParagraph label =>
          (sectionNumber = 130 ∧ (label = 'b' ∨ label = 'c' ∨ label = 'd')) ∨
          ((sectionNumber = 135 ∨ sectionNumber = 142) ∧ (label = 'b' ∨ label = 'c'))
      | _ => False)

def january1984VersionRepealed (chapterUpdateCommenced partInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧ partInVersion ∧ sectionNumber = 144

end QuebecLaw.TransportAct.Schedules
