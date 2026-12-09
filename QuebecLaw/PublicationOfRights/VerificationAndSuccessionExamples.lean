import QuebecLaw.PublicationOfRights.VerificationAndSuccession

namespace QuebecLaw.PublicationOfRights

example : (Article2991PrivateWritingFacts.mk true true true true).complies = true := rfl
example : (Article2991PrivateWritingFacts.mk true false true true).complies = false := rfl
example : article2992SummaryAccuracyCertified false true = true := rfl
example : article2992SummaryAccuracyCertified false false = false := rfl
example : (Article2993CertificationFormFacts.mk true false false false).complies = true := rfl
example : (Article2993CertificationFormFacts.mk false true true false).complies = false := rfl
example : article2994CourtMayAuthorizeDespiteMissingCertification true true = true := rfl
example : article2994RegistrationMeetsJudgmentRequirements true false = false := rfl

example : article2995VerificationCertificateRequiredInPersonalAndMovableRealRightsRegister =
    false := rfl
example : Article2995LandDocument.immovableLease.witnessesMayReplaceVerification true true =
    true := rfl
example : Article2995LandDocument.immovableLease.witnessesMayReplaceVerification true false =
    false := rfl
example : Article2995LandDocument.witnessesMayReplaceVerification
    .hypothecaryRepresentativeReplacementNotice true true = false := rfl
example : Article2995LandDocument.witnessesMayReplaceVerification
    .familyJudgmentRightRegistrationCancellationOrReductionNotice true true = false := rfl

example : (Article2996BoundaryMarkingFacts.mk true true true false false).complies = true := rfl
example : (Article2996BoundaryMarkingFacts.mk true true false true false).complies = false := rfl
example : (Article2996BoundaryMarkingFacts.mk true true false true true).complies = true := rfl

example : article2997PlanPublicationRouteMet true false true true = true := rfl
example : article2997PlanPublicationRouteMet true true true true = false := rfl

example : article2998ImmovableRouteMet false = false := rfl
example : Article2998MovableSubject.transmissionOfHypothecaryClaim.registrationRouteMet true true =
    true := by decide
example : Article2998MovableSubject.other.registrationRouteMet true true = false := by decide
example : Article2998MovableSubject.advanceRegistration.registrationRouteMet true false =
    false := by decide
example : (Article2999SuccessionDeclarationFacts.mk true true true true false true true).complies =
    false := rfl

private def leaseNoticeWithoutDates : Article2999_1LeaseNoticeFacts := ⟨true, true, true, true,
  false, false⟩

example : leaseNoticeWithoutDates.complies .rightsUnderLease .notarialNoticeSignedByNotary =
    false := by decide
example : leaseNoticeWithoutDates.complies .assignmentOfLease .notarialNoticeSignedByNotary =
    true := by decide
example : leaseNoticeWithoutDates.complies .extinctionOfLeaseRights .missing =
    false := by decide

example : Article2999_1_1FamilyJudgmentNoticeFacts.complies ⟨true, true, true, false⟩
    .notaryOrAdvocateCertifiedAccuracy = false := by decide
example : Article2999_1_1FamilyJudgmentNoticeFacts.complies ⟨true, true, true, true⟩
    .notarialNoticeSignedByNotary = true := by decide

example : article2999_2ReplacementNoticeGivenByRequiredPersons true true false = true := rfl
example : article2999_2ReplacementNoticeGivenByRequiredPersons true false true = true := rfl
example : article2999_2ReplacementNoticeGivenByRequiredPersons false true true = false := rfl
example : article2999_2ReplacementNoticeGivenByRequiredPersons true false false = false := rfl

end QuebecLaw.PublicationOfRights
