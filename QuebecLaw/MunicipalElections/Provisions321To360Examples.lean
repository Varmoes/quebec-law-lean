import QuebecLaw.MunicipalElections.Provisions321To360

namespace QuebecLaw.MunicipalElections.Provisions321To360

example : MunicipalUtilityPolePosterHeightLimitSatisfied 500 := by
  simp [MunicipalUtilityPolePosterHeightLimitSatisfied]

example : ¬ MunicipalElectionContestDeadlineSatisfied False 31 := by
  simp [MunicipalElectionContestDeadlineSatisfied]

example : MunicipalElectionContestDeadlineSatisfied True 90 := by
  simp [MunicipalElectionContestDeadlineSatisfied]

example : ¬ MunicipalElectionNullityForMaterialFormalDefect True False := by
  simp [MunicipalElectionNullityForMaterialFormalDefect]

end QuebecLaw.MunicipalElections.Provisions321To360
