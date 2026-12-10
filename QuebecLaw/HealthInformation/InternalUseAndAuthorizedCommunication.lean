namespace QuebecLaw.HealthInformation.InternalUseAndAuthorizedCommunication

def designationPermitted59 (eligibleUnderG103Section2 : Bool) : Bool :=
  eligibleUnderG103Section2

def governanceMeasuresSufficient60 (highestRecognizedStandards rules90And97Observed
    applicableAccessCentrePolicyInPlace : Bool) : Bool :=
  highestRecognizedStandards && rules90And97Observed && applicableAccessCentrePolicyInPlace

def annualReportSufficient61 (coversAuthorizationApplications ministerReceives commissionReceives
    ministerialFormAndContentMet : Bool) : Bool :=
  coversAuthorizationApplications && ministerReceives && commissionReceives &&
    ministerialFormAndContentMet

inductive InternalPurpose62 where
  | necessaryForCollectionPurpose
  | compatible (relevantAndDirectLink : Bool)
  | clearlyBenefitsPerson
  | necessaryToApplyActInQuebec
  | other

def internalUsePermitted62 (policyCategory : Bool) (purpose : InternalPurpose62) : Bool :=
  policyCategory && match purpose with
  | .compatible relevantAndDirectLink => relevantAndDirectLink
  | .other => false
  | _ => true

def internalUsePermitted63 (policyCategory providerOrResearcher purposeAuthorizedUnderChapterIV :
    Bool) : Bool :=
  policyCategory && providerOrResearcher && purposeAuthorizedUnderChapterIV

def fundraisingUsePermitted63_1 (eligibleHolder policyCategory nameOrContactInformation
    solicitingForEligibleInstitutionOrFoundation personRefused : Bool) : Bool :=
  eligibleHolder && policyCategory && nameOrContactInformation &&
    solicitingForEligibleInstitutionOrFoundation && !personRefused

def serviceOrganizationUsePermitted64 (listedHolder policyCategory necessaryToOrganizeOrEvaluate
    healthAndSocialServices : Bool) : Bool :=
  listedHolder && policyCategory && necessaryToOrganizeOrEvaluate && healthAndSocialServices

def automatedDecisionDutiesSatisfied65 (exclusivelyAutomated notifiedByDecisionNotice
    furtherInformationRequested informationReasonsParametersAndRectificationRightGiven
    opportunityToPresentObservationsToPersonAbleToReview : Bool) : Bool :=
  !exclusivelyAutomated ||
    (notifiedByDecisionNotice &&
      (!furtherInformationRequested || informationReasonsParametersAndRectificationRightGiven) &&
      opportunityToPresentObservationsToPersonAbleToReview)

def accessDeliverySufficient66 (free regularHoursOnSiteOrRemote copyAvailable : Bool) : Bool :=
  free && regularHoursOnSiteOrRemote && copyAvailable

def transcriptRequired66 (computerized requested : Bool) : Bool :=
  computerized && requested

def structuredFormatRequired66 (computerized collectedFromPerson createdOrInferred
    seriousPracticalDifficulties : Bool) : Bool :=
  computerized && collectedFromPerson && !createdOrInferred && !seriousPracticalDifficulties

def accommodationRequired66 (applicantWithDisability requested : Bool) : Bool :=
  applicantWithDisability && requested

inductive RectificationOutput67 where
  | copyOfModifiedOrAddedInformation
  | deletionAttestation
  deriving DecidableEq

def freeOutput67 (approved deletion : Bool) : Option RectificationOutput67 :=
  if approved then some (if deletion then .deletionAttestation else .copyOfModifiedOrAddedInformation)
  else none

def correctionCopyRequired67 (approved requested eligibleSourceOrPriorRecipient : Bool) : Bool :=
  approved && requested && eligibleSourceOrPriorRecipient

def refusalRecordRequired68 (rectificationDenied requested eligibleSourceOrPriorRecipient :
    Bool) : Bool :=
  rectificationDenied && requested && eligibleSourceOrPriorRecipient

def practitionerDisclosureRequired69 (holder practitionerHasChapterIVDivisionIAccess :
    Bool) : Bool :=
  holder && practitionerHasChapterIVDivisionIAccess

def practitionerRetentionPermitted69 (necessaryForServices necessaryForProfessionalObligations :
    Bool) : Bool :=
  necessaryForServices || necessaryForProfessionalObligations

def directResearchDisclosureRequired70 (holder researcher44 authorizedUnderSubdivision1 : Bool) :
    Bool :=
  holder && researcher44 && authorizedUnderSubdivision1

def centreResearchDisclosureRequired71 (holder researcher55 authorizedUnderSubdivision2 : Bool) :
    Bool :=
  holder && researcher55 && authorizedUnderSubdivision2

def centreDeliverySufficient71 (filesOrAnalysesProducedFromReceivedInformation
    centreDeterminedProtectiveMeans : Bool) : Bool :=
  filesOrAnalysesProducedFromReceivedInformation && centreDeterminedProtectiveMeans

def statutoryDisclosurePermitted72 (heldInformation necessaryToApplyActInQuebec
    communicationOrExaminationExpresslyProvidedByLaw : Bool) : Bool :=
  heldInformation && necessaryToApplyActInQuebec && communicationOrExaminationExpresslyProvidedByLaw

def ordinaryOutsideQuebecDisclosureConditions73 (section72Basis priorAssessment
    adequateProtection writtenAgreementReflectsAssessmentAndApplicableMitigation : Bool) : Bool :=
  section72Basis && priorAssessment && adequateProtection &&
    writtenAgreementReflectsAssessmentAndApplicableMitigation

def emergencyDisclosurePermitted74 (heldInformation reasonableCauseForSeriousRiskOfDeathOrInjury
    urgency threatensPersonOrIdentifiableGroup recipientExposedRepresentativeOrCapableOfAid
    necessaryInformation : Bool) : Bool :=
  heldInformation && reasonableCauseForSeriousRiskOfDeathOrInjury && urgency &&
    threatensPersonOrIdentifiableGroup && recipientExposedRepresentativeOrCapableOfAid &&
    necessaryInformation

def goodFaithProtection74 (communicationUnderSection bodyOrParticipantOnBehalf goodFaith :
    Bool) : Bool :=
  communicationUnderSection && bodyOrParticipantOnBehalf && goodFaith

def prosecutionDisclosurePermitted75 (heldInformation directorOrLegallyAssignedRecipient
    necessaryForProsecutionUnderApplicableQuebecLaw : Bool) : Bool :=
  heldInformation && directorOrLegallyAssignedRecipient &&
    necessaryForProsecutionUnderApplicableQuebecLaw

def policeDisclosurePermitted76 (heldInformation necessaryForAdaptedIntervention
    bodyRequestedAssistance mixedIntervention qualifyingCriminalCodeDisposition : Bool) : Bool :=
  heldInformation && necessaryForAdaptedIntervention &&
    (bodyRequestedAssistance || mixedIntervention || qualifyingCriminalCodeDisposition)

def mandateDisclosureConditions77 (heldInformation necessaryForMandateOrContract
    excludedHealthServicesContract written recipientIsBody requiredTermsIncluded : Bool) : Bool :=
  heldInformation && necessaryForMandateOrContract && !excludedHealthServicesContract &&
    written && (recipientIsBody || requiredTermsIncluded)

def outsideQuebecMandateConditions78 (priorAssessment adequateProtection
    agreementReflectsAssessmentAndApplicableMitigation : Bool) : Bool :=
  priorAssessment && adequateProtection && agreementReflectsAssessmentAndApplicableMitigation

def authorizationAuthority79 (delegatedDigitalDataManagerUnderG103 : Bool) : Bool :=
  delegatedDigitalDataManagerUnderG103

def requestMayBeMade80 (eligibleRequester necessaryForActWithoutExpressDisclosure
    necessaryForMissionFunctionsActivitiesOrProgram clearlyBenefitsPerson exceptionalCircumstances :
    Bool) : Bool :=
  eligibleRequester && (necessaryForActWithoutExpressDisclosure ||
    necessaryForMissionFunctionsActivitiesOrProgram || clearlyBenefitsPerson ||
    exceptionalCircumstances)

def requestSufficient81 (written toManager purposesAndSection80Basis measuresSpecified
    qualifyingPrivacyAssessmentReport automatedDecisionSystem
    algorithmicImpactAnalysisReport : Bool) : Bool :=
  written && toManager && purposesAndSection80Basis && measuresSpecified &&
    qualifyingPrivacyAssessmentReport && (!automatedDecisionSystem || algorithmicImpactAnalysisReport)

def authorizationConditions82 (requestUnder81 qualifyingSection80Basis unreasonableToRequireConsent
    publicInterestPurposesOutweighPrivacyImpact protectiveCompliantSecurity : Bool) : Bool :=
  requestUnder81 && qualifyingSection80Basis && unreasonableToRequireConsent &&
    publicInterestPurposesOutweighPrivacyImpact && protectiveCompliantSecurity

def directIdentificationRestrictionRequired82 (purposesAchievableWithoutDirectIdentification :
    Bool) : Bool :=
  purposesAchievableWithoutDirectIdentification

def foreignAssessmentRequired83 (outsideQuebec clearlyBenefitsPerson internationalCommitment
    qualifyingInternationalAgreement : Bool) : Bool :=
  outsideQuebec && !(clearlyBenefitsPerson || internationalCommitment ||
    qualifyingInternationalAgreement)

def ordinaryForeignAuthorizationConditions83 (qualifyingAssessment adequateProtection : Bool) :
    Bool :=
  qualifyingAssessment && adequateProtection

def authorizedDeliveryRequired84 (holder authorizedRecipient : Bool) : Bool :=
  holder && authorizedRecipient

def nonBodyAgreementSufficient84 (written prescribedClausesIncluded outsideQuebec
    reflectsAssessmentAndApplicableMitigation : Bool) : Bool :=
  written && prescribedClausesIncluded && (!outsideQuebec || reflectsAssessmentAndApplicableMitigation)

def thirdPartyNotificationRequired85 (thirdPersonRetainedForAuthorizedPurposes : Bool) : Bool :=
  thirdPersonRetainedForAuthorizedPurposes

def revocationPermitted86 (authorizationUnder82 managerHasReasonToBelieveUseNoncompliant
    managerHasReasonToBelieveSecurityOrTermsNoncompliant
    managerHasReasonToBelieveProtectionOtherwiseCompromised : Bool) : Bool :=
  authorizationUnder82 && (managerHasReasonToBelieveUseNoncompliant ||
    managerHasReasonToBelieveSecurityOrTermsNoncompliant ||
    managerHasReasonToBelieveProtectionOtherwiseCompromised)

end QuebecLaw.HealthInformation.InternalUseAndAuthorizedCommunication
