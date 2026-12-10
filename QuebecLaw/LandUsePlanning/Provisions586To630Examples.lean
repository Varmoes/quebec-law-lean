import QuebecLaw.LandUsePlanning.Provisions586To630

namespace QuebecLaw.LandUsePlanning.Provisions586To630

example : ¬ MinisterialSubstitutionBylawAvailable False 89 := by
  simp [MinisterialSubstitutionBylawAvailable]

example : HogFacilityMeetingTimely True 100 110 140 := by
  simp [HogFacilityMeetingTimely, Nat.max_def]

example : ¬ HogFacilityConciliationRequestTimely True False 10 := by
  simp [HogFacilityConciliationRequestTimely]

end QuebecLaw.LandUsePlanning.Provisions586To630
