import QuebecLaw.Obligations.AnnuityFormation

namespace QuebecLaw.Obligations

example : article2367IsAnnuityContract true (some .gratuitous) = true := rfl
example : article2367IsAnnuityContract true
    (some (.capitalAlienatedForDebtorsBenefit (.money .instalments))) = true := rfl
example : article2367IsAnnuityContract false
    (some (.capitalAlienatedForDebtorsBenefit .immovableProperty)) = false := rfl
example : article2367IsAnnuityContract true none = false := rfl

example : article2368SaleRulesPrincipallyApply true true = true := rfl
example : article2368SaleRulesPrincipallyApply false true = false := rfl
example : article2369AnnuitantMayDifferFromCapitalSupplier = true := rfl
example : article2369ExemptFromGiftForms true = true := rfl
example : article2370ChapterRulesApply .contract = true := rfl
example : article2370ChapterRulesApply .will = true := rfl
example : article2370ChapterRulesApply .judgment = true := rfl
example : article2370ChapterRulesApply .law = true := rfl
example : article2371AnnuityKind .oneOrMoreLifetimes = .life := rfl
example : article2371AnnuityKind .otherwiseDetermined = .fixedTerm := rfl

example : Article2372MeasuringLife.constitutor.permitted = true := rfl
example : Article2372MeasuringLife.annuitant.permitted = true := rfl
example : (Article2372MeasuringLife.thirdPerson false).permitted = true := rfl
example : (Article2372MeasuringLife.thirdPerson true).permitted = false := rfl
example : article2372MayContinueBeyondMeasuringLife true (some .determinatePerson) = true := rfl
example : article2372MayContinueBeyondMeasuringLife true (some .annuitantsHeirs) = true := rfl
example : article2372MayContinueBeyondMeasuringLife false (some .annuitantsHeirs) = false := rfl

example : Article2373MeasuringLifeAtPaymentStart.alreadyDead.rendersAnnuityWithoutEffect =
    true := rfl
example : (Article2373MeasuringLifeAtPaymentStart.alive (some 30)).rendersAnnuityWithoutEffect =
    true := rfl
example : (Article2373MeasuringLifeAtPaymentStart.alive (some 31)).rendersAnnuityWithoutEffect =
    false := rfl
example : Article2373MeasuringLifeAtPaymentStart.rendersAnnuityWithoutEffect
    (.notYetExisting true true) = false := rfl
example : Article2373MeasuringLifeAtPaymentStart.rendersAnnuityWithoutEffect
    (.notYetExisting true false) = true := rfl

example : article2374SuccessiveFirstLifeRequirementMet true false false = true := rfl
example : article2374SuccessiveFirstLifeRequirementMet false true true = true := rfl
example : article2374SuccessiveFirstLifeRequirementMet false true false = false := rfl
example : article2374SuccessiveAnnuityTerminates true false = true := rfl
example : article2374SuccessiveAnnuityTerminates false true = true := rfl
example : article2374SuccessiveAnnuityTerminates false false = false := rfl
example : article2375PresumedLifeAnnuity true = some .lenderBenefitsForLendersLifetime := rfl
example : article2375PresumedLifeAnnuity false = none := rfl

example : article2376HundredYearCapBarsContinuedPayment true = true := rfl
example : article2376DurationInWholeYears 99 = 99 := rfl
example : article2376DurationInWholeYears 100 = 100 := rfl
example : article2376DurationInWholeYears 101 = 100 := rfl
example : article2377ProtectedAmount true true 100 40 = 40 := rfl
example : article2377ProtectedAmount true true 100 120 = 100 := rfl
example : article2377ProtectedAmount true false 100 40 = 0 := rfl
example : article2377ProtectedAmount false true 100 40 = 0 := rfl

end QuebecLaw.Obligations
