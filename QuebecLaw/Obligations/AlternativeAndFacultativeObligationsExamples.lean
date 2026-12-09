import QuebecLaw.Obligations.AlternativeAndFacultativeObligations

namespace QuebecLaw.Obligations

example : articles1545And1551AreAlternative [true, true] true = true := by decide
example : articles1545And1551AreAlternative [true, true, true] true = true := by decide
example : articles1545And1551AreAlternative [true, false, true] true = false := by decide
example : articles1545And1551AreAlternative [true] true = false := by decide
example : articles1545And1551AreAlternative [true, true] false = false := by decide

example : article1546ChoiceHolder false false = .debtor := rfl
example : article1546ChoiceHolder true false = .creditor := rfl
example : article1546ChoiceHolder false true = .creditor := rfl
example : article1546ChoiceHolder true true = .debtor := rfl

example : article1547MixedPerformanceBarred true = true := rfl
example : article1547MixedPerformanceBarred false = false := rfl

example : article1548Effect .oneRemains = .mustPerformRemainingPrestation := rfl
example : article1548Effect (.neitherRemainsWithDebtorFault (some 500)) =
    .liabilityUpToLastRemainingValue 500 := rfl
example : article1548Effect (.neitherRemainsWithDebtorFault none) = .needsLastRemainingValue := rfl

example : article1549Effect (.oneRemains false) = .mustAcceptRemainingPrestation := rfl
example : article1549Effect (.oneRemains true) =
    .choiceOfSpecificPerformanceOrReparationForImpossiblePrestation := rfl
example : article1549Effect .neitherRemainsBothDueToDebtorFault = .reparationForEitherPrestation :=
  rfl

example : article1550AlternativeObligationExtinguished true true = true := rfl
example : article1550AlternativeObligationExtinguished true false = false := rfl
example : article1550AlternativeObligationExtinguished false true = false := rfl

example : article1552IsFacultative 1 true = true := by decide
example : article1552IsFacultative 2 true = false := by decide
example : article1552DebtorReleasedByImpossibility true false = true := rfl
example : article1552DebtorReleasedByImpossibility true true = false := rfl

example : Article1553Performance.moneyDeliveredInSatisfaction.constitutesPayment = true := rfl
example : Article1553Performance.actualPerformanceOfObject.constitutesPayment = true := rfl
example : Article1553Performance.other.constitutesPayment = false := rfl

example : Article1554PaymentStatus.paidWithoutObligation.recoverable = true := rfl
example : Article1554PaymentStatus.naturalObligationVoluntarilyDischarged.recoverable =
    false := rfl

example : article1555ThirdPartyOfferQualifies true true false false = true := rfl
example : article1555ThirdPartyOfferQualifies true true true false = false := rfl
example : article1555ThirdPartyOfferQualifies true true false true = false := rfl
example : article1555MayCompelReceiptFromThirdPerson true = false := rfl

example : article1556PayerMayGiveInPayment false = false := rfl
example : article1556RecoveryBarred true true = true := rfl
example : article1556RecoveryBarred false true = false := rfl
example : article1556RecoveryBarred true false = false := rfl

end QuebecLaw.Obligations
