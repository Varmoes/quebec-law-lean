namespace QuebecLaw.PrivateSectorPrivacy.ScopeAndCollection

/-- Section 1. Ordinary enterprise information, incorporated professional and electoral routes, and journalistic, historical or genealogical public-information exclusion. Divisions II–III carveouts modeled below. -/
def enterpriseInformationInScope
    (handledInCourseOfEnterprise professionalOrderAndCodeApplies politicalActorAndElectionActApplies legitimatePublicInformationMaterial : Prop) : Prop :=
  (handledInCourseOfEnterprise ∨ professionalOrderAndCodeApplies ∨ politicalActorAndElectionActApplies) ∧ ¬ legitimatePublicInformationMaterial

/-- Section 1.1. Deemed file for Civil Code arts. 35–40 rights. -/
def civilCodeFileDeemedEstablished
    (collectsPersonalInformationOfAnother seriousLegitimateReason : Prop) : Prop :=
  collectsPersonalInformationOfAnother ∧ seriousLegitimateReason

/-- Section 2. Direct or indirect identifiability of a natural person. -/
def personalInformation
    (relatesToNaturalPerson directlyIdentifies indirectlyIdentifies : Prop) : Prop :=
  relatesToNaturalPerson ∧ (directlyIdentifies ∨ indirectlyIdentifies)

/-- Section 3. Public body/holdings exclusion and paired R-22.1 information and holder test. -/
def publicSectorOrHealthExclusion
    (publicBody informationHeldForPublicBody regulatedHealthInformation regulatedHealthBodyOrHolderForIt : Prop) : Prop :=
  publicBody ∨ informationHeldForPublicBody ∨ (regulatedHealthInformation ∧ regulatedHealthBodyOrHolderForIt)

/-- Section 3.1. Highest-authority compliance responsibility and written delegation route; publication channel modeled below. -/
def privacyOfficerDesignationCompliant
    (highestAuthorityEnsuresCompliance highestAuthorityExercisesFunction writtenDelegationForDelegatedFunctions titleAndContactMadeAvailableByRequiredMeans : Prop) : Prop :=
  highestAuthorityEnsuresCompliance ∧ (highestAuthorityExercisesFunction ∨ writtenDelegationForDelegatedFunctions) ∧ titleAndContactMadeAvailableByRequiredMeans

/-- Section 3.2. Governance framework, proportionality, approval and public transparency. -/
def governanceCompliant
    (establishedAndImplemented retentionAndDestruction rolesAcrossLifecycle complaintProcess proportionate privacyOfficerApproved clearDetailedInformationAvailable : Prop) : Prop :=
  establishedAndImplemented ∧ retentionAndDestruction ∧ rolesAcrossLifecycle ∧ complaintProcess ∧ proportionate ∧ privacyOfficerApproved ∧ clearDetailedInformationAvailable

/-- Section 3.3. Privacy assessment, outset consultation and structured commonly used format for covered projects. -/
def projectImpactAssessmentCompliant
    (coveredProject involvingPersonalInformation proportionalAssessment consultedPrivacyOfficerFromOutset formatSupportsStatutoryPortability : Prop) : Prop :=
  (coveredProject ∧ involvingPersonalInformation) → proportionalAssessment ∧ consultedPrivacyOfficerFromOutset ∧ formatSupportsStatutoryPortability

/-- Section 3.4. Privacy officer may suggest project safeguards at any stage. -/
def privacyOfficerMaySuggestMeasures
    (coveredProject privacyOfficerActing : Prop) : Prop :=
  coveredProject ∧ privacyOfficerActing

/-- Section 3.5. Incident mitigation and serious-risk notices; investigation delay limited to affected-person notice. Risk-reduction disclosure and recording modeled below. -/
def incidentResponseCompliant
    (reasonToBelieveHeldInformationIncident reasonableMitigationAndPrevention seriousRisk commissionPromptlyNotified affectedPersonsNotified notificationCouldHamperQualifyingInvestigation : Prop) : Prop :=
  (reasonToBelieveHeldInformationIncident → reasonableMitigationAndPrevention) ∧ (seriousRisk → commissionPromptlyNotified ∧ (¬ notificationCouldHamperQualifyingInvestigation → affectedPersonsNotified))

/-- Section 3.6. Four confidentiality incident classes. -/
def confidentialityIncident
    (unauthorizedAccess unauthorizedUse unauthorizedCommunication lossOrOtherProtectionBreach : Prop) : Prop :=
  unauthorizedAccess ∨ unauthorizedUse ∨ unauthorizedCommunication ∨ lossOrOtherProtectionBreach

/-- Section 3.7. Injury assessment includes sensitivity, consequences, injurious-use likelihood and officer consultation. -/
def injuryRiskAssessmentCompliant
    (sensitivityConsidered consequencesConsidered misuseLikelihoodConsidered privacyOfficerConsulted : Prop) : Prop :=
  sensitivityConsidered ∧ consequencesConsidered ∧ misuseLikelihoodConsidered ∧ privacyOfficerConsulted

/-- Section 3.8. Keep incident register and send copy to Commission on request. -/
def incidentRegisterCompliant
    (registerKept commissionRequested copySent : Prop) : Prop :=
  registerKept ∧ (commissionRequested → copySent)

/-- Section 4. Set purposes before collecting for a serious and legitimate reason. -/
def priorPurposeDeterminationCompliant
    (enterpriseCollectsForSeriousLegitimateReason purposesDeterminedBeforeCollection : Prop) : Prop :=
  enterpriseCollectsForSeriousLegitimateReason → purposesDeterminedBeforeCollection

/-- Section 4.1. Direct collection from under 14 prohibited absent parent/tutor consent or clear benefit. -/
def directMinorCollectionBar
    (collectedFromMinor parentOrTutorConsent clearlyForMinorsBenefit : Prop) (ageYears : Nat) : Prop :=
  collectedFromMinor ∧ ageYears < 14 ∧ ¬ parentOrTutorConsent ∧ ¬ clearlyForMinorsBenefit

/-- Section 5. Collect only what is necessary for predefined purposes, by lawful means. -/
def collectionCompliant
    (necessaryForPredeterminedPurposes lawfulMeans : Prop) : Prop :=
  necessaryForPredeterminedPurposes ∧ lawfulMeans

/-- Section 6. Direct collection baseline and consent, statutory authority, or qualified third-party alternatives. -/
def sourcePermitted
    (fromSubject consentToThirdParty lawAuthorizesThirdParty seriousLegitimateReason inSubjectsInterest cannotCollectInDueTime thirdPartyNeededForAccuracy : Prop) : Prop :=
  fromSubject ∨ consentToThirdParty ∨ lawAuthorizesThirdParty ∨ (seriousLegitimateReason ∧ ((inSubjectsInterest ∧ cannotCollectInDueTime) ∨ thirdPartyNeededForAccuracy))

/-- Section 7. Identify enterprise source on request except qualifying inquiry files. -/
def sourceDisclosureRequired
    (collectedFromEnterprise subjectRequestsSource crimeOrStatutoryOffenceInquiryFile : Prop) : Prop :=
  collectedFromEnterprise ∧ subjectRequestsSource ∧ ¬ crimeOrStatutoryOffenceInquiryFile

/-- Section 8. Clear disclosures at collection and on request, plus additional disclosure upon request. -/
def directCollectionNoticeCompliant
    (collectedFromSubject clearSimpleLanguage timelyBasicAndApplicableDisclosures requestForFurtherInformation additionalInformationProvided : Prop) : Prop :=
  collectedFromSubject → clearSimpleLanguage ∧ timelyBasicAndApplicableDisclosures ∧ (requestForFurtherInformation → additionalInformationProvided)

/-- Section 8.1. Prior notice of use of identifying, locating or profiling technology and means to activate functions. -/
def technologyNoticeCompliant
    (fromSubjectViaIdentifyingLocatingOrProfilingTechnology priorNotice includesUseAndActivationMeans : Prop) : Prop :=
  fromSubjectViaIdentifyingLocatingOrProfilingTechnology → priorNotice ∧ includesUseAndActivationMeans

/-- Section 8.2. Clear disseminated privacy policy and website posting if applicable, plus equivalent amendment notice. -/
def technologicalCollectionPolicyCompliant
    (technologicalCollection clearSimple appropriatelyDisseminated enterpriseHasWebsite websitePublication amendmentNoticeMeetsSameDuties : Prop) : Prop :=
  technologicalCollection → clearSimple ∧ appropriatelyDisseminated ∧ (enterpriseHasWebsite → websitePublication) ∧ amendmentNoticeMeetsSameDuties

/-- Section 8.3. Consent to use and communication for stated purpose when private information provided under §8. -/
def disclosedPurposeConsent
    (providedUnderSection8 usedOrCommunicatedForDisclosedPurpose : Prop) : Prop :=
  providedUnderSection8 ∧ usedOrCommunicatedForDisclosedPurpose

/-- Section 8.4. Bars second agent request after a freeze notice for same transaction or increase. -/
def repeatCreditAgentRequestBar
    (receivedQualifyingFreezeNotice requestsSameInformationFromAnotherAgent sameContractOrSameCreditIncrease : Prop) : Prop :=
  receivedQualifyingFreezeNotice ∧ requestsSameInformationFromAnotherAgent ∧ sameContractOrSameCreditIncrease

/-- Section 9. Prohibits denial on nondisclosure alone subject to three exceptions; doubt defeats asserted necessity. -/
def refusalForNondisclosureBar
    (refusalForNondisclosureOnGoodsServicesOrEmploymentRequest necessaryForContract noDoubtAboutNecessity authorizedByLaw reasonableGroundsRequestUnlawful : Prop) : Prop :=
  refusalForNondisclosureOnGoodsServicesOrEmploymentRequest ∧ ¬ ((necessaryForContract ∧ noDoubtAboutNecessity) ∨ authorizedByLaw ∨ reasonableGroundsRequestUnlawful)

/-- Section 9.1. Highest confidentiality by default without user action for qualifying settings, except browser cookies. -/
def highestPrivacyDefaultRequired
    (collectsWhileOfferingPublicTechnologicalProductOrService hasPrivacySettings browserCookieSettings : Prop) : Prop :=
  collectsWhileOfferingPublicTechnologicalProductOrService ∧ hasPrivacySettings ∧ ¬ browserCookieSettings

/-- Section 1. The public and enterprise-role information exceptions concern Divisions II–III. -/
def divisionTwoOrThreeExclusion (legallyPublic informationAboutEnterpriseRole : Prop) : Prop :=
  legallyPublic ∨ informationAboutEnterpriseRole

/-- Sections 3.1–3.2. Publication is on the website if the enterprise has one. -/
def informationAvailableByRequiredMeans (hasWebsite postedOnWebsite otherAppropriateMeans : Prop) :
    Prop :=
  (hasWebsite ∧ postedOnWebsite) ∨ (¬ hasWebsite ∧ otherAppropriateMeans)

/-- Section 3.5. Consent-independent disclosure must be necessary to reduce serious risk. -/
def incidentRiskReductionDisclosureAvailable (seriousRisk recipientCouldReduceRisk
    onlyNecessaryInformation : Prop) : Prop :=
  seriousRisk ∧ recipientCouldReduceRisk ∧ onlyNecessaryInformation

def incidentRiskReductionDisclosureRecorded (madeSuchDisclosure privacyOfficerRecorded : Prop) :
    Prop :=
  madeSuchDisclosure → privacyOfficerRecorded

end QuebecLaw.PrivateSectorPrivacy.ScopeAndCollection
