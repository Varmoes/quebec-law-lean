import QuebecLaw.CourtsOfJustice.CourtOfQuebecOfficersAndRules

namespace QuebecLaw.CourtsOfJustice.CourtOfQuebecOfficersAndRules

example : ¬ delegatedClericalActAllowed True True False True := by
  simp [delegatedClericalActAllowed]

example : clerkMayRecordFrench True .appearance := by simp [clerkMayRecordFrench]
example : ¬ clerkMayRecordExpressEnglish True .appearance := by
  simp [clerkMayRecordExpressEnglish]

example : ¬ districtRegulationAdoptionAllowed 10 5 1 True True True := by
  simp [districtRegulationAdoptionAllowed]

example : localRegulationChangeAllowed .quebec 9 5 True True True := by
  simp [localRegulationChangeAllowed]

example : criminalOrPenalRegulationInForce 15 True := by simp [criminalOrPenalRegulationInForce]
example : ¬ criminalOrPenalRegulationInForce 14 True := by
  simp [criminalOrPenalRegulationInForce]

end QuebecLaw.CourtsOfJustice.CourtOfQuebecOfficersAndRules
