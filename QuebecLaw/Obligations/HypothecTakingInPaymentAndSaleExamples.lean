import QuebecLaw.Obligations.HypothecTakingInPaymentAndSale

namespace QuebecLaw.Obligations

example : article2778CourtAuthorizationRequired 100 49 false = false := rfl
example : article2778CourtAuthorizationRequired 100 50 false = true := rfl
example : article2778CourtAuthorizationRequired 100 50 true = false := rfl
example : Article2779SaleDemandFacts.meetsRequirements
    ⟨.laterRankingHypothecaryCreditor, true, true, true, true, true, true, false⟩ = false := rfl
example : Article2779SaleDemandFacts.meetsRequirements
    ⟨.debtor, true, true, true, true, true, true, false⟩ = true := rfl
example : article2780SaleDemandOutcome .laterRankingHypothecaryCreditor true true false =
    .noticeRegisteringCreditorsPaid := rfl
example : article2780SaleDemandOutcome .debtor true false true =
    .courtAuthorizedTakingInPaymentOnConditions := rfl
example : article2780CourtMayAuthorizeAlternateSeller true true = true := rfl
example : article2781TakingInPaymentTitle true false (some .surrenderJudgment) =
    some .surrenderJudgment := rfl
example : article2781TakingInPaymentTitle true true (some .voluntaryActAcceptedByCreditor) =
    none := rfl
example : article2782SecuredObligationExtinguished true = true := rfl
example : article2782RecoveryAndSubrogationBarred true true = true := rfl
example : article2783OwnershipEffectiveDate true (10 : Nat) = some 10 := rfl
example : article2783HypothecRemoved true = true := rfl
example : article2783LaterRealRightInopposable true false = true := rfl
example : article2784CreditorSalePermitted true true false .auction = false := rfl
example : article2784CreditorSalePermitted true true true .tenders = true := rfl
example : article2785SaleDutiesMet true true false = false := rfl
example : article2785GroupingOptionAvailable 2 = true := rfl
example : article2786ActedAndDisclosedAsRequired true false = false := rfl
example : article2787TenderCallRequirementMet .publicCall true = true := rfl
example : article2787MustAcceptHighestOffer true true true = false := rfl
example : article2787MustAcceptHighestOffer true false true = true := rfl
example : (Article2788AuctionFacts.mk true true true true false).requirementsMet = false := rfl
example : (Article2788AuctionFacts.mk true true true false false).requirementsMet = true := rfl
example : article2789SaleDistribution 100 10 30 50 = ⟨10, 30, 50, 10, 0⟩ := rfl
example : article2789SaleDistribution 20 10 30 50 = ⟨10, 10, 0, 0, 50⟩ := rfl
example : article2789SaleDistribution 5 10 30 50 = ⟨5, 0, 0, 0, 55⟩ := rfl
example : article2789AccountingRecipient true = .clerkOfCompetentCourt := rfl
example : article2789AccountingRecipient false = .ownerWithinTenDays := rfl
example : Article2790RealRight.opposableToAcquirer (.preExisting true) = false := rfl
example : Article2790RealRight.opposableToAcquirer (.createdAfterPriorNoticeRegistration false) =
    false := rfl
example : Article2790RealRight.opposableToAcquirer (.createdAfterPriorNoticeRegistration true) =
    true := rfl

end QuebecLaw.Obligations
