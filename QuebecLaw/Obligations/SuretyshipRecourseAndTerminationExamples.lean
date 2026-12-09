import QuebecLaw.Obligations.SuretyshipRecourseAndTermination

namespace QuebecLaw.Obligations

example : Article2356RecourseBasis.maximumClaim (.debtorConsented 1000 200 80) =
    1280 := by decide
example : Article2356RecourseBasis.maximumClaim (.debtorDidNotConsent 950 70) =
    1020 := by decide
example : article2357ReimbursementWithinEnrichment true 500 500 = true := by decide
example : article2357ReimbursementWithinEnrichment true 501 500 = false := by decide
example : article2357ReimbursementWithinEnrichment false 500 500 = false := by decide

example : article2358DebtorRecourse false true .noSuchDefense = .barred := rfl
example : article2358DebtorRecourse false false .wouldExtinguishDebt = .barred := rfl
example : article2358DebtorRecourse false false (.wouldReduceDebtTo 540) = .limitedTo 540 := rfl
example : article2358DebtorRecourse true true .wouldExtinguishDebt =
    .noRestrictionUnderArticle2358 := rfl
example : article2358RetainsCreditorRecourse true = true := rfl

example : article2359MayActBeforePaying true (some .suretySuedForPayment) = true := rfl
example : article2359MayActBeforePaying true (some .debtorInsolvent) = true := rfl
example : article2359MayActBeforePaying true (some .applicableTermExpiredAndDebtPayable) =
    true := rfl
example : article2359MayActBeforePaying true none = false := rfl
example : article2359MayActBeforePaying false (some .debtorInsolvent) = false := rfl

example : article2360PersonalRecourseForCoSuretysShare true true true = true := rfl
example : article2360PersonalRecourseForCoSuretysShare true true false = false := rfl
example : article2360HasSubrogationRecourse true true = true := rfl
example : Article2360Contributor.suretyWhoPaid.bearsInsolvencyContribution = true := rfl
example : Article2360Contributor.insolventSuretyWhoseShareIsAllocated.bearsInsolvencyContribution =
    false := rfl

example : article2361TerminatesOnSuretyDeath true = true := rfl
private def eligibleTermination : Article2362TerminationFacts :=
  ⟨true, false, true, false, true, true, true⟩

example : eligibleTermination.suretyMayTerminate = true := rfl
example : Article2362TerminationFacts.suretyMayTerminate
    { eligibleTermination with isJudicialSuretyship := true } = false := rfl
example : Article2362TerminationFacts.suretyMayTerminate
    { eligibleTermination with threeYearThresholdMet := false } = false := rfl
example : Article2362TerminationFacts.suretyMayTerminate
    { eligibleTermination with coveredDebtHasBecomeDue := true } = false := rfl
example : Article2362TerminationFacts.suretyMayTerminate
    { eligibleTermination with sufficientPriorNoticeGivenToAllOtherSuretiesWhereApplicable :=
        false } = false := rfl

example : article2363TerminatesOnCessationOfDuties true true = true := rfl
example : article2363TerminatesOnCessationOfDuties false true = false := rfl
example : article2364LiabilitySurvivesTermination true = true := rfl
example : article2364LiabilitySurvivesTermination false = false := rfl
example : article2365DischargeAmount true 1000 900 = 900 := by decide
example : article2365DischargeAmount true 1000 1200 = 1000 := by decide
example : article2365DischargeAmount false 1000 900 = 0 := rfl
example : article2366SuretyDischarged true = true := rfl
example : article2366SuretyDischarged false = false := rfl

end QuebecLaw.Obligations
