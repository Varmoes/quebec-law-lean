import QuebecLaw.MunicipalRemuneration.Provisions037To072

namespace QuebecLaw.MunicipalRemuneration.Provisions037To072

example : ¬ executiveOrBoroughAuthorizationExemptionGate True True True 1501 := by
  simp [executiveOrBoroughAuthorizationExemptionGate]
example : municipalAdvanceExcess 1000 600 = 400 := by decide
example : ¬ fullAllowanceBylawIncomeShareGate True True True 20 100 := by
  simp [fullAllowanceBylawIncomeShareGate]
example : fullAllowanceBylawIncomeShareGate True True True 21 100 := by
  simp [fullAllowanceBylawIncomeShareGate]
example : municipalResearchAppropriationFloorMet false 1 1000 1000 := by
  simp [municipalResearchAppropriationFloorMet]
example : montrealAgglomerationResearchAppropriationFloorMet 1 6000 := by
  simp [montrealAgglomerationResearchAppropriationFloorMet]

end QuebecLaw.MunicipalRemuneration.Provisions037To072
