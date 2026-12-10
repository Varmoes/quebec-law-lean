import QuebecLaw.MunicipalCode.Provisions946To990

namespace QuebecLaw.MunicipalCode.Provisions946To990

example : ¬ insuranceMemberDepartureAllowed False True := by
  simp [insuranceMemberDepartureAllowed]

example : municipalLegalSupportObligationApplies True False True False False True := by
  simp [municipalLegalSupportObligationApplies]

example : ¬ municipalLegalSupportObligationApplies True True True False False True := by
  simp [municipalLegalSupportObligationApplies]

example : ¬ municipalLegalExpenseReimbursementRequired True True True True := by
  simp [municipalLegalExpenseReimbursementRequired]

example : ¬ thirdPartyDamagesPaymentRequired True True True False := by
  simp [thirdPartyDamagesPaymentRequired]

end QuebecLaw.MunicipalCode.Provisions946To990
