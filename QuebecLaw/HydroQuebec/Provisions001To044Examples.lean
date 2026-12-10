import QuebecLaw.HydroQuebec.Provisions001To044

open QuebecLaw.HydroQuebec.Provisions001To044

example : ¬ stateMandataryStatusApplies (archivedEditionApplies False) True := by
  simp [stateMandataryStatusApplies, archivedEditionApplies]

example : authorizedShares * shareParValueDollars = authorizedCapitalDollars := rfl

example : fullyPaidSharesFromReserve * shareParValueDollars = allocatedReserveDollars := rfl

example : womenRepresentationComplies 4 10 := by simp [womenRepresentationComplies]
example : ¬ womenRepresentationComplies 3 9 := by simp [womenRepresentationComplies]

example : boardIndependenceRatioComplies True 6 9 := by simp [boardIndependenceRatioComplies]
example : ¬ boardIndependenceRatioComplies False 8 9 := by simp [boardIndependenceRatioComplies]

example : ¬ boardQuorum 6 12 := by simp [boardQuorum]

example : coveredLegalPersonVotingShareThreshold 90 100 := by
  simp [coveredLegalPersonVotingShareThreshold]

example : ¬ coveredLegalPersonVotingShareThreshold 89 100 := by
  simp [coveredLegalPersonVotingShareThreshold]
