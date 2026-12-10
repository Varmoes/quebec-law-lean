import QuebecLaw.CreeInuitNaskapiEducation.Provisions251To300

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions251To300

example : pedagogicalNonrenewalNotice True True True True 60 := by
  simp [pedagogicalNonrenewalNotice]

example : ¬ pedagogicalNonrenewalNotice True True True True 59 := by
  simp [pedagogicalNonrenewalNotice]

example : legacySinkingFundBaseline True True True 1000 10 := by
  simp [legacySinkingFundBaseline]

example : ¬ legacySinkingFundBaseline True False True 1000 10 := by
  simp [legacySinkingFundBaseline]

example : ¬ schoolBoardExpropriation True True True True False := by
  simp [schoolBoardExpropriation]

example : schoolBoardExpropriation True True True False False := by
  simp [schoolBoardExpropriation]

example : ¬ schoolCensusTimeliness True False 91 120 := by
  simp [schoolCensusTimeliness]

example : schoolCensusTimeliness True True 91 120 := by
  simp [schoolCensusTimeliness]

example : ¬ schoolAttendanceRequirementSatisfied False False True := by
  simp [schoolAttendanceRequirementSatisfied]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions251To300
