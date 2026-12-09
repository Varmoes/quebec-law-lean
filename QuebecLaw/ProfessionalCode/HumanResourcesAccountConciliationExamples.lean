import QuebecLaw.ProfessionalCode.HumanResourcesAccountConciliation

namespace QuebecLaw.ProfessionalCode.HumanResourcesAccountConciliation

example : ¬ conciliationBeforeService 20 20 := by
  unfold conciliationBeforeService
  decide

example : arbitrationWindowOpen True (.reportReceived 15) := by
  unfold arbitrationWindowOpen
  decide

example : ¬ arbitrationWindowOpen True (.reportReceived 16) := by
  unfold arbitrationWindowOpen
  decide

example : arbitrationWindowOpen True (.noReport 45) := by
  unfold arbitrationWindowOpen
  decide

example : ¬ recusalRequestAdmissible 10 True True False := by
  unfold recusalRequestAdmissible
  decide

example : ¬ decisionTimely 61 True False := by
  unfold decisionTimely
  decide

example : arbitrationFeeAwardWithinLimits 20 30 200 := by
  unfold arbitrationFeeAwardWithinLimits
  decide

example : ¬ arbitrationFeeAwardWithinLimits 21 30 200 := by
  unfold arbitrationFeeAwardWithinLimits
  decide

example : ¬ conciliationFormComplete True True False True True True True True True True := by
  unfold conciliationFormComplete
  decide

example : arbitrationFormComplete True True True True True True True True True True True := by
  unfold arbitrationFormComplete
  decide

end QuebecLaw.ProfessionalCode.HumanResourcesAccountConciliation
