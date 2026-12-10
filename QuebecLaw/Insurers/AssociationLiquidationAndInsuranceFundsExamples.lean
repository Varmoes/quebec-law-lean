import QuebecLaw.Insurers.AssociationLiquidationAndInsuranceFunds

open QuebecLaw.Insurers.AssociationLiquidationAndInsuranceFunds

example : remainingMutualPropertyRouting False False False False True := by
  simp [remainingMutualPropertyRouting]

example : ¬ associationProceedingStayed True True True := by
  simp [associationProceedingStayed]

example : decisionCommitteeCompositionComplies 3 1 := by
  simp [decisionCommitteeCompositionComplies]

example : ¬ decisionCommitteeCompositionComplies 4 2 := by
  simp [decisionCommitteeCompositionComplies]

example : ¬ thirdPartyCivilDefenseOwed True True True False := by
  simp [thirdPartyCivilDefenseOwed]

example : creditorBarredFromAssets True False := by
  simp [creditorBarredFromAssets]

example : ¬ adaptedFundLiquidationRule 351 True := by
  simp [adaptedFundLiquidationRule]

example : ¬ fundFinalAccountAndPropertyComply True True True True False := by
  simp [fundFinalAccountAndPropertyComply]
