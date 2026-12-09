import QuebecLaw.Successions.PartitionTitlesAndReturn

namespace QuebecLaw.Successions

example : partitionTitleDepositarySelection false = .drawingOfLots := rfl
example : depositaryMustAllowUseOfCommonTitle true true = true := rfl
example : heirMayObtainTitleCopyAtCommonExpense true true false = false := rfl
example : coheirMustReturnGiftOrLegacy true true true true = false := rfl
example : representativeTotalReturnValue 30 40 = 70 := rfl
example : partitionReturnOwedToRecipient true true .particularLegatee = false := rfl
example : heirMayElectReturnInKind true true = false := rfl
example : preTakingMethodPermitted .cashPayment false true = true := rfl
example : preTakingMethodPermitted .otherEquivalentProperty true true = false := rfl
example : imputeReturnedCashValueToLot 100 40 = some 60 := rfl
example : partitionValuationEvent (.giftReturnedByTakingLess true) false = .alienation := rfl
example : partitionValuationEvent .bequeathedProperty false = .partition := rfl
example : adjustedPartitionReturnValue .inKind 100 20 10 15 = 85 := by decide
example : heirMayRetainPropertyDueInKind true false = false := rfl
example : lossLeavesDutyToReturnPropertyValue .superiorForce = false := rfl
example : heirMustReturnLossIndemnity .superiorForce true = true := rfl
example : chargedPropertyReturnInKindMeetsArticle877 true true false = false := rfl
example : partitionReturnAccrual .inKind = .fruitsAndRevenuesSinceOpening := rfl
example : heirMustReturnDebtAtPartition .owedToCopartitionersByReasonOfIndivision true false =
    true := rfl
example : heirMustReturnDebtAtPartition .owedToDeceased true true = false := rfl
example : debtOutstandingAfterHereditaryShare 90 80 = 10 := rfl
example : (compensatePartitionDebtAndHeirClaim 80 90).excessClaimHeldByHeir = 10 := rfl
example : (compensatePartitionDebtAndHeirClaim 90 80).balanceDueFromHeir = 10 := rfl

end QuebecLaw.Successions
