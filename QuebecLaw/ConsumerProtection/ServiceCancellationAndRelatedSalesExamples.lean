import QuebecLaw.ConsumerProtection.ServiceCancellationAndRelatedSales

namespace QuebecLaw.ConsumerProtection.ServiceCancellationAndRelatedSales

example : cancellationBeforePerformance false = true := rfl
example : cancellationAfterPerformanceBegins 3 30 = true := by decide
example : cancellationAfterPerformanceBegins 4 39 = false := by decide
example : postPerformanceChargeWithinCap 10 99 = false := by decide
example : serviceCancellationEffective .returnGoods true = false := by decide
example : serviceCancellationEffective .otherWrittenNotice true = true := by decide
example : refundWithinTenDayWindow 10 11 = false := by decide
example : tiedContractProhibited true true = true := by decide
example : relatedContractRules true true true .physicalFitnessStudio = some (197, 205) := by decide
example : relatedSaleContractComplies true ⟨true, true, true, true, true, true, true, false⟩ =
    false := by decide
example : ordinaryRelatedSaleCancellationAvailable 20 25 35 = true := by decide
example : ordinaryRelatedSaleCancellationAvailable 20 25 36 = false := by decide
example : relatedSaleCancellationEffective .returnGoods true = true := rfl
example : reciprocalRestitutionTimely 10 false = false := by decide
example : merchantBearsRestitutionCost = true := rfl
example : merchantBearsRiskUntilOrdinaryDeadline 20 25 35 = true := by decide
example : relatedSaleCancellationAfterPrincipalCancellation true true 10 9 27 true =
    false := by decide
example : relatedSaleCancellationAfterPrincipalCancellation true true 10 9 28 true =
    true := by decide
example : cancellationBarredForCondition true false = false := by decide

end QuebecLaw.ConsumerProtection.ServiceCancellationAndRelatedSales
