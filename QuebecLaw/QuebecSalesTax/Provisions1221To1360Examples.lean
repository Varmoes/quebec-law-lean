import QuebecLaw.QuebecSalesTax.Provisions1221To1360

namespace QuebecLaw.QuebecSalesTax.Provisions1221To1360

example : netTaxAmount 100 140 = -40 := by decide

example : retailVehicleDisclosurePenalty 100 15 := by
  simp [retailVehicleDisclosurePenalty]

example : investmentPlanAmountTreatment (-25) = (0, 25) := by decide

example : ¬ ministerRegistrationWithoutApplication 60 True True := by
  simp [ministerRegistrationWithoutApplication]

example : ministerRegistrationWithoutApplication 61 True True := by
  simp [ministerRegistrationWithoutApplication]

example : shippingCertificateFractionRevocation 3 4 2 3 := by
  simp [shippingCertificateFractionRevocation]

example : ¬ shippingCertificateFractionRevocation 3 4 3 4 := by
  simp [shippingCertificateFractionRevocation]

example : ¬ inApplicableEdition False (emissionAllowanceCollectionException True False) := by
  simp [inApplicableEdition]

end QuebecLaw.QuebecSalesTax.Provisions1221To1360
