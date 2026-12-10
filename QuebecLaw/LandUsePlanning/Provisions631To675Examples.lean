import QuebecLaw.LandUsePlanning.Provisions631To675

open QuebecLaw.LandUsePlanning.Provisions631To675

example : rcmQuorumMet 12 4 20 10 := by
  simp [rcmQuorumMet]

example : ¬ rcmQuorumMet 12 4 20 9 := by
  simp [rcmQuorumMet]

example : ¬ rcmDoubleMajorityMet 7 10 50 100 := by
  simp [rcmDoubleMajorityMet]

example : roundAdjustedVotes 4 5 = 4 := rfl
example : roundAdjustedVotes 4 6 = 5 := rfl

example : ¬ rcmExpenseContributionRequired True False True := by
  simp [rcmExpenseContributionRequired]
