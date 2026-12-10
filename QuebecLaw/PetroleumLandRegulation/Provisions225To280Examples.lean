import QuebecLaw.PetroleumLandRegulation.Provisions225To280

namespace QuebecLaw.PetroleumLandRegulation.Provisions225To280

private def verified : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : ¬ testPeriodWithinMaximum verified True true 241 := by
  simp [testPeriodWithinMaximum]

example : testPeriodWithinMaximum verified True false 365 := by
  simp [testPeriodWithinMaximum, verified]

example : ¬ batteryWellTestingFrequencyMet verified True True False False := by
  simp [batteryWellTestingFrequencyMet]

example : ¬ brineInitialNoticesTimely verified True True 14 29 := by
  simp [brineInitialNoticesTimely]

example : brineRenewalConditionsMet verified True True True 24 60 := by
  simp [brineRenewalConditionsMet, verified]

example : brineRenewalTerm verified True 5 := by simp [brineRenewalTerm, verified]

example : monthlyBrineReportSentOnTime verified True True True 25 := by
  simp [monthlyBrineReportSentOnTime, verified]

example : brineMonthlyRoyaltyMatches verified True 300 100 0 0 0 0 5 := by
  unfold brineMonthlyRoyaltyMatches verified
  decide

example : brineMonthlyRoyaltyMatches verified True 1001 0 0 0 400 40 40 := by
  unfold brineMonthlyRoyaltyMatches verified
  decide

example : ¬ brineMonthlyRoyaltyMatches verified True 1000 100 100 0 100 0 5 := by
  unfold brineMonthlyRoyaltyMatches verified
  decide

example : ¬ temporaryClosurePreWorkAssessmentMet unverified True True True False False := by
  simp [temporaryClosurePreWorkAssessmentMet, unverified]

end QuebecLaw.PetroleumLandRegulation.Provisions225To280
