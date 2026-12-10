import QuebecLaw.MunicipalTaxation.Provisions401To440

namespace QuebecLaw.MunicipalTaxation.Provisions401To440

example : recognitionStartDateGate 80 100 80 12 True := by simp [recognitionStartDateGate]
example : ¬ recognitionStartDateGate 80 100 80 13 True := by simp [recognitionStartDateGate]
example : recognitionLapseDate false 44 50 44 := by simp [recognitionLapseDate]
example : ¬ recognitionLapseDate true 44 50 44 := by simp [recognitionLapseDate]
example : reviewNoticeDue True true 5 := by simp [reviewNoticeDue]
example : ¬ reviewNoticeDue True false 5 := by simp [reviewNoticeDue]
example : ¬ debtorBenefitGate False True True False := by simp [debtorBenefitGate]
example : debtorBenefitGate True False True False := by simp [debtorBenefitGate]
example : ¬ compensationDeemedPropertyTax True False := by simp [compensationDeemedPropertyTax]

end QuebecLaw.MunicipalTaxation.Provisions401To440
