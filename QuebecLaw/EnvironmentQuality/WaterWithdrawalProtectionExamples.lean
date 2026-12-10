import QuebecLaw.EnvironmentQuality.WaterWithdrawalProtection

open QuebecLaw.EnvironmentQuality.WaterWithdrawalProtection

example : ¬ withdrawalCategoryOne True True 500 := by simp [withdrawalCategoryOne]

example : withdrawalCategoryTwo True False False 500 :=
  Or.inl ⟨trivial, by decide, by decide⟩

example : ¬ laboratoryAnalysisCompliant False False True True True := by
  simp [laboratoryAnalysisCompliant]

example : ¬ innerGroundwaterActivityProhibited True True True := fun h => h.2.2 trivial

example : ¬ groundwaterPropertiesNoticeCompliant True True 31 := by
  simp [groundwaterPropertiesNoticeCompliant]

example : ¬ grazingOrSpreadingProhibited True True False False True False :=
  fun h => h.2 (Or.inl trivial)
