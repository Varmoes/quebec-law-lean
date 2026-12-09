import QuebecLaw.PublicationOfRights.CancellationGrounds

namespace QuebecLaw.PublicationOfRights

example : article3057CancellationEntryRegister .landRegister = .registerOfMentions := rfl
example : article3057CancellationEntryRegister .registerOfPersonalAndMovableRealRights =
    .registerOfPersonalAndMovableRealRights := rfl
example : article3057_1VoluntaryOrJudicialRoute false = .judicial := rfl
example : article3057_1OrdinaryApplicationComplies true true true false = false := rfl
example : article3057_1OrdinaryApplicationComplies true true true true = true := rfl
example : article3057_2LandRegisterNotationRequired true false = true := rfl
example : article3057_2LandRegisterNotationRequired true true = false := rfl

example : article3058RegistrationExpiredByLaw true true false = true := rfl
example : article3058RegistrationExpiredByLaw true false false = false := rfl
example : article3058RegistrationExpiredByLaw true true true = false := rfl

example : article3059VoluntaryCancellation true = true := rfl
example : article3059LandCancellationOnApplication .hypothecExtinguishedByStatutoryLapse true =
    true := rfl
example : article3059LandCancellationOnApplication .hypothecRestrictionOrOtherFixedTermRightExpired
    false = false := rfl
example : Article3059MovableCancellationGround.registrarMayCancelOnOwnInitiative
    .registeredAddressNoLongerEffective = true := rfl
example : article3059MovableCancellationFormComplies true false = false := rfl

example : Article3061ConstructionCancellationFacts.mayCancel ⟨true, true, false, false, true, true⟩ =
    true := rfl
example : Article3061ConstructionCancellationFacts.mayCancel ⟨true, true, true, false, true, true⟩ =
    false := rfl
example : Article3061ConstructionCancellationFacts.mayCancel ⟨true, true, false, true, true, true⟩ =
    false := rfl
example : Article3061ConstructionCancellationFacts.mayCancel ⟨true, true, false, false, true, false⟩ =
    false := rfl
example : article3061SyndicateHypothecMayCancel true true false = true := rfl
example : article3061SyndicateHypothecMayCancel true true true = false := rfl
example : article3061MayCancelAfterPublishedAction true .filedCourtClerkCertificateOfDiscontinuance =
    true := rfl

example : Article3062FamilyResidenceGround.qualifies (.parentalUnionCeased 120) =
    false := by decide
example : Article3062FamilyResidenceGround.qualifies (.parentalUnionCeased 121) =
    true := by decide
example : article3062FamilyResidenceCancellationSupported true false
    .spousesConsentedToCancellation .none = true := rfl
example : article3062FamilyResidenceCancellationSupported true true .divorce
    (.judgmentNotice true .notarialNoticeSignedByNotary) = true := rfl
example : article3062FamilyResidenceCancellationSupported true true .divorce
    (.judgmentNotice true .absent) = false := rfl
example : article3062FamilyResidenceCancellationSupported true true
    .spouseDiedAndSuccessionLiquidated (.deathAndLiquidation true false) = false := rfl
example : article3062FamilyResidenceCancellationSupported true false
    .spouseDiedAndSuccessionLiquidated (.deathAndLiquidation true true) = false := rfl

example : Article3063JudicialCancellationGround.effect .nullOrFormallyIrregularTitle =
    .courtMayOrderCancellation := rfl
example : Article3063JudicialCancellationGround.effect
    .familyResidenceDeclarationPropertyCeasedToServeThatPurpose = .courtShallOrderCancellation :=
  rfl
example : article3063LandRegisterCancellationSummaryAvailable false true = false := rfl

example : Article3065Acquittance.total.consentEffect = .consentToCancellation := rfl
example : Article3065Acquittance.consentEffect (.partialAcquittance 325) = .consentToEquivalentReduction 325 :=
  rfl
example : article3065CreditorMustRegisterAcquittance 30 20 10 = true := by decide
example : article3065CreditorMustRegisterAcquittance 29 20 10 = false := by decide
example : article3065DemandWithinCosts 31 20 10 = false := by decide

end QuebecLaw.PublicationOfRights
