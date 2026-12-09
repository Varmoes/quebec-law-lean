import QuebecLaw.ProfessionalCode.HistoricalPsychoeducatorIntegration

namespace QuebecLaw.ProfessionalCode.HistoricalPsychoeducatorIntegration

example : ¬ applies True 20101208 := by simp [applies]

example : ¬ mayRepresentPermit [.guidanceCounsellor] .psychoeducator := by
  simp [mayRepresentPermit]

example : transitionalBoardConforms 11 8 3 1 True True := by
  simp [transitionalBoardConforms]

example : ¬ firstElectionCandidate [.guidanceCounsellor] .guidanceCounsellor False := by
  simp [firstElectionCandidate]

example : ¬ mediationAdaptationApplies .french True False False := by
  simp [mediationAdaptationApplies]

example : mediationAdaptationApplies .english True False False := by
  simp [mediationAdaptationApplies]

end QuebecLaw.ProfessionalCode.HistoricalPsychoeducatorIntegration
