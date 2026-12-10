import QuebecLaw.TaxationAct.Provisions511To610

namespace QuebecLaw.TaxationAct.Provisions511To610

example : openingInventoryMatchesPriorClosing True 2000 2000 := by
  unfold openingInventoryMatchesPriorClosing
  decide

example : ¬ openingInventoryMatchesPriorClosing False 2000 2000 := by
  unfold openingInventoryMatchesPriorClosing
  decide

example : partnershipFinanceExpenseInclusionFormula True 1000 1 2 100 50 1 5 70 := by
  unfold partnershipFinanceExpenseInclusionFormula
  decide

example : ¬ partnershipFinanceExpenseInclusionFormula True 1000 1 2 100 50 1 5 71 := by
  unfold partnershipFinanceExpenseInclusionFormula
  decide

example : ordinaryFlippedPropertyDefinition True True False False 364 := by
  unfold ordinaryFlippedPropertyDefinition
  decide

example : ¬ ordinaryFlippedPropertyDefinition True True False False 365 := by
  unfold ordinaryFlippedPropertyDefinition
  decide

example : ¬ ordinaryFlippedPropertyDefinition True True False True 364 := by
  unfold ordinaryFlippedPropertyDefinition
  decide

example : governmentSavingsBondBonusInterest True True 200 100 := by
  unfold governmentSavingsBondBonusInterest
  decide

example : nonbuildingEarliestAvailableUseSubset True True 15 20 10 10 := by
  unfold nonbuildingEarliestAvailableUseSubset
  decide

example : ¬ nonbuildingEarliestAvailableUseSubset True True 15 20 10 15 := by
  unfold nonbuildingEarliestAvailableUseSubset
  decide

end QuebecLaw.TaxationAct.Provisions511To610
