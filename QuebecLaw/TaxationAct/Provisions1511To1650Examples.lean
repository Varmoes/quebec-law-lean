import QuebecLaw.TaxationAct.Provisions1511To1650

namespace QuebecLaw.TaxationAct.Provisions1511To1650

example : supportDeductionDifference 1000 400 200 = 400 := by decide

example : ordinaryHistoricResourcePercentage 19880630 = 100 := rfl
example : ordinaryHistoricResourcePercentage 19880701 = 50 := rfl
example : ordinaryHistoricResourcePercentage 19900101 = 0 := rfl

example : ¬ artistAnnuityDeductionSunset True True 2026 := by
  simp [artistAnnuityDeductionSunset]

example : relocationDistanceGate 52 12 := by simp [relocationDistanceGate]
example : ¬ relocationDistanceGate 51 12 := by simp [relocationDistanceGate]

example : ¬ inApplicableEdition False (northernQualifyingResidenceThreshold True 6) := by
  simp [inApplicableEdition]

end QuebecLaw.TaxationAct.Provisions1511To1650
