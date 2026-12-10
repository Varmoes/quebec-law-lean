import QuebecLaw.MunicipalTaxation.Provisions921To960

namespace QuebecLaw.MunicipalTaxation.Provisions921To960

example : ¬ HistoricalTransitionApplies False (ProvisionalTaxAccountDuty537 True False) := by
  simp [HistoricalTransitionApplies]
example : ¬ AssessorMandateContinues510 True True := by simp [AssessorMandateContinues510]
example : ¬ HistoricalRollAmendment531 True True 19800915 19800101 := by
  simp [HistoricalRollAmendment531]
example : HistoricalAvailabilityFraction536 true = (3, 4) := rfl
example : ¬ ProvisionalTaxAccountDuty537 True True := by simp [ProvisionalTaxAccountDuty537]
example : ProvisionalRevenueAdjustment540 40 100 1 4 := by simp [ProvisionalRevenueAdjustment540]
example : FinalAccountRefundClock546 true 19801001 = some 19801001 := rfl
example : FinalOnlyElection547 True False True := by simp [FinalOnlyElection547]

end QuebecLaw.MunicipalTaxation.Provisions921To960
