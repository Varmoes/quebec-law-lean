import QuebecLaw.ColonizationRoads.Provisions001To017

namespace QuebecLaw.ColonizationRoads.Provisions001To017

example : weatherRestrictionThreshold True 19930331 True 1001 := by
  simp [weatherRestrictionThreshold, historicalScope]

example : ¬ weatherRestrictionThreshold True 19930331 True 1000 := by
  simp [weatherRestrictionThreshold, historicalScope]

example : ¬ weatherRestrictionThreshold True 19930401 True 1001 := by
  simp [weatherRestrictionThreshold, historicalScope]

example : ¬ municipalityMayCloseOnlyByMinisterialOrder True 19930331 True True False := by
  simp [municipalityMayCloseOnlyByMinisterialOrder, historicalScope]

example : roadAssignmentLocationAndDeclassificationGate True 19930331 True False False True := by
  simp [roadAssignmentLocationAndDeclassificationGate, historicalScope]

example : ¬ roadAssignmentLocationAndDeclassificationGate True 19930331 True True False True := by
  simp [roadAssignmentLocationAndDeclassificationGate, historicalScope]

end QuebecLaw.ColonizationRoads.Provisions001To017
