import QuebecLaw.MunicipalCode.Provisions1531To1575

namespace QuebecLaw.MunicipalCode.Provisions1531To1575

example : CodeMunicipalOmbudsmanAppointmentVoteSatisfied True 8 12 := by
  simp [CodeMunicipalOmbudsmanAppointmentVoteSatisfied]

example : CodeMunicipalDamagesActionTimingSatisfied True True 60 15 := by
  simp [CodeMunicipalDamagesActionTimingSatisfied]

example : ¬ CodeMunicipalDamagesActionTimingSatisfied True True 61 15 := by
  simp [CodeMunicipalDamagesActionTimingSatisfied]

example : ¬ CodeMunicipalSnowIceLiabilityExclusionApplies True True True := by
  simp [CodeMunicipalSnowIceLiabilityExclusionApplies]

end QuebecLaw.MunicipalCode.Provisions1531To1575
