import QuebecLaw.MunicipalTaxation.Provisions041To080

namespace QuebecLaw.MunicipalTaxation.Provisions041To080

example : buildingEntryRequired False True False := by
  simp [buildingEntryRequired]

example : assessmentUnitRollName true true = .buildingOwner := by decide

example : ¬ wirelessStructureEligibleForAggregation True True True True True := by
  simp [wirelessStructureEligibleForAggregation]

example : ¬ assessorMustEquilibrateRoll 4999 True := by
  simp [assessorMustEquilibrateRoll]

example : assessorMustEquilibrateRoll 5000 True := by
  simp [assessorMustEquilibrateRoll]

example : roadbedValueSatisfiesFormula 300 10 3000 100 := by
  simp [roadbedValueSatisfiesFormula]

example : ¬ sectorRollEntryRequired True False False := by
  simp [sectorRollEntryRequired]

end QuebecLaw.MunicipalTaxation.Provisions041To080
