import QuebecLaw.MunicipalPowers.Provisions106To140

namespace QuebecLaw.MunicipalPowers.Provisions106To140

example : ¬ MunicipalPrivateParkingAreaInclusionPermitted True True False := by
  simp [MunicipalPrivateParkingAreaInclusionPermitted]

example : MunicipalRentalHousingAssistanceDurationComplies False True 20 := by
  simp [MunicipalRentalHousingAssistanceDurationComplies]

example : ¬ MunicipalRentalHousingAssistanceDurationComplies False False 6 := by
  simp [MunicipalRentalHousingAssistanceDurationComplies]

example : ¬ MunicipalNewResidentProgramDemographicsSatisfied True True True 5000 := by
  simp [MunicipalNewResidentProgramDemographicsSatisfied]

example : MunicipalEntryNoticeRequirementSatisfied True False 0 := by
  simp [MunicipalEntryNoticeRequirementSatisfied]

example : ¬ MunicipalEntryNoticeRequirementSatisfied False True 47 := by
  simp [MunicipalEntryNoticeRequirementSatisfied]

end QuebecLaw.MunicipalPowers.Provisions106To140
