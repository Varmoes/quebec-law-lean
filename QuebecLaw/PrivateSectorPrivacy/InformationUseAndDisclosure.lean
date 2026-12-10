/-! Partial P-39.1 model of use, disclosure and retention of personal information. -/
namespace QuebecLaw.PrivateSectorPrivacy.InformationUseAndDisclosure

/-- Section 10. -/
def safeguardsCompliant (necessaryForProtection reasonableGivenSensitivityPurposesQuantityDistributionAndMedium : Prop) :
    Prop :=
  necessaryForProtection ∧ reasonableGivenSensitivityPurposesQuantityDistributionAndMedium

/-- Section 11. Retention is measured from the decision that used the information. -/
def decisionInformationCompliant (usedInDecision currentAndAccurate retainedAtLeastOneYear : Prop) :
    Prop :=
  usedInDecision → currentAndAccurate ∧ retainedAtLeastOneYear

def consentAllowsSensitiveAction (effectiveConsent sensitive express : Prop) : Prop :=
  effectiveConsent ∧ (sensitive → express)

inductive AdditionalUse where
  | consistentPurpose (directRelevantConnection commercialOrPhilanthropicProspection : Prop)
  | clearBenefit
  | necessaryFraudPreventionDetectionOrSecurityAssessmentImprovement
  | necessaryForRequestedProductOrService
  | necessaryResearchStudyOrStatistics (deIdentified : Prop)
  | other

def AdditionalUse.allowedWithoutConsent : AdditionalUse → Prop
  | .consistentPurpose connection prospection => connection ∧ ¬ prospection
  | .necessaryResearchStudyOrStatistics deIdentified => deIdentified
  | .other => False
  | _ => True

/-- Section 12. -/
def enterpriseUseAllowed (originalPurpose effectiveConsent sensitive express : Prop)
    (additionalUse : AdditionalUse) : Prop :=
  originalPurpose ∨ consentAllowsSensitiveAction effectiveConsent sensitive express ∨
    additionalUse.allowedWithoutConsent

def deIdentified (stillDirectlyIdentifies : Prop) : Prop := ¬ stillDirectlyIdentifies

def deIdentifiedUseSafeguardsCompliant (usesDeIdentifiedData reasonableRiskReduction : Prop) :
    Prop :=
  usesDeIdentifiedData → reasonableRiskReduction

/-- Section 12.1. -/
def automatedDecisionProcessCompliant
    (exclusivelyAutomated timelyAutomationNotice informationRequested
      inputsReasonsMainFactorsParametersAndCorrectionRightExplained
      opportunityToPresentObservationsToCapableReviewer : Prop) : Prop :=
  exclusivelyAutomated →
    timelyAutomationNotice ∧
    (informationRequested → inputsReasonsMainFactorsParametersAndCorrectionRightExplained) ∧
    opportunityToPresentObservationsToCapableReviewer

/-- Section 13. -/
def thirdPartyDisclosureAllowed (authorizedByAct effectiveConsent sensitive express : Prop) :
    Prop :=
  authorizedByAct ∨ consentAllowsSensitiveAction effectiveConsent sensitive express

inductive ConsentGiver where
  | subject | parentalAuthority | tutor | other

def ConsentGiver.authorized (minorAge : Option Nat) : ConsentGiver → Prop
  | .subject => match minorAge with
    | none => True
    | some age => 14 ≤ age
  | .parentalAuthority | .tutor => minorAge.isSome = true
  | .other => False

structure ConsentContext where
  clearFreeInformedSpecific : Prop
  requestEachPurposeInClearSimpleLanguage : Prop
  written : Prop
  separateFromOtherInformation : Prop
  assistanceRequested : Prop
  assistanceProvided : Prop
  withinNecessaryDuration : Prop

/-- Section 14. -/
def consentValid (facts : ConsentContext) (minorAge : Option Nat) (giver : ConsentGiver) :
    Prop :=
  facts.clearFreeInformedSpecific ∧ facts.requestEachPurposeInClearSimpleLanguage ∧
    (facts.written → facts.separateFromOtherInformation) ∧
    (facts.assistanceRequested → facts.assistanceProvided) ∧
    facts.withinNecessaryDuration ∧ giver.authorized minorAge

/-- Section 15. The subject may give consent to the collector rather than the source. -/
def collectorMayReceiveConsent (collectsFromThirdPerson consentGivenBySubject : Prop) :
    Prop :=
  collectsFromThirdPerson ∧ consentGivenBySubject

/-- Section 16. -/
def holderMayReferRequestToEnterprise
    (holdsOnEnterpriseBehalf subjectRequestsAccessOrRectification : Prop) : Prop :=
  holdsOnEnterpriseBehalf ∧ subjectRequestsAccessOrRectification

def requestAgainstInformationAgentPreserved (otherwiseAvailable : Prop) : Prop :=
  otherwiseAvailable

structure CrossBorderAssessment where
  assessedBeforeTransfer : Prop
  consideredSensitivityPurposesSafeguardsAndReceivingStateLaw : Prop
  establishesAdequateProtection : Prop
  writtenAgreementReflectsAssessmentAndMitigations : Prop

/-- Section 17. Entrusted external processing is within the ordinary gate. -/
def crossBorderProcessingCompliant (outsideQuebecCommunicationOrEntrustment
    emergencyCommunicationUnder18Paragraph7 : Prop) (facts : CrossBorderAssessment) : Prop :=
  (outsideQuebecCommunicationOrEntrustment ∧ ¬ emergencyCommunicationUnder18Paragraph7) →
    facts.assessedBeforeTransfer ∧ facts.consideredSensitivityPurposesSafeguardsAndReceivingStateLaw ∧
    facts.establishesAdequateProtection ∧ facts.writtenAgreementReflectsAssessmentAndMitigations

inductive Section18Ground where
  | attorney | prosecution | crimeAuthority | statuteOrCollectiveAgreement
  | publicBodyProgram | powerToCompel | urgentLifeHealthSafety
  | sections18Point1Through18Point4 | researchOrProfessionalAuthorization
  | authorizedDebtCollector | enterpriseClaimRecovery | repealed10

def Section18Ground.available : Section18Ground → Prop
  | .repealed10 => False
  | _ => True

/-- Section 18. The specific factual test depends on the particular ground. -/
def section18DisclosureAllowed (ground : Section18Ground) (specificConditions : Prop) :
    Prop :=
  ground.available ∧ specificConditions

def section18EntryRequired : Section18Ground → Prop
  | .powerToCompel | .urgentLifeHealthSafety | .sections18Point1Through18Point4
  | .researchOrProfessionalAuthorization | .authorizedDebtCollector | .enterpriseClaimRecovery => True
  | _ => False

def section18RecipientRedisclosureAllowed (ground : Section18Ground)
    (necessaryInDutiesForOriginalPurpose : Prop) : Prop :=
  (ground = .attorney ∨ ground = .authorizedDebtCollector ∨ ground = .enterpriseClaimRecovery) ∧
    necessaryInDutiesForOriginalPurpose

def inquiryDisclosureAllowed
    (approvedAgencyOrEnterpriseToEnterprise reasonableSuspicionForEnterpriseOnlyRoute
      enterpriseOnlyRoute necessaryInquiryForCrimeOrOffence : Prop) : Prop :=
  approvedAgencyOrEnterpriseToEnterprise ∧ necessaryInquiryForCrimeOrOffence ∧
    (enterpriseOnlyRoute → reasonableSuspicionForEnterpriseOnlyRoute)

/-- Section 18.1. The risk and necessity determinations concern disclosure only. -/
def emergencyProtectionDisclosureAllowed
    (reasonableGroundsOfSeriousRiskToPersonOrIdentifiableGroup urgentThreat
      recipientAtRiskRepresentativeOrAbleToHelp necessaryInformationOnly : Prop) : Prop :=
  reasonableGroundsOfSeriousRiskToPersonOrIdentifiableGroup ∧ urgentThreat ∧
    recipientAtRiskRepresentativeOrAbleToHelp ∧ necessaryInformationOnly

def emergencyDisclosureEntryRequired (madeUnderSection18Point1 : Prop) : Prop :=
  madeUnderSection18Point1

def emergencyDisclosureProceedingBarApplies
    (disclosedOrParticipatedUnderSection18Point1 actedInGoodFaith : Prop) : Prop :=
  disclosedOrParticipatedUnderSection18Point1 ∧ actedInGoodFaith

/-- Section 18.2. General legacy disclosure route and separate health safeguard. -/
def legacyAgeDisclosureAllowed (documentYears yearsSinceDeath : Nat)
    (healthInformation : Prop) : Prop :=
  (100 < documentYears ∨ 30 < yearsSinceDeath) ∧ (healthInformation → 100 ≤ documentYears)

def archiveTransferDisclosureAllowed (qualifyingArchivalEnterprise archiveTransferOrDeposit : Prop) :
    Prop :=
  qualifyingArchivalEnterprise ∧ archiveTransferOrDeposit

def archiveResearchExceptionAllowed
    (research documentsNotStructuredForIdentifierLookup informationNotRetrievableByIdentifier
      confidentialityMaintainedUntilOrdinaryDisclosureAllowed : Prop) : Prop :=
  research ∧ documentsNotStructuredForIdentifierLookup ∧ informationNotRetrievableByIdentifier ∧
    confidentialityMaintainedUntilOrdinaryDisclosureAllowed

/-- Section 18.3. -/
def mandateDisclosureCompliant
    (necessaryForEntrustedMandateOrService writtenMandate publicBodyOrProfessionalOrderMember
      contractLimitsUseRetentionAndProvidesConfidentiality
      violationReportingAndVerificationSafeguards : Prop) : Prop :=
  necessaryForEntrustedMandateOrService ∧ writtenMandate ∧
    (¬ publicBodyOrProfessionalOrderMember →
      contractLimitsUseRetentionAndProvidesConfidentiality ∧
      violationReportingAndVerificationSafeguards)

/-- Section 18.4. -/
def transactionDisclosureAllowed
    (necessaryForQualifyingTransaction disclosedToOtherParty priorAgreementLimitsUseAndRedisclosure
      agreementProtectsConfidentialityAndRequiresDestruction : Prop) : Prop :=
  necessaryForQualifyingTransaction ∧ disclosedToOtherParty ∧ priorAgreementLimitsUseAndRedisclosure ∧
    agreementProtectsConfidentialityAndRequiresDestruction

def postTransactionContinuedProcessingCompliant (transactionConcluded wishesToContinueUseOrDisclose
    continuedProcessingUnderAct reasonableTimeNoticeToSubject : Prop) : Prop :=
  transactionConcluded ∧ wishesToContinueUseOrDisclose →
    continuedProcessingUnderAct ∧ reasonableTimeNoticeToSubject

/-- Section 19. The specified types of enterprise and reports are prerequisites. -/
def creditReportInformationDutiesCompliant
    (qualifyingEnterpriseConsultsCoveredReport gaveAccessAndRectificationDirections
      subjectRequestsUsedReport suppliedUsedReportContent
      requestedReasonForAdverseTerms informedOfReportBasedReason : Prop) : Prop :=
  qualifyingEnterpriseConsultsCoveredReport →
    gaveAccessAndRectificationDirections ∧ (subjectRequestsUsedReport → suppliedUsedReportContent) ∧
    (requestedReasonForAdverseTerms → informedOfReportBasedReason)

/-- Section 19.1. -/
def creditAlertVerificationCompliant (coveredAgentAlert
    reasonableVerificationOfSubjectRepresentativeOrParentalAuthorityBeforeContract : Prop) :
    Prop :=
  coveredAgentAlert → reasonableVerificationOfSubjectRepresentativeOrParentalAuthorityBeforeContract

/-- Section 20. -/
def internalAccessWithoutConsentAllowed (authorizedEmployeeOrAgent neededForDuties : Prop) :
    Prop :=
  authorizedEmployeeOrAgent ∧ neededForDuties

structure ResearchAssessment where
  identifyingFormNecessary : Prop
  consentUnreasonableToObtain : Prop
  publicInterestOutweighsPrivacyImpact : Prop
  useEnsuresConfidentiality : Prop
  dataLimitedToNecessity : Prop

/-- Section 21. -/
def researchDisclosureAssessmentSatisfied (studyResearchOrStatistics : Prop)
    (assessment : ResearchAssessment) : Prop :=
  studyResearchOrStatistics ∧ assessment.identifyingFormNecessary ∧
    assessment.consentUnreasonableToObtain ∧ assessment.publicInterestOutweighsPrivacyImpact ∧
    assessment.useEnsuresConfidentiality ∧ assessment.dataLimitedToNecessity

/-- Section 21.0.1. Optional documents are required where applicable. -/
def researchRequestCompliant (written detailedActivities groundsForFiveCriteria
    otherRecipientsDisclosed applicableTechnologyDescriptionAndEthicsDecision : Prop) : Prop :=
  written ∧ detailedActivities ∧ groundsForFiveCriteria ∧ otherRecipientsDisclosed ∧
    applicableTechnologyDescriptionAndEthicsDecision

structure ResearchAgreement where
  signedConfidentialityAndNeedToKnow : Prop
  approvedPurposesOnly : Prop
  noUndisclosedMatching : Prop
  noIdentifyingDistribution : Prop
  contactInformationSpecified : Prop
  safeguardsAndRetention : Prop
  destructionNotice : Prop
  promptNonComplianceOrConfidentialityIncidentNotice : Prop

/-- Section 21.0.2. Delay is measured from receipt by the Commission. -/
def researchAgreementEffective (agreementEnteredAndSentToCommission : Prop)
    (daysSinceReceipt : Nat) (terms : ResearchAgreement) : Prop :=
  agreementEnteredAndSentToCommission ∧ 30 ≤ daysSinceReceipt ∧
    terms.signedConfidentialityAndNeedToKnow ∧ terms.approvedPurposesOnly ∧
    terms.noUndisclosedMatching ∧ terms.noIdentifyingDistribution ∧
    terms.contactInformationSpecified ∧ terms.safeguardsAndRetention ∧
    terms.destructionNotice ∧ terms.promptNonComplianceOrConfidentialityIncidentNotice

/-- Section 21.1. The substantive inputs are reasonable grounds assessed by the Commission. -/
def professionalDataAuthorizationMayIssue
    (writtenRequest consultedProfessionalOrders professionalSecrecyAndPrivacyProtected
      periodicNoticeAndOpportunityToRefuse confidentialitySafeguards : Prop) : Prop :=
  writtenRequest ∧ consultedProfessionalOrders ∧ professionalSecrecyAndPrivacyProtected ∧
    periodicNoticeAndOpportunityToRefuse ∧ confidentialitySafeguards

def professionalDataRedisclosureAllowed
    (combinedFormHidesSpecificAct periodicOpportunityToRefuse recipientPurposeUndertaking : Prop) :
    Prop :=
  combinedFormHidesSpecificAct ∧ periodicOpportunityToRefuse ∧ recipientPurposeUndertaking

def professionalAuthorizationMayBeSuspendedOrRevoked (reasonableGroundsOfNonCompliance : Prop) :
    Prop :=
  reasonableGroundsOfNonCompliance

def professionalDataAppealAvailable (interested questionOfLawOrJurisdiction : Prop) : Prop :=
  interested ∧ questionOfLawOrJurisdiction

/-- Section 22. -/
def prospectingUseCompliant
    (usedForCommercialOrPhilanthropicProspecting identifiedEnterprise informedOfWithdrawalRight
      consentWithdrawn useCeased : Prop) : Prop :=
  (usedForCommercialOrPhilanthropicProspecting → identifiedEnterprise ∧ informedOfWithdrawalRight) ∧
    (consentWithdrawn → useCeased)

/-- Section 23. -/
def dispositionAfterPurposeCompliant
    (purposesAchieved statutoryPreservationStillRequiresRetention destroyed
      irreversiblyNonIdentifyingUnderBestPracticesAndRegulation seriousLegitimateReuse : Prop) : Prop :=
  (purposesAchieved ∧ ¬ statutoryPreservationStillRequiresRetention) →
    destroyed ∨ (irreversiblyNonIdentifyingUnderBestPracticesAndRegulation ∧ seriousLegitimateReuse)

end QuebecLaw.PrivateSectorPrivacy.InformationUseAndDisclosure
