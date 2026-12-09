import QuebecLaw.Obligations.MarineInsuranceLoss

namespace QuebecLaw.Obligations

example : article2575MarineLossNoticeRequired true true = true := rfl
example : article2575MarineLossNoticeRequired true false = false := rfl
example : article2575MayInvokeNoticeForfeiture true false true = false := rfl
example : article2575MayInvokeNoticeForfeiture true true true = true := rfl

example : article2576LiableForDirectLoss true .insuredIntentionalFault = false := rfl
example : article2576LiableForDirectLoss true .masterOrCrewFault = true := rfl
example : article2576LiableForDirectLoss false .masterOrCrewFault = false := rfl
example : Article2577ShipOrGoodsLossCause.directlyCausedByDelay.excluded = true := rfl
example : Article2577ShipOrGoodsLossCause.machineryInjuryNotDirectlyCausedByMaritimePeril.excluded =
    true := rfl
example : Article2577ShipOrGoodsLossCause.directlyCausedByInherentNatureOrDefect.excluded =
    true := rfl
example : Article2577ShipOrGoodsLossCause.other.excluded = false := rfl

example : MarineInsuredLossKind.actualTotal.isTotal = true := rfl
example : MarineInsuredLossKind.constructiveTotal.isTotal = true := rfl
example : MarineInsuredLossKind.partialLoss.isTotal = false := rfl
example : article2579TotalLossInsuranceCovers .actualTotal none = true := rfl
example : article2579TotalLossInsuranceCovers .constructiveTotal none = true := rfl
example : article2579TotalLossInsuranceCovers .constructiveTotal (some false) = false := rfl
example : article2579TotalLossInsuranceCovers .partialLoss none = false := rfl

example : article2580ActualTotalLoss true false false = true := rfl
example : article2580ActualTotalLoss false true false = true := rfl
example : article2580ActualTotalLoss false false true = true := rfl
example : article2580ActualTotalLoss false false false = false := rfl
example : article2580ActualTotalLossMayBePresumed true false = false := rfl
example : article2580ActualTotalLossMayBePresumed true true = true := rfl

example : (Article2581ConstructiveTotalBasis.abandoned false true).qualifies = true := rfl
example : (Article2581ConstructiveTotalBasis.abandoned false false).qualifies = false := rfl
example : (Article2581ConstructiveTotalBasis.deprivedOfPossessionByInsuredPeril true false).qualifies =
    true := rfl
example : (Article2581ConstructiveTotalBasis.damaged true).qualifies = true := rfl
example : (Article2582ExpenseAssessment.recoverOrRepair 100 100).presumedTooCostly = false := rfl
example : (Article2582ExpenseAssessment.recoverOrRepair 101 100).presumedTooCostly = true := rfl
example : (Article2582ExpenseAssessment.repairAndForwardGoods 70 35 100).presumedTooCostly =
    true := rfl
example : (Article2582ExpenseAssessment.repairShip 99 100).presumedTooCostly = false := rfl
example : article2583EstimatedShipRepairCost 90 10 8 = 108 := rfl

example : article2584Elections true = [.treatAsPartialLoss, .abandonToInsurerAndTreatAsActualTotalLoss] :=
  rfl
example : article2584Elections false = [] := rfl
example : article2585MayRecoverPartialLoss true true false = false := rfl
example : article2585MayRecoverPartialLoss true true true = true := rfl
example : article2586ActionLimitedToPartialLoss true true = true := rfl
example : article2586ActionLimitedToPartialLoss false true = false := rfl

end QuebecLaw.Obligations
