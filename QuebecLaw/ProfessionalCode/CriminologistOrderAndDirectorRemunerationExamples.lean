import QuebecLaw.ProfessionalCode.CriminologistOrderAndDirectorRemuneration

namespace QuebecLaw.ProfessionalCode.CriminologistOrderAndDirectorRemuneration

example : ¬ interimDiplomaRoute .montrealMastersIntervention False False := by
  simp [interimDiplomaRoute]
example : ¬ interimEquivalenceCreditThresholds 90 59 False := by
  simp [interimEquivalenceCreditThresholds]
example : firstYearAssessmentCents .retired = 20000 := by rfl
example : ¬ qualifyingRecentGraduate 6 := by simp [qualifyingRecentGraduate]
example : inPersonRemunerationCents 210 = 10000 := by decide
example : inPersonRemunerationCents 211 = 20000 := by decide
example : remoteRemunerationCents 181 = 9000 := by decide

end QuebecLaw.ProfessionalCode.CriminologistOrderAndDirectorRemuneration
