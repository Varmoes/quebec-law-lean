import QuebecLaw.EnergyBoard.Provisions185To230

namespace QuebecLaw.EnergyBoard.Provisions185To230

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : complaintMayBeExamined verified True False False 30 := by
  simp [complaintMayBeExamined, verified]

example : ¬ complaintMayBeExamined verified True True False 31 := by
  simp [complaintMayBeExamined]

example : complaintMayBeExamined verified True True True 31 := by
  simp [complaintMayBeExamined, verified]

example : ¬ initialMediationSuspensionMet verified True 31 := by
  simp [initialMediationSuspensionMet]

example : ¬ mediationResponseOnTime verified True True False 15 := by
  simp [mediationResponseOnTime]

example : governmentNonpaymentPenaltyWithinCap verified True 100 15 := by
  simp [governmentNonpaymentPenaltyWithinCap, verified]

example : ¬ governmentNonpaymentPenaltyWithinCap verified True 100 16 := by
  simp [governmentNonpaymentPenaltyWithinCap]

example : section116FineWithinBounds verified True false 50000 := by
  simp [section116FineWithinBounds, verified]

example : ¬ section117FineWithinBounds verified True true 5000 := by
  simp [section117FineWithinBounds]

example : ¬ policyDirectiveBinding unverified True True := by
  simp [policyDirectiveBinding, unverified]

end QuebecLaw.EnergyBoard.Provisions185To230
