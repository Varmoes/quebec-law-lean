import QuebecLaw.MunicipalContracts.TerritorialQualification2026

namespace QuebecLaw.MunicipalContracts.TerritorialQualification2026

example : ¬ commencedOn 20260331 := by simp [commencedOn]
example : commencedOn 20260401 := by simp [commencedOn]

example : ¬ enterpriseOriginRestrictionAllowed 20260401 .supply .openTender .canada
    100 40 100 False := by
  simp [enterpriseOriginRestrictionAllowed, commencedOn, originDocumentEligible]

example : enterpriseOriginRestrictionAllowed 20260401 .construction .openTender .quebecOrOntario
    39 40 100 False := by
  simp [enterpriseOriginRestrictionAllowed, commencedOn, originDocumentEligible]

example : enterpriseOriginRestrictionAllowed 20260401 .construction .openTender .canada
    39 40 100 False := by
  simp [enterpriseOriginRestrictionAllowed, commencedOn, originDocumentEligible]

example : ¬ enterpriseOriginRestrictionAllowed 20260401 .construction .openTender .quebecOrOntario
    40 40 100 False := by
  simp [enterpriseOriginRestrictionAllowed, commencedOn, originDocumentEligible]

example : enterpriseOriginRestrictionAllowed 20260401 .services .enterpriseQualification .canada
    101 40 100 False := by
  simp [enterpriseOriginRestrictionAllowed, commencedOn, originDocumentEligible]

example : ¬ canadianContentRequirementAllowed 20260401 .services .openTender 100 100 True := by
  simp [canadianContentRequirementAllowed, commencedOn]

example : canadianContentCriterionAllowed True .enterpriseQualification .other 10 100 := by
  simp [canadianContentCriterionAllowed]

example : ¬ canadianContentCriterionAllowed True .openTender .overallCriteria 11 100 := by
  simp [canadianContentCriterionAllowed]

example : canadianVehicleSubcontractRequirementAllowed 20260401 True True True 25 100 := by
  simp [canadianVehicleSubcontractRequirementAllowed, commencedOn]

example : ¬ canadianVehicleSubcontractRequirementAllowed 20260401 True True True 26 100 := by
  simp [canadianVehicleSubcontractRequirementAllowed, commencedOn]

example : legacyRegulationProvisionRevoked 20260401 (4, 3) := by
  simp [legacyRegulationProvisionRevoked, commencedOn]

example : ¬ legacyRegulationProvisionRevoked 20260401 (4, 4) := by
  simp [legacyRegulationProvisionRevoked, commencedOn]

end QuebecLaw.MunicipalContracts.TerritorialQualification2026
