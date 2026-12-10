import QuebecLaw.Watercourses.Provisions001To064

namespace QuebecLaw.Watercourses.Provisions001To064

example : ¬ stateWaterWorksConcessionRequired True True := by
  simp [stateWaterWorksConcessionRequired]

example : industrialWaterPowerExpropriationGate 150 True False False := by
  simp [industrialWaterPowerExpropriationGate]

example : ¬ ordinaryTimberNoticeLeadTimeSatisfied 6 := by
  simp [ordinaryTimberNoticeLeadTimeSatisfied]

example : lowBridgePrecautionsDutyTriggered 100 True True := by
  simp [lowBridgePrecautionsDutyTriggered]

end QuebecLaw.Watercourses.Provisions001To064
