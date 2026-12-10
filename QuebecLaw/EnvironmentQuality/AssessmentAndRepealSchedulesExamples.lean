import QuebecLaw.EnvironmentQuality.AssessmentAndRepealSchedules

namespace QuebecLaw.EnvironmentQuality.AssessmentAndRepealSchedules

example : extractionSiteListed 3 := by unfold extractionSiteListed; decide
example : ¬ transmissionLineListed 75 := by unfold transmissionLineListed; decide
example : hotelExempt 20 := by unfold hotelExempt; decide
example : pipelineExempt .english False 29 8 := by unfold pipelineExempt; decide
example : ¬ pipelineExempt .french False 29 8 := by unfold pipelineExempt; decide

example : ¬ automaticallyAssessed .sections153To167 False True True False := by
  simp [automaticallyAssessed]

example : ¬ initialRepealApplies 138 True True := by
  unfold initialRepealApplies
  decide

example : listedForDecember1981 "227-1" none := by unfold listedForDecember1981; decide
example : ¬ listedForDecember1981 "227" none := by unfold listedForDecember1981; decide
example : listedForJuly1984 "45c" := by unfold listedForJuly1984; decide

end QuebecLaw.EnvironmentQuality.AssessmentAndRepealSchedules
