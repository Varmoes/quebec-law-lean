import QuebecLaw.MontrealCharter.Provisions151To200

namespace QuebecLaw.MontrealCharter.Provisions151To200

example : ¬ MontrealCityAssumptionOfBoroughPowerVoteSatisfied True 12 7 := by
  simp [MontrealCityAssumptionOfBoroughPowerVoteSatisfied]

example : MontrealCityAssumptionOfBoroughPowerVoteSatisfied False 12 7 := by
  simp [MontrealCityAssumptionOfBoroughPowerVoteSatisfied]

example : ¬ MontrealWastewaterTreatmentContractConsentGate True False := by
  simp [MontrealWastewaterTreatmentContractConsentGate]

example : MontrealPoliceChiefTermConditionSatisfied True 4 := by
  simp [MontrealPoliceChiefTermConditionSatisfied]

end QuebecLaw.MontrealCharter.Provisions151To200
