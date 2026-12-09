import QuebecLaw.Persons.CivilStatusAccess

namespace QuebecLaw.Persons

example : article144DocumentEffect .copyOfAct true false false =
    .publicationRequirementsUnmet := rfl
example : article144DocumentEffect .certificate true true false = .publishedAuthentic := rfl
example : article144DocumentEffect .attestation true true true = .publishedSubjectToArticle137 := rfl
example : article145MeetsCopyDefinition true false = false := rfl
example : Article146CivilStatusCertificateFacts.requirementsMet ⟨true, true, true, true, false⟩ =
    false := rfl
example : article146LimitedCertificateMayIssue .civilUnion true = true := rfl
example : article147AttestationScopeMet false .presenceOrAbsenceOfLegallyRequiredNotation =
    true := rfl
example : article147AttestationScopeMet true .birthAttestationInformationAndNatureOfAnyChanges =
    true := rfl
example : article148ApplicantEligible (.copyOrCertificate false) = false := rfl
example : article148ApplicantEligible (.attestation true false) = true := rfl
example : article148ApplicantEligible (.attestation false true) = true := rfl
example : article148ApplicantEligible (.detailedAttestation false) = false := rfl
example : article148MayRequireIdentityOrInterestVerification true true = true := rfl
example : article149OriginalActCopyAvailableAfterNonAdoptionReplacement true false = false := rfl
example : article149AdoptionOriginalActCopyAvailable (.adoptee false) = false := rfl
example : article149AdoptionOriginalActCopyAvailable
    (.firstDegreeDescendantOfDeceasedAdoptee true) = true := rfl
example : article149AdoptionOriginalActCopyAvailable
    (.designatedIdentityDisclosureAuthority true) = true := rfl
example : article149CourtAuthorizationRoute true false = false := rfl
example : article149AnnulledActCopyAvailable true true = true := rfl
example : article149_1CustomaryAdoptionCopyAvailable true true false = true := rfl
example : article149_1CustomaryAdoptionCopyAvailable true false true = true := rfl
example : article149_1CustomaryAdoptionCopyAvailable true false false = false := rfl
example : article150RegisterConsultationAllowed false = false := rfl
example : article150RegistrarMustSetSafeguards true = true := rfl
example : article151DesignationOrDelegationEffective (.temporaryReplacement false)
    true true true = false := rfl
example : article151DesignationOrDelegationEffective (.delegation true) true true true =
    true := rfl
example : article151MustPublishDesignationOrDelegation true = true := rfl
example : article151MatterDeterminedByGovernmentRegulation .feeExemptPersonsOrCategories =
    true := rfl
example : article152LocalOfficerMayPerformFunctions .inuit true true = true := rfl
example : article152MohawkSpecialProcedureAvailable true true .traditionalNamesOfCommunityMembers =
    true := rfl
example : article152_1CompetentToIssueCustomaryAdoptionCertificate true true true = false := rfl
example : article152_1CompetentToIssueCustomaryAdoptionCertificate true true false = true := rfl
example : article152_1AuthorityNoticeTimely .designation (some 30) = true := rfl
example : article152_1AuthorityNoticeTimely .cessationOfCompetence (some 31) = false := rfl

end QuebecLaw.Persons
