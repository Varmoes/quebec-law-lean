import QuebecLaw.Obligations.SolidaryContributionAndCreditors

namespace QuebecLaw.Obligations

private def specifiedSeparatePayment : SeparateSolidaryPaymentFacts := ⟨true, true, true⟩
private def reservedSeparatePayment : SeparateSolidaryPaymentFacts := ⟨true, false, true⟩

example : specifiedSeparatePayment.renouncesSolidarityUnderArticle1533 = true := rfl
example : reservedSeparatePayment.renouncesSolidarityUnderArticle1533 = false := rfl
example : (SeparateSolidaryPaymentFacts.mk true true false).renouncesSolidarityUnderArticle1533 =
    false := rfl

example : specifiedSeparatePayment.periodicRecourseEffect false =
    .lostForDuePaymentsOrInterestOnly := rfl
example : specifiedSeparatePayment.periodicRecourseEffect true =
    .lostAlsoForFuturePaymentsOrInterestAndCapital := rfl
example : reservedSeparatePayment.periodicRecourseEffect true = .retainedUnderArticle1534 := rfl

example : article1535LosesSolidaryRecourse true true false = true := rfl
example : article1535LosesSolidaryRecourse true false true = true := rfl
example : article1535LosesSolidaryRecourse true false false = false := rfl
example : article1535LosesSolidaryRecourse false true true = false := rfl

example : article1536RecoveryWithinShare true 10000 10000 = true := by decide
example : article1536RecoveryWithinShare true 10001 10000 = false := by decide
example : article1536RecoveryWithinShare false 10000 10000 = false := by decide

example : Article1537ContributionBasis.share (.ordinary (.equal 2)) = some ⟨1, 3⟩ := by decide
example : Article1537ContributionBasis.share (.ordinary (.unequal 2 [4, 2])) =
    some ⟨2, 8⟩ := by decide
example : Article1537ContributionBasis.share (.ordinary (.unequal 0 [0, 0])) =
    none := by decide
example : Article1537ContributionBasis.share (.exclusiveInterestOrSoleFault true) =
    some ⟨1, 1⟩ := rfl
example : Article1537ContributionBasis.share (.exclusiveInterestOrSoleFault false) =
    some ⟨0, 1⟩ := rfl

example : article1538InsolvencyContribution (.equal 1) false =
    some ⟨⟨1, 2⟩, .coDebtor⟩ := by decide
example : article1538InsolvencyContribution (.unequal 2 [3]) true =
    some ⟨⟨2, 5⟩, .creditorWhoRenouncedSolidarityAsToCoDebtor⟩ := by decide

example : Article1539ContributionDefense.mayRaise (.common false) = true := rfl
example : Article1539ContributionDefense.mayRaise (.common true) = false := rfl
example : Article1539ContributionDefense.mayRaise .personalToSuedDebtor = true := rfl
example : Article1539ContributionDefense.mayRaise .purelyPersonalToOtherCoDebtors =
    false := rfl

example : article1540ObligationDividesAmongDebtorsHeirs false = true := rfl
example : article1540ObligationDividesAmongDebtorsHeirs true = false := rfl
example : article1541CreditorSolidarityExists true = true := rfl
example : article1541CreditorSolidarityExists false = false := rfl
example : article1542ReleasesTowardOtherCreditors true = true := rfl
example : article1542ReleasesTowardOtherCreditors false = false := rfl
example : article1543DebtorMayChooseSolidaryCreditor false = true := rfl
example : article1543DebtorMayChooseSolidaryCreditor true = false := rfl
example : article1543NonpaymentExtinctionWithinShare 12000 12000 = true := by decide
example : article1543NonpaymentExtinctionWithinShare 12001 12000 = false := by decide
example : article1544ObligationDividesAmongCreditorsHeirs = true := rfl

end QuebecLaw.Obligations
