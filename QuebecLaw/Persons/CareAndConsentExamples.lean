import QuebecLaw.Persons.CareAndConsent

namespace QuebecLaw.Persons

example : Article13EmergencyFacts.consentNotRequired ⟨true, true, true, false⟩ = true := rfl
example : Article13EmergencyFacts.consentNotRequired ⟨true, true, true, true⟩ = false := rfl
example : Article13EmergencyFacts.consentNotRequired ⟨true, true, false, false⟩ = false := rfl

example : article14RequiredCareConsentSourceAllowed .minorPersonally true = true := rfl
example : article14RequiredCareConsentSourceAllowed .minorPersonally false = false := rfl
example : article14RequiredCareConsentSourceAllowed .tutor false = true := rfl
example : article14ParentOrTutorMustBeInformed true true = true := rfl
example : article14ParentOrTutorMustBeInformed true false = false := rfl

example : Article15AdultRequiredCareFacts.consentRoute ⟨true, true, true, true⟩ =
    .mandataryOrTutor := rfl
example : Article15AdultRequiredCareFacts.consentRoute ⟨true, true, false, true⟩ =
    .marriedCivilUnionOrDeFactoSpouse := rfl
example : Article15AdultRequiredCareFacts.consentRoute ⟨true, true, false, false⟩ =
    .closeRelativeOrPersonWithSpecialInterest := rfl
example : Article15AdultRequiredCareFacts.consentRoute ⟨true, false, true, true⟩ =
    .outsideArticle15 := rfl

example : Article16RefusalFacts.authorizationRoute ⟨false, true, false, false, false⟩ =
    .courtAuthorizationRequired := rfl
example : Article16RefusalFacts.authorizationRoute ⟨false, true, true, false, false⟩ =
    .noCourtRequirementEstablishedUnderArticle16 := rfl
example : Article16RefusalFacts.authorizationRoute ⟨false, false, false, true, true⟩ =
    .parentalAuthorityOrTutorConsentSufficesForMinorRefusalException := rfl
example : Article16RefusalFacts.authorizationRoute ⟨true, false, false, true, true⟩ =
    .courtAuthorizationRequired := rfl

example : article17MinorMayConsentAloneToNonrequiredCare true true false = true := rfl
example : article17MinorMayConsentAloneToNonrequiredCare true true true = false := rfl
example : article18NonrequiredCareConsentRequirementsMet true true true false false = false := rfl
example : article18NonrequiredCareConsentRequirementsMet true true false true true = true := rfl
example : article18NonrequiredCareConsentRequirementsMet true false false false true = false := rfl

example : Article19AlienationAuthority.meetsAuthorityRequirements (.capableAdult true true) =
    true := rfl
example : Article19AlienationAuthority.meetsAuthorityRequirements (.minorOrIncapableAdult
    true true false true) = false := rfl
example : Article19AlienationAuthority.meetsAuthorityRequirements (.minorOrIncapableAdult
    true true true true) = true := rfl
example : article20AdultResearchConsentRequirementsMet true true false = false := rfl

private def approvedArticle21Facts : Article21ResearchQualifications :=
  ⟨true, .soleSubject true, false, true⟩

example : article21ResearchConsentRequirementsMet approvedArticle21Facts
    (.minorPersonally true true) true = true := rfl
example : article21ResearchConsentRequirementsMet approvedArticle21Facts
    (.minorPersonally true false) true = false := rfl
example : article21ResearchConsentRequirementsMet
    { approvedArticle21Facts with personUnderstandsNatureAndConsequencesAndObjects := true }
    .authorizedParentOrTutorForMinor true = false := rfl
example : article21ResearchConsentRequirementsMet
    { approvedArticle21Facts with expectedBenefit := .group false }
    .authorizedParentOrTutorForMinor true = false := rfl
example : Article21AdultAlternateConsentFacts.careConsenterEligible
    ⟨true, true, false, false, false, true⟩ = true := rfl
example : Article21AdultAlternateConsentFacts.careConsenterEligible
    ⟨false, false, true, true, true, true⟩ = true := rfl
example : Article21AdultAlternateConsentFacts.careConsenterEligible
    ⟨true, true, false, false, false, false⟩ = false := rfl

example : article22ResearchUseConsentEstablished true true true
    .qualifiedRequiredCareConsenterForDeceasedPerson = true := rfl
example : article22ResearchUseConsentEstablished true true true
    .authorizedConsenterForLivingPerson = false := rfl
example : Article23CourtConsultationFacts.requiredConsultationsComplete ⟨true, true, false, true⟩ =
    true := rfl
example : Article23CourtConsultationFacts.requiredConsultationsComplete ⟨true, true, false, false⟩ =
    false := rfl
example : article23CourtMustRespectRefusal true false = true := rfl
example : article23CourtMustRespectRefusal true true = false := rfl

example : article24ConsentFormComplies .nonrequiredCare .written = true := rfl
example : article24ConsentFormComplies .alienationOfBodyPart
    (.nonwrittenResearchConsent true) = false := rfl
example : article24ConsentFormComplies .researchPotentiallyInterferingWithIntegrity
    (.nonwrittenResearchConsent true) = true := rfl
example : article24MayWithdrawCoveredConsentVerballyAtAnyTime = true := rfl

example : article25AlienationPaymentAndRepetitionRuleMet true true true = false := rfl
example : article25AlienationPaymentAndRepetitionRuleMet true false true = true := rfl
example : Article25ResearchFinancialReturn.indemnityForLossAndInconvenienceOnly.permitted =
    true := rfl
example : Article25ResearchFinancialReturn.otherFinancialReward.permitted = false := rfl

end QuebecLaw.Persons
