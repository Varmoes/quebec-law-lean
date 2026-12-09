import QuebecLaw.Police.EthicsDecisionsAndAppeals

namespace QuebecLaw.Police

example : ¬ ethicsCitationAmendmentAllowed True True False := by
  simp [ethicsCitationAmendmentAllowed]

example : ethicsPenaltyAllowed (.unpaidSuspension 60) 20 34 True := by
  simp [ethicsPenaltyAllowed, EthicsPenalty.withinStatutoryRange]

example : ¬ ethicsPenaltyAllowed (.unpaidSuspension 61) 20 34 True := by
  simp [ethicsPenaltyAllowed, EthicsPenalty.withinStatutoryRange]

example : ¬ ethicsAdditionalMeasureAllowed .refresherTraining True False := by
  simp [ethicsAdditionalMeasureAllowed]

example : ethicsBackPayExcessPeriod 45 30 = 15 := rfl

example : ¬ ethicsAppealLeaveAvailable True True True False := by simp [ethicsAppealLeaveAvailable]

example : ethicsLeaveApplicationTimely 1 32 True True := by simp [ethicsLeaveApplicationTimely]

example : ¬ ethicsLeaveApplicationTimely 1 32 True False := by simp [ethicsLeaveApplicationTimely]

example : ethicsIncidentalAppealTimely 10 40 True True := by simp [ethicsIncidentalAppealTimely]

example : ¬ ethicsAppealStayAllowed True True False True := by simp [ethicsAppealStayAllowed]

end QuebecLaw.Police
