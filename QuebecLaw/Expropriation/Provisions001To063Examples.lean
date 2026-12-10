import QuebecLaw.Expropriation.Provisions001To063

namespace QuebecLaw.Expropriation.Provisions001To063

example : ¬ transferRegistrationDuringCancellationGate True False False := by
  simp [transferRegistrationDuringCancellationGate]
example : transferRegistrationDuringCancellationGate True False True := by
  simp [transferRegistrationDuringCancellationGate]
example : initialExpropriatedPartyIndemnityFloor 500000 500000 := by
  simp [initialExpropriatedPartyIndemnityFloor]
example : ¬ initialResidentialOccupantIndemnityFloor True 900 2699 := by
  simp [initialResidentialOccupantIndemnityFloor]
example : ¬ ordinaryVacancyMinimum true true 5 := by simp [ordinaryVacancyMinimum]
example : ordinaryVacancyMinimum false true 2 := by simp [ordinaryVacancyMinimum]
example : ¬ possessionOfLeasedPremisesGate False False True True := by
  simp [possessionOfLeasedPremisesGate]
example : ¬ expertEvidenceDisclosureGate False True true 3 := by simp [expertEvidenceDisclosureGate]
example : expertEvidenceDisclosureGate False True false 3 := by simp [expertEvidenceDisclosureGate]
example : enhancedProcedureOrdinaryTrigger 500000 := by simp [enhancedProcedureOrdinaryTrigger]

end QuebecLaw.Expropriation.Provisions001To063
