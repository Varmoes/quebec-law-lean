import QuebecLaw.HistoricalLegislature.Provisions103To153

namespace QuebecLaw.HistoricalLegislature.Provisions103To153

private def historical : Applicability := ⟨True⟩

example : residualContributionsPaidToEstate historical 100 75 25 True True := by
  simp [residualContributionsPaidToEstate, historical]

example : ¬ residualContributionsPaidToEstate historical 100 100 0 True True := by
  simp [residualContributionsPaidToEstate, historical]

example : recomputedPensionMaximum historical True True 100 90 100 := by
  simp [recomputedPensionMaximum, historical]
  decide

example : redemptionPrincipalAddedToPensionBasis historical True True True 100 20 80 := by
  simp [redemptionPrincipalAddedToPensionBasis, historical]

example : additionalContributionForEightPercentPeriod historical True 10000 200 := by
  simp [additionalContributionForEightPercentPeriod, historical]

example : legacyPensionProtectedShare historical True true 50 := by
  simp [legacyPensionProtectedShare, historical]

example : ¬ partitionBenefitsValuationDate historical true True False := by
  simp [partitionBenefitsValuationDate, historical]

example : ¬ partitionExtinguishesOtherSpouseBenefits historical True True True := by
  simp [partitionExtinguishesOtherSpouseBenefits, historical]

example : electionIntoSuccessorPlan historical True 19870101 19880701 True := by
  simp [electionIntoSuccessorPlan, historical]

example : ¬ electionIntoSuccessorPlan historical True 19870101 19880702 True := by
  simp [electionIntoSuccessorPlan, historical]

example : successorElectionLegacyIndexation historical True True 475 175 := by
  simp [successorElectionLegacyIndexation, historical]

example : ¬ legacyPensionProtectedShare ⟨False⟩ True false 100 := by
  simp [legacyPensionProtectedShare]

end QuebecLaw.HistoricalLegislature.Provisions103To153
