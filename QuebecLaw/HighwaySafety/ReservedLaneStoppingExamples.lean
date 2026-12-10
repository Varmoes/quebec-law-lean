import QuebecLaw.HighwaySafety.ReservedLaneStopping

namespace QuebecLaw.HighwaySafety.ReservedLaneStopping

example : laneEligible .farLeft True True True := by simp [laneEligible]
example : ¬ laneEligible .farLeft False True True := by simp [laneEligible]
example : ¬ laneEligible .farRight True True False := by simp [laneEligible]

example : distanceCompliant 30 := by simp [distanceCompliant]
example : ¬ distanceCompliant 31 := by simp [distanceCompliant]

example : withinArchivedEffectPeriod 20260115 := by simp [withinArchivedEffectPeriod]
example : ¬ withinArchivedEffectPeriod 20310115 := by simp [withinArchivedEffectPeriod]

private def compliantStop : StopFacts where
  section4SignedZone := True
  section5SafetyAscertainedBeforeEntry := True
  section6WholeCentimetresFromNearEdge := 30
  section6FacesTrafficDirection := True
  section6TwoContiguousLanesWithoutRaisedSeparation := True
  section6InApplicableOuterLane := True
  section6WithinPostedHours := True
  section6NoLongerThanRequired := True
  section6EmergencyLightsThroughout := True
  section7ReentersAdjacentLane := True
  section7SignalsBeforeReentry := True
  section7SafetyAscertainedBeforeReentry := True

example : section386Paragraph71Suspended 20260115 True .unloading .farRight
    False True True compliantStop := by
  simp [section386Paragraph71Suspended, withinArchivedEffectPeriod, GoodsOperation.qualifies,
    laneEligible, StopFacts.conditionsSatisfied, compliantStop, distanceCompliant]

example : ¬ section386Paragraph71Suspended 20260115 True .loading .farRight
    False True True { compliantStop with section6InApplicableOuterLane := False } := by
  simp [section386Paragraph71Suspended, StopFacts.conditionsSatisfied, compliantStop]

end QuebecLaw.HighwaySafety.ReservedLaneStopping
