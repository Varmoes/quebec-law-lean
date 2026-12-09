import QuebecLaw.Property.InalienabilityAndSubstitution

namespace QuebecLaw.Property

example : InalienabilityStipulation.meetsArticle1212
    ⟨.gift, true, true, false, true, true⟩ = true := rfl
example : InalienabilityStipulation.meetsArticle1212
    ⟨.will, true, true, false, true, false⟩ = false := rfl
example : courtMayAuthorizeAlienationOfInalienableProperty true false true = true := rfl
example : inalienabilityStipulationOpposableToThirdPersons true false = false := rfl
example : stipulatedInalienabilityProtectsAgainstSeizure true true true true = false := rfl
example : inalienabilityClauseDeemedUnwritten false true = true := rfl
example : claimantMayInvokeNullityOfUnauthorizedAlienation .successorOfStipulator true false =
    true := rfl
example : establishedSubstitutionMeetsArticle1218 .other true true true = false := rfl
example : substituteBecomesNextInstitute true = true := rfl
example : unexplainedTestamentaryDisposalProhibitionEntailsSubstitution true false = false := rfl
example : substitutionRankWithinLimit 2 = true := by decide
example : substitutionRankWithinLimit 3 = false := by decide
example : stipulatedAccretionBetweenCoinstitutesKeepsRank true true = true := rfl
example : adaptedSuccessionRulesApplyToOpenedSubstitution true = true := rfl
example : instituteOwnsSeparateSubstitutionPatrimonyBeforeOpening true false = false := rfl
example : substitutionInventoryMeetsArticle1224 true true true false = false := rfl
example : instituteConductMeetsArticle1225 true true false = false := rfl
example : instituteResponsibleForSubstitutionAdministrationAct .paymentOfChargesOrDebts
    true = true := rfl
example : instituteMustInsureOrdinaryRisks true = false := rfl
example : substitutionInsuranceIndemnityJoinsSubstitutedProperty = true := rfl
example : usufructRulesGovernSubstitutedLandOperation .mining true = true := rfl
example : instituteMayMakeOrdinaryPropertyTransaction (.hypothec false false) = false := rfl
example : instituteMustReinvestInNameOfSubstitution .substitutedPropertyAlienationProceeds true =
    false := rfl
example : instituteMustReinvestInNameOfSubstitution .capitalReceivedFromGrantor true = true := rfl
example : annualSubstitutionDisclosureMeetsArticle1231 true false = false := rfl
example : instituteMayMakeExceptionalDisposition .bequest true false = false := rfl
example : propertyRemainsSubjectToSubstitutionUnderArticle1232 true = false := rfl

end QuebecLaw.Property
