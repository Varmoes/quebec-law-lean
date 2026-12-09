import QuebecLaw.Obligations.SuretyshipCreditorEffects

namespace QuebecLaw.Obligations

example : article2345CreditorMustInform true true .progressOfPrincipalObligationPerformance =
    true := by decide
example : article2345CreditorMustInform false true .contentOfPrincipalObligation = false := by decide

example : article2346SuretyMustPerform true = true := rfl
example : article2346SuretyMustPerform false = false := rfl

example : article2347DiscussionAvailability (.direct .agreement) false =
    .benefitAvailableUnlessFurtherBarApplies := rfl
example : article2347DiscussionAvailability (.direct .law) true =
    .noBenefitEstablishedUnderThisRule := rfl
example : article2347DiscussionAvailability .suretyOfJudicialSurety false =
    .barredAsToPrincipalDebtorAndJudicialSurety := rfl

private def validDiscussion : Article2348DiscussionFacts := ⟨true, true, true, true⟩

example : validDiscussion.creditorLiabilityInCents true true 200000 150000 = 150000 := by decide
example : validDiscussion.creditorLiabilityInCents true true 100000 150000 = 100000 := by decide
example : validDiscussion.creditorLiabilityInCents true false 200000 150000 = 0 := by decide
example : Article2348DiscussionFacts.creditorLiabilityInCents
    { validDiscussion with advancedRequiredCosts := false } true true 200000 150000 =
    0 := by decide

example : article2349CoSuretyRule 2 true false .other =
    .liableForWholeButMaySeekDivisionIntoShares := by decide
example : article2349CoSuretyRule 2 true true .other =
    .liableForWholeWithoutDivisionUnderThisRule := by decide
example : article2349CoSuretyRule 2 true false .solidarySuretyWithPrincipalDebtor =
    .liableForWholeWithoutDivisionUnderThisRule := by decide
example : article2349CoSuretyRule 1 true false .other = .outsideSameDebtorAndDebtRule := by decide

example : article2350InsolvencyEffect true .insolventWhenDivisionObtained =
    .suretyProportionatelyLiableForInsolvency := rfl
example : article2350InsolvencyEffect true .becameInsolventAfterDivision =
    .noLiabilityForLaterInsolvencyUnderThisRule := rfl

example : article2351CreditorBarredFromChallengingDivision true = true := rfl
example : Article2352Undertaking.solidaryCoDebtorWithPrincipalDebtor.effect =
    .barsDiscussionAndDivisionAndAppliesCompatibleSolidaryDebtRules := rfl

example : article2353DefenseAvailable true false false = true := rfl
example : article2353DefenseAvailable true true false = false := rfl
example : article2353DefenseAvailable true false true = false := rfl

example : Article2354TermEvent.mereExtensionGrantedByCreditorToPrincipalDebtor.suretyEffect =
    .mereExtensionDoesNotDischargeSurety := rfl
example : Article2354TermEvent.forfeitureOfTermByPrincipalDebtor.suretyEffect =
    .forfeitureEffectiveAgainstSurety := rfl

example : article2355AdvanceRenunciationBarred .information true = true := by decide
example : article2355AdvanceRenunciationBarred .subrogation true = true := by decide
example : article2355AdvanceRenunciationBarred .subrogation false = false := by decide

end QuebecLaw.Obligations
