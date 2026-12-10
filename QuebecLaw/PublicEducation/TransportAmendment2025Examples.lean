import QuebecLaw.PublicEducation.TransportAmendment2025

namespace QuebecLaw.PublicEducation.TransportAmendment2025

example : ¬ commenced 20250730 := by
  unfold commenced
  decide

example : requiredVehicleAgeClause True True 20270630 14 := by
  simp [requiredVehicleAgeClause, commenced]

example : requiredVehicleAgeClause True True 20270701 13 := by
  simp [requiredVehicleAgeClause, commenced]

example : ¬ requiredVehicleAgeClause True True 20270701 14 := by
  simp [requiredVehicleAgeClause, commenced]

example : ¬ requiredVehicleAgeClause True True 20280701 13 := by
  simp [requiredVehicleAgeClause, commenced]

example : ¬ useUnderTemporaryClauseAllowed True True True True False
    20270701 20280101 20280630 13 := by
  simp [useUnderTemporaryClauseAllowed]

end QuebecLaw.PublicEducation.TransportAmendment2025
