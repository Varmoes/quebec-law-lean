import QuebecLaw.Obligations.HypothecAdministration

namespace QuebecLaw.Obligations

example : article2733HypothecAloneDivestsGrantorOrPossessor = false := rfl
example : article2733MayDisposeUnderThisRule true = true := rfl
example : article2733MayDisposeUnderThisRule false = false := rfl
example : Article2734ChargedPropertyConduct.destruction.prohibited false false = true := rfl
example : Article2734ChargedPropertyConduct.deterioration.prohibited true false = false := rfl
example : Article2734ChargedPropertyConduct.materialReductionInValue.prohibited false true =
    false := rfl
example : article2734SameHypothecDamageAmount true 120 80 = 80 := rfl
example : article2734SameHypothecDamageAmount true 50 80 = 50 := rfl
example : article2734SameHypothecDamageAmount false 120 80 = 0 := rfl
example : article2734ClaimRemainingAfterCollection 80 50 = 30 := rfl

example : article2735MayBringRecognitionProceeding true = true := rfl
example : article2736CreditorPerformedPreservationDuty true = true := rfl
example : article2736CreditorWithDeliveryMayUse false = false := rfl
example : article2737CreditorCollectsFruitsAndRevenues = true := rfl
example : article2737MustReturnCollectedFruits false = true := rfl
example : article2737MustReturnCollectedFruits true = false := rfl
example : article2737DefaultRevenueAllocation false 100 10 20 50 = some ⟨10, 20, 50, 20⟩ := rfl
example : article2737DefaultRevenueAllocation false 15 10 20 50 = some ⟨10, 5, 0, 0⟩ := rfl
example : article2737DefaultRevenueAllocation false 5 10 20 50 = some ⟨5, 0, 0, 0⟩ := rfl
example : article2737DefaultRevenueAllocation true 100 10 20 50 = none := rfl
example : article2738TreatRedemptionPriceAsRevenue true true = true := rfl
example : article2738TreatRedemptionPriceAsRevenue true false = false := rfl

example : Article2739ChargedPropertyLossCause.superiorForce.exemptsCreditor = true := rfl
example : Article2739ChargedPropertyLossCause.normalAndAuthorizedUse.exemptsCreditor = true := rfl
example : Article2739ChargedPropertyLossCause.other.exemptsCreditor = false := rfl
example : article2740PreservationDisbursementReimbursable true 20 = 20 := rfl
example : article2740PreservationDisbursementReimbursable false 20 = 0 := rfl
example : article2741GrantorMayRecoverPossession false false = false := rfl
example : article2741GrantorMayRecoverPossession false true = true := rfl
example : article2741GrantorMayRecoverPossession true false = true := rfl
example : article2741CreditorLosesHypothec true = true := rfl
example : article2742BarsDebtorHeirFromDemandingShare true false = true := rfl
example : article2742BarsDebtorHeirFromDemandingShare true true = false := rfl
example : article2742BarsCreditorHeirFromReturningProperty true true = true := rfl
example : article2742BarsCreditorHeirFromReturningProperty true false = false := rfl

example : article2743CreditorCollects .revenue true false = true := rfl
example : article2743CreditorCollects .repaymentOfCapital true false = false := rfl
example : article2743CreditorCollects .repaymentOfCapital true true = true := rfl
example : article2743CreditorCollects .revenue false true = false := rfl
example : article2743MustGiveAcquittance true = true := rfl
example : article2743AllocationRule false = .generalPaymentRulesEvenBeforeObligationDue := rfl
example : article2743AllocationRule true = .governedByContraryStipulation := rfl

example : article2744GrantorMayCollect true true = true := rfl
example : article2744GrantorMayCollect true false = false := rfl
example : article2744GrantorMayCollect false true = false := rfl
example : article2745CreditorMayWithdrawAuthorizationAtAnyTime = true := rfl
example : (Article2745WithdrawalFacts.mk true true true).complies = true := rfl
example : (Article2745WithdrawalFacts.mk true false true).complies = false := rfl
example : (Article2745WithdrawalFacts.mk true true false).complies = false := rfl

example : article2746ArticleImposesDutyToSue = false := rfl
example : article2746PaymentIrregularityNoticeComplies true false = false := rfl
example : article2746PaymentIrregularityNoticeComplies true true = true := rfl
example : article2746PaymentIrregularityNoticeComplies false false = true := rfl
example : article2747SurplusToRemit 100 70 10 5 = 15 := rfl
example : article2747SurplusToRemit 83 70 10 5 = 0 := rfl

end QuebecLaw.Obligations
