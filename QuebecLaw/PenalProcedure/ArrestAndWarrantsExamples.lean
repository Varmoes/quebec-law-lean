import QuebecLaw.PenalProcedure.ArrestAndWarrants

namespace QuebecLaw.PenalProcedure.ArrestAndWarrants

example : ¬ ordinarySecurityPermitted True True True 17 := by simp [ordinarySecurityPermitted]

example : custodyTransferRequired True True False := by simp [custodyTransferRequired]

example : ¬ initialJudicialAppearanceComplies True True True False False 25 := by
  simp [initialJudicialAppearanceComplies]

example : technologicalAppearancePermitted True True True False False True True := by
  simp [technologicalAppearancePermitted]

example : ¬ technologicalAppearancePermitted True True True True False True True := by
  simp [technologicalAppearancePermitted]

example : ¬ judicialReleaseSecurityWithinAgeLimit 17 50001 := by
  simp [judicialReleaseSecurityWithinAgeLimit]

example : ¬ continuedDetentionTrialTimely True 9 := by simp [continuedDetentionTrialTimely]

example : ¬ dwellingEntryNoticeComplies False True False := by
  simp [dwellingEntryNoticeComplies]

end QuebecLaw.PenalProcedure.ArrestAndWarrants
