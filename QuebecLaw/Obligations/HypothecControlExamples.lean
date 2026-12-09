import QuebecLaw.Obligations.HypothecControl

namespace QuebecLaw.Obligations

example : article2712FormalitiesMet true true true true = true := rfl
example : article2712FormalitiesMet true true true false = false := rfl
example : article2713MaySueToRecoverHypothecatedClaim .grantor true = true := by decide
example : article2713MaySueToRecoverHypothecatedClaim .creditor false = false := by decide

private def ordinaryClaim : Article2713_1ClaimFacts := ⟨true, false, false, false⟩

example : ordinaryClaim.deliveryAndHoldingMetByControl true = true := rfl
example : Article2713_1ClaimFacts.isMonetaryClaim
    { ordinaryClaim with representedByNegotiableInstrument := true } = false := rfl
example : Article2713_1ClaimFacts.isMonetaryClaim
    { ordinaryClaim with securityOrSecurityEntitlementUnderTransferAct := true } = false := rfl
example : Article2713_1ClaimFacts.isMonetaryClaim
    { ordinaryClaim with arisesFromDeliveryOfDeterminateCurrencyReturnableByManifestIntent := true } =
    false := rfl

example : article2713_2EligibleForControl true .thirdPerson = true := by decide
example : article2713_2EligibleForControl true .other = false := by decide
example : article2713_3ObtainsControl true true = true := rfl
example : article2713_3ObtainsControl true false = false := rfl

example : Article2713_4ControlFacts.controlObtained
    ⟨true, .financialAccountCreditBalance true, true, true, false⟩ = true := rfl
example : Article2713_4ControlFacts.controlObtained
    ⟨true, .financialAccountCreditBalance true, true, false, false⟩ = false := rfl
example : Article2713_4ControlFacts.controlObtained
    ⟨true, .financialAccountCreditBalance false, false, false, true⟩ = true := rfl
example : Article2713_4ControlFacts.controlObtained
    ⟨true, .moneyTransferredByGrantorToThirdPersonToSecurePerformanceTowardCreditor,
        false, false, true⟩ = false := rfl

example : article2713_5ThirdPersonMustEnterAgreement = false := rfl
example : article2713_5ThirdPersonMustConfirmAgreementExistence false = false := rfl
example : article2713_5ThirdPersonMustConfirmAgreementExistence true = true := rfl

example : Article2713_6FinancialAccountFacts.meetsDefinition ⟨false, true, true, true⟩ =
    true := rfl
example : Article2713_6FinancialAccountFacts.meetsDefinition ⟨true, true, true, true⟩ =
    false := rfl
example : Article2713_6AccountMaintainer.authorizedDepositInstitution.recognized =
    true := by decide

example : article2713_7ControlPersistsDespiteRetainedInstructions true = true := rfl
example : article2713_7WithdrawalEffect true true =
    .creditorMayWithdrawAnyTimeWithoutNotificationOrRegistrationForPublication := rfl

example : article2713_8Rank .creditorBecameFinancialAccountHolder .controlOfClaimAgainstCreditor =
    .firstRanksAhead := rfl
example : article2713_8Rank (.controlAgreement 4) .controlOfClaimAgainstCreditor =
    .secondRanksAhead := rfl
example : article2713_8Rank (.controlAgreement 4) .otherMovableHypothecWithoutControl =
    .firstRanksAhead := rfl
example : article2713_8Rank (.controlAgreement 4) (.controlAgreement 9) =
    .firstRanksAhead := by decide
example : article2713_8Rank (.controlAgreement 9) (.controlAgreement 9) =
    .samePriorityTimeNeedsAssessment := by decide

example : article2713_9GrantorRestrictionMet true false = false := rfl
example : article2713_9GrantorRestrictionMet true true = true := rfl

example : article2714Effect (.ship .equivalentForeignLaw) = .ineffectiveOnRegisteredShip := rfl
example : article2714Effect (.ship .neither) = .shipRegistrationNotABar := rfl
example : article2714Effect .freight = .cargoOrFreightSubjectToOthersStatutoryRights := rfl

example : article2714_1DeliveryAndHoldingMetByControl true true = true := rfl
example : article2714_1DeliveryAndHoldingMetByControl true false = false := rfl
example : article2714_2SecuritiesRank none (some 2) = .secondRanksAhead := rfl
example : article2714_2SecuritiesRank (some 4) (some 9) = .firstRanksAhead := by decide
example : article2714_2EntitlementRank (.controlAgreement 7) (.controlAgreement 3) =
    .secondRanksAhead := by decide
example : article2714_2EntitlementRank (.controlAgreement 1)
    .becameEntitlementHolderDirectlyOrThroughRepresentative = .secondRanksAhead := rfl
example : article2714_2EntitlementRank .otherEstablishedControl
    .otherMovableHypothecWithoutControl = .firstRanksAhead := rfl

example : article2714_3IntermediaryHasPriority true true true = true := rfl
example : article2714_3IntermediaryHasPriority true false true = false := rfl
example : article2714_4CertificatedSecuritiesPriority true true = true := rfl
example : article2714_4CertificatedSecuritiesPriority true false = false := rfl

example : article2714_5GrantorRestrictionMet true true false = true := rfl
example : article2714_5GrantorRestrictionMet true false false = false := rfl
example : article2714_6CreditorPowers true true false = ⟨false, true⟩ := rfl
example : article2714_6CreditorPowers false false false = ⟨false, false⟩ := rfl
example : article2714_7CertificateDelivery true true true = true := rfl
example : article2714_7CertificateDelivery true true false = false := rfl

end QuebecLaw.Obligations
