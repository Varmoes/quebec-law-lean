import QuebecLaw.Obligations.PaymentImputationAndTender

namespace QuebecLaw.Obligations

example : article1569ImputationAllowed true true false false = false := rfl
example : article1569ImputationAllowed true true false true = true := rfl
example : article1569ImputationAllowed true false false false = true := rfl
example : article1570CapitalPreferenceAllowed true false = false := rfl
example : article1570AllocateInterestFirst 30 10 100 = ⟨10, 20, 0⟩ := by decide
example : article1570AllocateInterestFirst 5 10 100 = ⟨5, 0, 0⟩ := by decide
example : article1571MayReimputeAfterAcquittance true false = false := rfl
example : article1571MayReimputeAfterAcquittance true true = true := rfl

example : article1572PriorityDebts
    [⟨"future", false, 50, 20⟩, ⟨"low", true, 1, 1⟩, ⟨"high", true, 5, 5⟩] =
    ["high"] := by decide
example : article1572PriorityDebts
    [⟨"later", true, 5, 10⟩, ⟨"first", true, 5, 5⟩, ⟨"also first", true, 5, 5⟩] =
    ["first", "also first"] := by decide

example : (Article1573TenderFacts.mk true true true true).checkRequirements = true := rfl
example : (Article1573TenderFacts.mk true true true false).checkRequirements = false := rfl
example : (MonetaryTenderForm.creditorOrderCheque false).satisfiesArticle1574 = false := rfl
example : (MonetaryTenderForm.undertaking true true true true true).satisfiesArticle1574 =
    true := rfl
example : (MonetaryTenderForm.undertaking true true true false true).satisfiesArticle1574 =
    false := rfl
example : (TenderEvidence.notarialActEnMinute true false).satisfiesArticle1575 = false := rfl
example : (TenderEvidence.otherManner true).satisfiesArticle1575 = true := rfl
example : article1576RequiresDeposit true = true := rfl
example : Article1577WrittenNotice.equivalentToTender
    (.readyAtDebtorDomicileOrLocationOfProperty true) = true := rfl
example : Article1577WrittenNotice.equivalentToTender
    (.asksCreditorWhetherWillingToReceive true true true false) = false := rfl
example : article1578DepositNoticeEquivalentToTender true true false = false := rfl
example : (Article1579TenderContent.mk true true true true false).checkRequirements =
    false := rfl
example : (Article1579TenderContent.mk true true true false false).checkRequirements =
    true := rfl
example : Article1580CreditorConduct.cannotBeFoundDespiteDebtorDiligence.inDefaultByOperationOfLaw =
    true := rfl
example : Article1580CreditorConduct.dispensesWithTenderAndNotice
    .clearlyDeclaresIntentToRefuseAnyTender = true := rfl
example : Article1580CreditorConduct.dispensesWithTenderAndNotice
    .refusesValidTenderWithoutJustification = false := rfl

end QuebecLaw.Obligations
