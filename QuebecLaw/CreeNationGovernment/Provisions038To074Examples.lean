import QuebecLaw.CreeNationGovernment.Provisions038To074

namespace QuebecLaw.CreeNationGovernment.Provisions038To074

example : committeeReport33 True False 3 5 := by simp [committeeReport33]
example : ¬ personnelAction34 True True False 2 4 := by simp [personnelAction34]
example : ¬ councilVoteCompliance43 True True True True False := by simp [councilVoteCompliance43]
example : returningOfficerRemoval51 True True 4 6 := by simp [returningOfficerRemoval51]
example : ¬ boardComposition57 True 11 5 6 := by simp [boardComposition57]
example : nonelectedMemberEligible61 True False False := by simp [nonelectedMemberEligible61]
example : ¬ boardVoteCompliance66 True True False False False False := by simp [boardVoteCompliance66]
example : ¬ historicalInvestmentMinimum68 False True True .additionalMinimum 100 75 := by
  simp [historicalInvestmentMinimum68]
example : ¬ compensationTransfers69 True True True 20 6 100 := by simp [compensationTransfers69]

end QuebecLaw.CreeNationGovernment.Provisions038To074
