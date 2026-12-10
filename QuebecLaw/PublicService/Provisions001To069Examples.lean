import QuebecLaw.PublicService.Provisions001To069

namespace QuebecLaw.PublicService.Provisions001To069

example : ¬ recruitmentProbationMinimum 17 := by simp [recruitmentProbationMinimum]
example : ¬ permanentTenureGate False True 2 := by simp [permanentTenureGate]
example : ¬ recruitmentProbationDismissalNotice True True 14 := by
  simp [recruitmentProbationDismissalNotice]
example : ¬ publicServantContestGate 20260930 True True True True False False 30 := by
  simp [publicServantContestGate]
example : publicServantContestGate 20261001 True True True True True False 30 := by
  simp [publicServantContestGate]
example : ¬ publicServantContestGate 20261001 True True True False True False 30 := by
  simp [publicServantContestGate]
example : ¬ employmentOfferPublicationMinimum false 9 := by simp [employmentOfferPublicationMinimum]
example : employmentOfferPublicationMinimum true 5 := by simp [employmentOfferPublicationMinimum]
example : ¬ preselectionProfileGate True True True False := by simp [preselectionProfileGate]
example : ¬ candidateEvaluationMinimumTools false 1 := by simp [candidateEvaluationMinimumTools]
example : ¬ reuseSelectionProcessGate True True True 6 7 := by simp [reuseSelectionProcessGate]

end QuebecLaw.PublicService.Provisions001To069
