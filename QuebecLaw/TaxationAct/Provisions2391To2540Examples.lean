import QuebecLaw.TaxationAct.Provisions2391To2540

namespace QuebecLaw.TaxationAct.Provisions2391To2540

example : restrictedPropertyContributionAmount 60 90 = 90 := rfl
example : residualRightDeductionLimit 30 80 60 = 20 := rfl
example : limitedPartnerAtRiskAmount 100 20 40 = 80 := by decide
example : memberDissolutionProceeds 110 20 100 = 120 := by decide

example : ordinarySpecialPartnershipGainRatio 70 100 20 := by
  simp [ordinarySpecialPartnershipGainRatio]

example : ¬ inApplicableEdition False (trustResidenceExitTrigger True True) := by
  simp [inApplicableEdition]

end QuebecLaw.TaxationAct.Provisions2391To2540
