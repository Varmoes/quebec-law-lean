import QuebecLaw.Obligations.EffectsOfConditionsAndTerms

namespace QuebecLaw.Obligations

open Std.Time

example : article1503ObligationBecomesAbsolute true = true := rfl
example : article1504MayPreserveRights true false = false := rfl
example : article1504MayPreserveRights true true = true := rfl
example : article1505ConditionAloneBarsTransferOrTransmission = false := rfl

private def referenceDate : PlainDate := .ofYearMonthDayClip 2024 2 28

example : article1506RetroactiveDate true referenceDate = some referenceDate := rfl
example : article1506RetroactiveDate false referenceDate = none := rfl
example : article1507Effect .suspensive true = .performanceAsIfObligationExistedSinceUndertaking := rfl
example : article1507Effect .resolutory true = .mutualRestitutionAsIfObligationNeverExisted := rfl
example : article1507Effect .resolutory false = .noFulfilmentEffect := rfl

example : article1508HasSuspensiveTerm true true true = true := rfl
example : article1508HasSuspensiveTerm true false true = false := rfl

example : article1509ExpiryInDays referenceDate 1 = .ofYearMonthDayClip 2024 2 29 := by decide
example : article1509ExpiryInDays referenceDate 2 = .ofYearMonthDayClip 2024 3 1 := by decide
example : article1510ExigibilityDate true referenceDate = some referenceDate := rfl
example : article1510ExigibilityDate false referenceDate = none := rfl

example : article1511Benefit none = .debtor := rfl
example : article1511Benefit (some .creditor) = .creditor := rfl
example : article1511MayRenounceWithoutConsent .creditor .creditor = true := rfl
example : article1511MayRenounceWithoutConsent .creditor .debtor = false := rfl
example : article1511MayRenounceWithoutConsent .both .debtor = false := rfl

example : (Article1512TermFacts.mk true true true false false).courtMayFixTerm = true := rfl
example : (Article1512TermFacts.mk true true false false false).courtMayFixTerm = false := rfl
example : (Article1512TermFacts.mk false false false true true).courtMayFixTerm = true := rfl
example : (Article1512TermFacts.mk false false false true false).courtMayFixTerm = false := rfl

end QuebecLaw.Obligations
