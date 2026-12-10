import QuebecLaw.NaturalGasStorageAndPipelines.WellClassificationSchedules

namespace QuebecLaw.NaturalGasStorageAndPipelines

example : wellClassificationComplete True ⟨True, True, True, True, True, True⟩ := by
  simp [wellClassificationComplete]

example : ¬ wellClassificationComplete True ⟨True, True, True, False, True, True⟩ := by
  simp [wellClassificationComplete]

example : wellRiskClassification True True True True .high := by
  simp [wellRiskClassification]

example : ¬ wellRiskClassification True True True True .moderate := by
  simp [wellRiskClassification]

example : wellRiskClassification True True True False .moderate := by
  simp [wellRiskClassification]

example : ¬ wellRiskClassification False True True True .high := by
  simp [wellRiskClassification]

example : annualInspectionWorksheetComplete True ⟨True, True, True, True, True, True, True⟩ := by
  simp [annualInspectionWorksheetComplete]

example : ¬ annualInspectionWorksheetComplete True
    ⟨True, True, True, True, True, True, False⟩ := by
  simp [annualInspectionWorksheetComplete]

end QuebecLaw.NaturalGasStorageAndPipelines
