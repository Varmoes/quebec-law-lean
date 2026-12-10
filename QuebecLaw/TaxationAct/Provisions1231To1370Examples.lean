import QuebecLaw.TaxationAct.Provisions1231To1370

namespace QuebecLaw.TaxationAct.Provisions1231To1370

private def verified : Applicability := ⟨True, True⟩
private def unknownVersion : Applicability := ⟨False, True⟩

example : superficialLossBar verified True True True := by
  simp [superficialLossBar, Applicability.verified, verified]
example : ¬ superficialLossBar verified True True False := by
  simp [superficialLossBar, Applicability.verified, verified]
example : ¬ superficialLossBar unknownVersion True True True := by
  simp [superficialLossBar, Applicability.verified, unknownVersion]
example : classBShareLossFormula verified 900 300 100 700 True := by
  simp [classBShareLossFormula, Applicability.verified, verified]
example : meanCostIdenticalProperties verified 400 200 3 200 True True := by
  simp [meanCostIdenticalProperties, Applicability.verified, verified]
example : individualCurrencyDeMinimis verified 25000 5000 0 0 True True := by
  simp [individualCurrencyDeMinimis, Applicability.verified, verified]
example : individualCurrencyDeMinimis verified 25001 5000 1 0 True True := by
  simp [individualCurrencyDeMinimis, Applicability.verified, verified]
example : principalResidenceGainFormula verified 120 2 3 10 30 := by
  simp [principalResidenceGainFormula, Applicability.verified, verified]
example : landPrincipalResidenceScope verified 5000 True False := by
  simp [landPrincipalResidenceScope, Applicability.verified, verified]
example : ¬ landPrincipalResidenceScope verified 5001 True False := by
  simp [landPrincipalResidenceScope, Applicability.verified, verified]

end QuebecLaw.TaxationAct.Provisions1231To1370
