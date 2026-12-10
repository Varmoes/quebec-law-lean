import QuebecLaw.EnvironmentQuality.Provisions316To360

namespace QuebecLaw.EnvironmentQuality.Provisions316To360

example : ¬ ResidualDivisionExcluded True True False False := by
  simp [ResidualDivisionExcluded]

example : ¬ InitialDraftDeemedCompliant False 119 := by
  simp [InitialDraftDeemedCompliant]

example : AmendedDraftDeemedCompliant False 60 := by
  simp [AmendedDraftDeemedCompliant]

example : ¬ SocieteIndemnityWithinCap 4 100 := by
  simp [SocieteIndemnityWithinCap]

end QuebecLaw.EnvironmentQuality.Provisions316To360
