import QuebecLaw.ProfessionalCode.SocialWorkerFeeDisputes

namespace QuebecLaw.ProfessionalCode.SocialWorkerFeeDisputes

example : paidAccountConciliationAvailable True True true 70 45 := by
  simp [paidAccountConciliationAvailable]

example : ¬ paidAccountConciliationAvailable True True false 70 45 := by
  simp [paidAccountConciliationAvailable]

example : ¬ conciliationNoticeComplies False False True True 3 := by
  simp [conciliationNoticeComplies]

example : arbitrationPanelSize 149999 = 1 := by decide
example : arbitrationPanelSize 150000 = 3 := by decide

example : ¬ arbitratorDepartureDispositionComplies True True False True False := by
  simp [arbitratorDepartureDispositionComplies]

example : orderArbitrationExpensesWithinCap 100 1000 := by
  simp [orderArbitrationExpensesWithinCap]

example : awardBindsParties True True ∧ ¬ awardForcedExecutionAvailable False := by
  simp [awardBindsParties, awardForcedExecutionAvailable]

example : ¬ scheduleIApplicationComplies True True True True True True True False := by
  simp [scheduleIApplicationComplies]

end QuebecLaw.ProfessionalCode.SocialWorkerFeeDisputes
