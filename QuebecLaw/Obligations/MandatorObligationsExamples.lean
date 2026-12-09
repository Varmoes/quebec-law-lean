import QuebecLaw.Obligations.MandatorObligations

namespace QuebecLaw.Obligations

example : article2149CooperationDutyMet true = true := rfl
example : article2149CooperationDutyMet false = false := rfl

example : (Article2150PaymentFacts.mk true 7000 4600 1000).payments =
    ⟨7000, 4600, 1000⟩ := rfl
example : (Article2150PaymentFacts.mk false 7000 4600 1000).payments = ⟨0, 4600, 1000⟩ := rfl

private def datePaid : Std.Time.PlainDate := .ofYearMonthDayClip 2026 11 30

example : article2151InterestStartDate true datePaid = some datePaid := rfl
example : article2151InterestStartDate false datePaid = none := rfl

example : article2152MandatorEffect (.withinMandate true) =
    .dischargesMandataryFromObligationToThirdPerson := rfl
example : article2152MandatorEffect (.exceedsMandate true) = .fullyLiableToMandatary := rfl
example : article2152MandatorEffect (.exceedsMandate false) = .noDutyEstablishedUnderArticle2152 :=
  rfl
example : article2152MandatorEffect (.afterTerminationOfOtherwiseApplicableMandate false true) =
    .fullyLiableToMandatary := rfl
example : article2152MandatorEffect (.afterTerminationOfOtherwiseApplicableMandate false false) =
    .noDutyEstablishedUnderArticle2152 := rfl

example : article2153RatificationPresumed true true = true := rfl
example : article2153RatificationPresumed true false = false := rfl

example : article2154MandatorMustIndemnify (some .material) false = true := rfl
example : article2154MandatorMustIndemnify (some .material) true = false := rfl
example : article2154MandatorMustIndemnify none false = false := rfl

example : article2155PayableDespiteLackOfSuccess 6000 false = some 6000 := rfl
example : article2155PayableDespiteLackOfSuccess 6000 true = none := rfl

example : article2156MandatorsObligationsAreSolidary 1 = false := by decide
example : article2156MandatorsObligationsAreSolidary 2 = true := by decide

end QuebecLaw.Obligations
