import QuebecLaw.Police.MinisterialOversightAndOffences

namespace QuebecLaw.Police

example : ¬ policeOversightGuidelineRequirements True True True True := by
  simp [policeOversightGuidelineRequirements]

example : ¬ streetCheckGuidelineRequirements True True True False True := by
  simp [streetCheckGuidelineRequirements]

example : policeSection311Fine = ⟨500, 10000⟩ := rfl

example : ¬ policeOffDutyPropertyOffence True True False True := by
  simp [policeOffDutyPropertyOffence]

example : policeOffDutyPropertyOffence True True False False := by
  simp [policeOffDutyPropertyOffence]

example : policeContinuingOffenceFine 3 false = ⟨1500, 9000⟩ := rfl

example : policeContinuingOffenceFine 3 true = ⟨3000, 18000⟩ := rfl

example : policeParticipationFine (policeContinuingOffenceFine 3 true) true true =
    ⟨6000, 36000⟩ := rfl

example : policeParticipationFine policeSection310Fine true false = policeSection310Fine := rfl

end QuebecLaw.Police
