import QuebecLaw.Obligations.ResidentialSaleContracts

namespace QuebecLaw.Obligations

example : article1785PreliminaryContractRequired true true true = true := rfl
example : article1785PreliminaryContractRequired true true false = false := rfl
example : article1785WithdrawalClausesSufficient true true false = false := rfl
example : article1785WithdrawalPeriodOpen false .requiredNotYetReceived = true := rfl
example : article1785WithdrawalPeriodOpen false (.requiredReceivedLate true) = true := rfl
example : article1785WithdrawalPeriodOpen false (.requiredReceivedLate false) = false := rfl

example : article1786WithdrawalIndemnityWithinLimit 500 100000 = true := by decide
example : article1786WithdrawalIndemnityWithinLimit 501 100000 = false := by decide
example : (PreliminaryContractContentFacts.mk true true true false true).compliesWithArticle1786 =
    false := rfl

example : Article1787SaleSubject.dividedCoOwnershipFraction.requiresMemorandum = true := rfl
example : Article1787SaleSubject.requiresMemorandum
    .fractionWithPeriodicSuccessiveEnjoymentForSeveralPurchasers = true := rfl
example : Article1787SaleSubject.other.requiresMemorandum = false := rfl

example : (Article1788MemorandumFacts.mk true true true true true true false).complies =
    false := rfl
example : article1789MemorandumCompliesForDividedFraction true false = false := rfl

example : article1790SyndicateMaySeekResiliation true true false = false := rfl
example : article1790SyndicateMaySeekResiliation true true true = true := rfl
example : article1790LeasePriority [4, 3, 2, 1] 2 = [4, 3] := rfl
example : article1790LeasePriority [4, 3, 2, 1] 4 = [] := rfl

example : article1791ContingencyContributionComplies 5 1000 false = true := by decide
example : article1791ContingencyContributionComplies 4 1000 true = true := by decide
example : article1791DeveloperReimbursement 90 100 0 = 0 := by decide
example : article1791DeveloperReimbursement 89 100 2 = 9 := by decide
example : article1791DeveloperReimbursement 89 100 20 = 0 := by decide

example : article1791_1DepositFullyProtected 500 500 [.insurance, .suretyship] = true := by decide
example : article1791_1DepositFullyProtected 500 499 [.insurance] = false := by decide
example : article1791_1DepositMustBeReturned true true true = true := rfl
example : article1791_1DepositMustBeReturned true true false = false := rfl

example : article1792MayResolveWithoutFormality true true false = true := rfl
example : article1792MayResolveWithoutFormality true true true = false := rfl
example : article1793Remedy true true true false = .annulmentAndDamages := rfl
example : article1793Remedy true true true true =
    .maintainSaleAndReduceObligationByRecoverableDamages := rfl
example : article1793Remedy true false true false = .requirementsNotEstablished := rfl
example : article1794EnterpriseWarrantyRulesApply true false = true := rfl

example : article1795IsExchange true true = true := rfl
example : article1795IsExchange true false = false := rfl
example : article1796ExchangeEffect true true =
    .returnReceivedPropertyWithoutDeliveringPromisedProperty := rfl
example : article1796ExchangeEffect true false = .cannotBeCompelledToDeliverPromisedProperty := rfl
example : article1796ExchangeEffect false true = .ruleNotTriggered := rfl

end QuebecLaw.Obligations
