import QuebecLaw.MunicipalTaxation.Provisions201To240

namespace QuebecLaw.MunicipalTaxation.Provisions201To240

example : partiesByFiling False False False True True False := by
  simp [partiesByFiling]

example : ¬ partiesByFiling False False False True False False := by
  simp [partiesByFiling]

example : hearingNoticeGate False True 30 := by simp [hearingNoticeGate]

example : ¬ summaryDecisionGate True True False True 30 := by simp [summaryDecisionGate]

example : enteredValueRelation 300 200 3 2 := by simp [enteredValueRelation]

example : costCategoryPermittedAgainstApplicant 100 100 False := by
  simp [costCategoryPermittedAgainstApplicant]

example : ¬ costCategoryPermittedAgainstApplicant 99 100 False := by
  simp [costCategoryPermittedAgainstApplicant]

example : proposalReviewTimely 50 20 79 := by unfold proposalReviewTimely; decide

example : ¬ proposalReviewTimely 50 20 80 := by unfold proposalReviewTimely; decide

example : ¬ pendingDisputeCorrectionGate True True 61 := by
  simp [pendingDisputeCorrectionGate]

end QuebecLaw.MunicipalTaxation.Provisions201To240
