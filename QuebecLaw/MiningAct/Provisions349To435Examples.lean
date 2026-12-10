import QuebecLaw.MiningAct.Provisions349To435

namespace QuebecLaw.MiningAct.Provisions349To435

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : surfaceSuspensionReviewTimely verified True 10 := by
  simp [surfaceSuspensionReviewTimely, verified]
example : ¬ surfaceSuspensionReviewTimely verified True 11 := by
  simp [surfaceSuspensionReviewTimely]
example : governmentMayRevokeForInactivity verified True True False 10 := by
  simp [governmentMayRevokeForInactivity, verified]
example : ¬ governmentMayRevokeForInactivity verified True True True 10 := by
  simp [governmentMayRevokeForInactivity]
example : ¬ revocationWaitingPeriodMet verified True 89 := by
  simp [revocationWaitingPeriodMet]
example : revocationWaitingPeriodMet verified True 90 := by
  simp [revocationWaitingPeriodMet, verified]
example : ¬ section288InitialOpening verified 31 539 := by
  simp [section288InitialOpening]
example : section288InitialOpening verified 31 540 := by
  simp [section288InitialOpening, verified]
example : ¬ contestationFilingMet unverified True 30 := by
  simp [contestationFilingMet, unverified]
example : ¬ privateParcelMineralWithdrawn verified True True True False False True := by
  simp [privateParcelMineralWithdrawn]
example : ¬ regionalMunicipalityMayRequestChange verified True True True True False := by
  simp [regionalMunicipalityMayRequestChange]
example : ¬ accessOrderAuthorized verified True True 2 := by
  simp [accessOrderAuthorized]

end QuebecLaw.MiningAct.Provisions349To435
