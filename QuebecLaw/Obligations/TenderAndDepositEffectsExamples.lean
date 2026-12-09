import QuebecLaw.Obligations.TenderAndDepositEffects

namespace QuebecLaw.Obligations

example : article1581MayTakePreservationMeasure true true = true := rfl
example : article1581MayTakePreservationMeasure true false = false := rfl
example : article1581MaySellAndDepositProceeds true ⟨false, true, false⟩ = true := rfl
example : article1581MaySellAndDepositProceeds false ⟨true, true, true⟩ = false := rfl
example : article1581MaySellAndDepositProceeds true ⟨false, false, false⟩ = false := rfl

example : article1582CreditorBears true (.preservationExpense false) = false := rfl
example : article1582CreditorBears true .riskOfLossBySuperiorForce = true := rfl
example : article1582CreditorBears false .expenseOfDepositingProceeds = false := rfl

example : article1583DepositMeetsRequirements true .claimDisputedBetweenSeveralPersons
    .generalDepositOfficeForQuebec = true := by decide
example : article1583DepositMeetsRequirements true .creditorRefusesMoneyOrSecurities
    (.trustCompany false) = false := by decide
example : article1583DepositMeetsRequirements true .paymentPreventedByMissingCreditorAtPaymentPlace
    (.duringProceedings true) = true := by decide
example : article1583DepositMeetsRequirements true .otherPermittedGround
    (.duringProceedings false) = false := by decide
example : article1583DepositMeetsRequirements true .noEstablishedGround
    (.trustCompany true) = false := by decide

example : article1584WithdrawalEffect false .outsideProceedings =
    .withdrawalWithoutReleasingCoDebtorsOrSureties := rfl
example : article1584WithdrawalEffect false (.duringProceedings false) =
    .unavailableUnderArticle1584 := rfl
example : article1584WithdrawalEffect true (.duringProceedings true) =
    .unavailableUnderArticle1584 := rfl

example : article1585WithdrawalEffect true true =
    .permittedSubjectToThirdPersonRightsAndCoDebtorAndSuretyRelease := rfl
example : article1585WithdrawalEffect true false = .unavailableWithoutCreditorConsent := rfl
example : article1585WithdrawalEffect false true = .outsideCourtValidatedDepositRule := rfl

example : article1586ReleasedFromFutureInterestOrIncome true = true := rfl
example : article1587InterestRecipient false false = .creditor := rfl
example : article1587InterestRecipient true false = .debtor := rfl
example : article1587InterestRecipient true true = .creditor := rfl

example : article1588EquivalentPaymentDate .dateOfTender true false true = some .dateOfTender := rfl
example : article1588EquivalentPaymentDate .dateOfEquivalentNotice false true true =
    some .dateOfEquivalentNotice := rfl
example : article1588EquivalentPaymentDate .dateOfTender true true false = none := rfl
example : article1589CreditorBearsTenderAndDepositExpenses true true = true := rfl
example : article1589CreditorBearsTenderAndDepositExpenses true false = false := rfl

example : (Article1590PerformanceFacts.mk true false true).meetsCreditorEntitlement = false := rfl
example : Article1590DefaultFacts.maySeek ⟨true, false, true, false⟩ .specificPerformance =
    true := rfl
example : Article1590DefaultFacts.maySeek ⟨true, false, true, false⟩
    .contractualResolutionResiliationOrReduction = false := rfl
example : Article1590DefaultFacts.maySeek ⟨true, true, true, true⟩ .specificPerformance =
    false := rfl

example : Article1591NonperformanceFacts.mayWithholdCorrelativePerformance
    ⟨true, true, false, true, false⟩ = true := rfl
example : Article1591NonperformanceFacts.mayWithholdCorrelativePerformance
    ⟨true, false, true, true, false⟩ = true := rfl
example : Article1591NonperformanceFacts.mayWithholdCorrelativePerformance
    ⟨true, true, false, false, false⟩ = false := rfl
example : Article1591NonperformanceFacts.mayWithholdCorrelativePerformance
    ⟨true, true, false, true, true⟩ = false := rfl

example : (Article1592RetentionFacts.mk true true true false).mayRetain = true := rfl
example : (Article1592RetentionFacts.mk true true true true).mayRetain = false := rfl
example : (Article1592RetentionFacts.mk true true false false).mayRetain = false := rfl

end QuebecLaw.Obligations
