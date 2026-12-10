import QuebecLaw.MunicipalCode.Provisions901To945

namespace QuebecLaw.MunicipalCode.Provisions901To945

example : ¬ municipalAnnulmentFilingCompliant True True True 4999 := by
  simp [municipalAnnulmentFilingCompliant]
example : ¬ finalAnnulmentJudgmentAppealTimely True True 31 := by
  simp [finalAnnulmentJudgmentAppealTimely]
example : vehicleDeemedAbandoned True True True 10 := by simp [vehicleDeemedAbandoned]
example : ¬ constitutedRentSuperintendentAppointmentDue True 9 := by
  simp [constitutedRentSuperintendentAppointmentDue]
example : ¬ constitutedRentProcesVerbalCompliant True True True True True True 10 10 99 := by
  simp [constitutedRentProcesVerbalCompliant]
example : ¬ municipalBenefitTransferAvailable True True True True True := by
  simp [municipalBenefitTransferAvailable]
example : ¬ formerCouncillorInsuranceAllowed True True True False := by
  simp [formerCouncillorInsuranceAllowed]
example : ¬ joinExistingAssociationPolicyAllowed True True False := by
  simp [joinExistingAssociationPolicyAllowed]
example : supplementaryMunicipalInsurerPatentsAllowed True True 10 15 := by
  simp [supplementaryMunicipalInsurerPatentsAllowed]
example : ¬ supplementaryMunicipalInsurerPatentsAllowed True True 9 15 := by
  simp [supplementaryMunicipalInsurerPatentsAllowed]
example : municipalInsurerRemainingPropertyShare True 2 10 100 20 := by
  simp [municipalInsurerRemainingPropertyShare]

end QuebecLaw.MunicipalCode.Provisions901To945
