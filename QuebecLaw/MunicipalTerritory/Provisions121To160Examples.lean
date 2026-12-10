import QuebecLaw.MunicipalTerritory.Provisions121To160

namespace QuebecLaw.MunicipalTerritory.Provisions121To160

example : ¬ ApplicantInstrumentContinues115 True True False True False := by
  simp [ApplicantInstrumentContinues115]
example : RollValueAdjustment119 200 250 80 100 := by simp [RollValueAdjustment119]
example : ¬ RollValueAdjustment119 200 250 0 0 := by simp [RollValueAdjustment119]
example : ¬ AdjustedValuesExcluded120 True True True := by simp [AdjustedValuesExcluded120]
example : ¬ ApplicantStaffProtection122 True False True False := by simp [ApplicantStaffProtection122]
example : AssistanceFloor124_1 True True 200000 200000 := by simp [AssistanceFloor124_1]
example : ¬ AssistanceFloor124_1 True True 199999 200000 := by simp [AssistanceFloor124_1]

end QuebecLaw.MunicipalTerritory.Provisions121To160
