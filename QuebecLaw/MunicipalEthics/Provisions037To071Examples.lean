import QuebecLaw.MunicipalEthics.Provisions037To071

namespace QuebecLaw.MunicipalEthics.Provisions037To071

example : MunicipalEthicsCommissionNinetyDayNoticeDutySatisfied False True True 90 := by
  simp [MunicipalEthicsCommissionNinetyDayNoticeDutySatisfied]

example : ¬ MunicipalEthicsCommissionNinetyDayNoticeDutySatisfied True False False 91 := by
  simp [MunicipalEthicsCommissionNinetyDayNoticeDutySatisfied]

example : MunicipalEthicsSuspensionAttorneyGeneralReferralRequired True 90 := by
  simp [MunicipalEthicsSuspensionAttorneyGeneralReferralRequired]

example : municipalEthicsFalseReportOrReprisalFineRange false true = (30000, 500000) := rfl

example : municipalEthicsObstructionFineRange false true = (30000, 200000) := rfl

end QuebecLaw.MunicipalEthics.Provisions037To071
