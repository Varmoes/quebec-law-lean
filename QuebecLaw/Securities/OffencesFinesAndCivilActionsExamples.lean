import QuebecLaw.Securities.OffencesFinesAndCivilActions

namespace QuebecLaw.Securities.OffencesFinesAndCivilActions

example : materialMisrepresentationOffence True True False True := by
  simp [materialMisrepresentationOffence]

example : ¬ unregisteredInvestorInformationOffence True True True := by
  simp [unregisteredInvestorInformationOffence]

example : ordinaryFineWithinBounds true 2000 4000 := by
  unfold ordinaryFineWithinBounds
  decide

example : ¬ specialDisclosureFineWithinBounds 0 5000 25001 := by
  unfold specialDisclosureFineWithinBounds enhancedFineWithinBounds
  decide

example : ¬ investigationCostApplicationComplies True True True True 4 := by
  simp [investigationCostApplicationComplies]

example : ¬ mayRescindBidDisposalOrRevisePrice True False := by
  simp [mayRescindBidDisposalOrRevisePrice]

end QuebecLaw.Securities.OffencesFinesAndCivilActions
