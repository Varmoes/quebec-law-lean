import QuebecLaw.Engineers.AccountArbitration

namespace QuebecLaw.Engineers.AccountArbitration

example : accountConciliationApplicationTimely True True True 60 := by
  simp [accountConciliationApplicationTimely]

example : ¬ ordinaryAccountRecoveryWaitingPeriodSatisfied True True 59 := by
  simp [ordinaryAccountRecoveryWaitingPeriodSatisfied]

example : ¬ clientArbitrationApplicationTimely True True True True 16 := by
  simp [clientArbitrationApplicationTimely]

example : arbitrationPanelSizeCompliant True 999999 1 := by
  simp [arbitrationPanelSizeCompliant]

example : arbitrationPanelSizeCompliant True 1000000 3 := by
  simp [arbitrationPanelSizeCompliant]

example : ¬ arbitrationHearingNoticeTimely True True 9 := by
  simp [arbitrationHearingNoticeTimely]

example : arbitrationAwardFormAndTimingCompliant True True True True 45 := by
  simp [arbitrationAwardFormAndTimingCompliant]

example : ¬ orderArbitrationFeeAwardWithinCap True 100000 20000 15001 := by
  simp [orderArbitrationFeeAwardWithinCap]

example : ¬ awardForcedExecutionAvailable True False := by
  simp [awardForcedExecutionAvailable]

example : ¬ arbitrationApplicationFormComplete True True True True True True True False := by
  simp [arbitrationApplicationFormComplete]

end QuebecLaw.Engineers.AccountArbitration
