import QuebecLaw.TransportAct.Schedules

open QuebecLaw.TransportAct.Schedules

example : contributionTerritories.length = 18 := by decide
example : withinContributionTerritory True True "Ville de Gatineau" := by
  exact ⟨trivial, trivial, by decide⟩
example : ¬ december1977VersionRepealed True True 165 (.numberedSubdivision 2) := by
  simp [december1977VersionRepealed, december1977Exception]
example : december1977VersionRepealed True True 165 .otherSectionText := by
  simp [december1977VersionRepealed, december1977Exception]
example : november1980VersionRepealed True True 135 (.letteredParagraph 'b') := by
  simp [november1980VersionRepealed]
example : ¬ november1980VersionRepealed True True 135 (.letteredParagraph 'd') := by
  simp [november1980VersionRepealed]
example : january1984VersionRepealed True True 144 := by simp [january1984VersionRepealed]
