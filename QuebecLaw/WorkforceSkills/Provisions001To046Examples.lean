import QuebecLaw.WorkforceSkills.Provisions001To046

namespace QuebecLaw.WorkforceSkills.Provisions001To046

example : trainingParticipationMinimumSatisfied True 1000000 1000000 0 := by
  simp [trainingParticipationMinimumSatisfied]

example : ¬ trainingParticipationMinimumSatisfied True 1000001 1000000 10000 := by
  simp [trainingParticipationMinimumSatisfied]

example : ordinaryTrainingExcessCarriedForward True 12000 10000 500 1500 := by
  simp [ordinaryTrainingExcessCarriedForward]

example : ¬ trainingShortfallContributionMatches True True 10000 10000 0 := by
  simp [trainingShortfallContributionMatches]

example : trainingShortfallContributionMatches True True 10000 9000 1000 := by
  simp [trainingShortfallContributionMatches]

example : ¬ commissionTrainingRegulationApprovalGate True True True False False := by
  simp [commissionTrainingRegulationApprovalGate]

example : commissionTrainingRegulationApprovalGate True True True True False := by
  simp [commissionTrainingRegulationApprovalGate]

example : ¬ skillsAccreditationDecisionContestTimely True True True 31 := by
  simp [skillsAccreditationDecisionContestTimely]

example : occupationalQualificationCertificateIssuanceRequired True True True False False True := by
  simp [occupationalQualificationCertificateIssuanceRequired]

example : ¬ administrativePenaltyReceiptsFormPartOfFund True False True := by
  simp [administrativePenaltyReceiptsFormPartOfFund]

end QuebecLaw.WorkforceSkills.Provisions001To046
