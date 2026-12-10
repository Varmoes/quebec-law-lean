import QuebecLaw.MunicipalCode.Provisions316To360

namespace QuebecLaw.MunicipalCode.Provisions316To360

example : ¬ LocalCouncilEmploymentMeasure267_0_1 True True 5 10 := by
  simp [LocalCouncilEmploymentMeasure267_0_1]
example : TimelyTribunalComplaint267_0_2 True True True 30 := by simp [TimelyTribunalComplaint267_0_2]
example : ¬ TimelyTribunalComplaint267_0_2 True True True 31 := by simp [TimelyTribunalComplaint267_0_2]
example : ¬ TribunalIndemnityWithinCaps267_0_4 100 100 101 100 := by
  simp [TribunalIndemnityWithinCaps267_0_4]
example : ¬ UnpaidSuspensionWithinRegime267_0_6 True False 20 0 := by
  simp [UnpaidSuspensionWithinRegime267_0_6]
example : UnpaidSuspensionWithinRegime267_0_6 True True 1 21 := by
  simp [UnpaidSuspensionWithinRegime267_0_6]
example : ¬ ContractDisqualification269 True True False := by simp [ContractDisqualification269]
example : ConstructionMaterialsCap269_1 True 500000 := by simp [ConstructionMaterialsCap269_1]

end QuebecLaw.MunicipalCode.Provisions316To360
