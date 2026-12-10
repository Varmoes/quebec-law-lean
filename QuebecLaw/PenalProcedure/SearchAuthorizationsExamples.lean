import QuebecLaw.PenalProcedure.SearchAuthorizations

namespace QuebecLaw.PenalProcedure.SearchAuthorizations

example : ¬ warrantlessExceptionAvailable True True True False := by
  unfold warrantlessExceptionAvailable
  decide

example : warrantlessExceptionAvailable False True False False := by
  unfold warrantlessExceptionAvailable
  decide

example : ¬ warrantlessSearchGroundsSatisfied True False := by
  unfold warrantlessSearchGroundsSatisfied
  decide

example : ¬ executionTimeRuleSatisfied 16 False False True := by
  unfold executionTimeRuleSatisfied
  decide

example : ¬ executionTimeRuleSatisfied 15 False True False := by
  unfold executionTimeRuleSatisfied
  decide

example : warrantReportTimely 16 True True := by
  unfold warrantReportTimely
  decide

example : secrecyObjectionOpportunityRequired True False := by
  unfold secrecyObjectionOpportunityRequired
  decide

example : ¬ objectedMaterialProtected True False True True True := by
  unfold objectedMaterialProtected
  decide

example : ¬ confidentialMaterialExaminationPermitted True True False := by
  unfold confidentialMaterialExaminationPermitted
  decide

end QuebecLaw.PenalProcedure.SearchAuthorizations
