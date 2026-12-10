import QuebecLaw.HighwaySafety.HistoricalDriverHealthAssessments

namespace QuebecLaw.HighwaySafety.HistoricalDriverHealthAssessments

example : formerStandardsApply True 20151017 := by
  unfold formerStandardsApply
  decide

example : ¬ formerStandardsApply True 20151018 := by
  unfold formerStandardsApply
  decide

example : ¬ dependencyEssentiallyInconsistent True True True True := by
  unfold dependencyEssentiallyInconsistent dependencyExceptionSatisfied
  decide

example : neurologicalClassification .slight = .relativelyInconsistent := rfl
example : neurologicalClassification .serious = .essentiallyInconsistent := rfl

example : ¬ commercialSeizureException False True True False True True False := by
  unfold commercialSeizureException
  decide

example : privateSeizureException False False False True False True True := by
  unfold privateSeizureException
  decide

example : ¬ isolatedEpisodeExcludedFromDivision True True True False := by
  unfold isolatedEpisodeExcludedFromDivision
  decide

example : ¬ insulinTreatedDiabetesException ⟨True, True, True, True, False⟩ := by
  unfold insulinTreatedDiabetesException
  decide

example : ¬ combinedImpairmentsRelativelyInconsistent False True True := by
  unfold combinedImpairmentsRelativelyInconsistent
  decide

example : replacedFormerDriverHealthOrder = "O.C. 864-87" := rfl

end QuebecLaw.HighwaySafety.HistoricalDriverHealthAssessments
