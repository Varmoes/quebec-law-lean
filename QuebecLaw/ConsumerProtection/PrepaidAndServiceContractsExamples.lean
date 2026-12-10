import QuebecLaw.ConsumerProtection.PrepaidAndServiceContracts

namespace QuebecLaw.ConsumerProtection.PrepaidAndServiceContracts

example : timeshareResolutionPeriod true false = .oneYearFromContractMaking := rfl
example : timeshareResolutionPeriod false false = .tenDaysFromDuplicatePossessionByBoth := rfl
example : resolutionEffectiveOnSending true 30 = some 30 := rfl
example : timeshareRefundAmount 80 20 = 100 := rfl
example : serviceCancellationEffectiveOnSending true 5 = some 5 := rfl

example : ¬ technologicalStatementDeliveryAllowed True True := by
  unfold technologicalStatementDeliveryAllowed
  decide

example : ¬ conservatoireExclusionApplies True 20070330 := by
  unfold conservatoireExclusionApplies
  decide

example : conservatoireExclusionApplies True 20070331 := by
  unfold conservatoireExclusionApplies
  decide

example : ¬ sequentialPaymentScheduleConforms True True True 1 := by
  unfold sequentialPaymentScheduleConforms
  decide

example : postPerformancePenaltyCeiling 430 = 43 := by decide
example : postPerformancePenaltyCeiling 600 = 50 := by decide
example : postPerformanceChargeCeiling 100 600 = 150 := by decide

end QuebecLaw.ConsumerProtection.PrepaidAndServiceContracts
