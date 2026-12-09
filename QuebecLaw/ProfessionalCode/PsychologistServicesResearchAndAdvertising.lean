namespace QuebecLaw.ProfessionalCode.PsychologistServicesResearchAndAdvertising

def availabilityDutyMet (availableAndDiligent timelyResponseNotPossible notifiedOfAvailability
    delayCouldPrejudice referredAppropriately : Prop) : Prop :=
  availableAndDiligent ∧ (timelyResponseNotPossible → notifiedOfAvailability) ∧
    (delayCouldPrejudice → referredAppropriately)

def solicitationProhibited (persistentOrUnwarranted urgedProfessionalServices : Prop) : Prop :=
  persistentOrUnwarranted ∧ urgedProfessionalServices

def professionalActPermitted (warranted proportionate appropriate unnecessarilyDuplicated :
    Prop) : Prop :=
  warranted ∧ proportionate ∧ appropriate ∧ ¬unnecessarilyDuplicated

def assessmentDisclosureCompliant (identifiedReportRecipient explainedCopyRequest
    limitedToRelevantInformation unrelatedInformationKeptConfidential : Prop) : Prop :=
  identifiedReportRecipient ∧ explainedCopyRequest ∧ limitedToRelevantInformation ∧
    unrelatedInformationKeptConfidential

def testingStandardsMet (acceptedScientificAndProfessionalPrinciplesFollowed : Prop) : Prop :=
  acceptedScientificAndProfessionalPrinciplesFollowed

def interpretationDutyMet (recognizedLimits exercisedCaution consideredValidityFactors :
    Prop) : Prop :=
  recognizedLimits ∧ exercisedCaution ∧ consideredValidityFactors

def rawDataTransferProhibited (rawUnprocessedAssessmentOrConsultationData thirdParty
    thirdPartyIsPsychologist : Prop) : Prop :=
  rawUnprocessedAssessmentOrConsultationData ∧ thirdParty ∧ ¬thirdPartyIsPsychologist

def testProtocolProtected (necessaryValiditySafeguardsTaken : Prop) : Prop :=
  necessaryValiditySafeguardsTaken

def psychologicalReportCompliant (commentsLimitedToInterpretationAndRelevantConclusions : Prop) :
    Prop :=
  commentsLimitedToInterpretationAndRelevantConclusions

def feesCompliant (fairReasonableWarranted consideredRequiredFactors : Prop) : Prop :=
  fairReasonableWarranted ∧ consideredRequiredFactors

def feeExplanationDutyMet (explainedStatementAndPaymentTerms : Prop) : Prop :=
  explainedStatementAndPaymentTerms

def feeArrangementPermitted (writtenAgreement listedAdvanceOrInstallmentOrSupplement
    lawfulSubstantiveConditions : Prop) : Prop :=
  writtenAgreement ∧ listedAdvanceOrInstallmentOrSupplement ∧ lawfulSubstantiveConditions

def missedAppointmentFeePermitted (writtenAgreement predeterminedAgreedConditions : Prop)
    (charged lostFees : Nat) : Prop :=
  writtenAgreement ∧ predeterminedAgreedConditions ∧ charged ≤ lostFees

def falseServiceReceiptProhibited (issuedReceiptOrDocument falselyIndicatesServices : Prop) :
    Prop :=
  issuedReceiptOrDocument ∧ falselyIndicatesServices

def accountInterestPermitted (clientDulyNotified chargedAgreedOrLegalRate : Prop) : Prop :=
  clientDulyNotified ∧ chargedAgreedOrLegalRate

def feeRecoveryProceedingsPermitted (otherRecoveryMeansExhausted : Prop) : Prop :=
  otherRecoveryMeansExhausted

def publicStatementProhibited (concernsPsychology exaggeratedOrPurelySensational : Prop) :
    Prop :=
  concernsPsychology ∧ exaggeratedOrPurelySensational

def publicTechniqueInformationCompliant (informedPublicOnTechniques
    statedRestrictionsLimitsAndContraindications : Prop) : Prop :=
  informedPublicOnTechniques → statedRestrictionsLimitsAndContraindications

def discreditingStatementProhibited (publiclyDiscreditsDifferentAcceptedTechnique substantiated :
    Prop) : Prop :=
  publiclyDiscreditsDifferentAcceptedTechnique ∧ ¬substantiated

def publicConsultantInformationCompliant (actingAsConsultant informingPublic stressedRelativeValue :
    Prop) : Prop :=
  actingAsConsultant ∧ informingPublic → stressedRelativeValue

def professionalPromotionDutyMet (soughtDevelopmentAndCredibilityWithinCapabilities : Prop) :
    Prop :=
  soughtDevelopmentAndCredibilityWithinCapabilities

def interferenceWithOrderRepresentativeProhibited (representativePerformingStatutoryDuties
    intimidatesOrHinders : Prop) : Prop :=
  representativePerformingStatutoryDuties ∧ intimidatesOrHinders

def collaborationDutiesMet (reportedKnownIneligibleCandidate reportedKnownUnauthorizedTitleUse
    promptlyAnsweredCoveredRequests : Prop) : Prop :=
  reportedKnownIneligibleCandidate ∧ reportedKnownUnauthorizedTitleUse ∧ promptlyAnsweredCoveredRequests

def complainantContactProhibited (informedOfInquiryOrComplaint contactedInquiryRequester
    priorWrittenSyndicAuthorization : Prop) : Prop :=
  informedOfInquiryOrComplaint ∧ contactedInquiryRequester ∧ ¬priorWrittenSyndicAuthorization

def retaliationProhibited (intimidatesRetaliatesOrThreatens protectedReportOrParticipation : Prop) :
    Prop :=
  intimidatesRetaliatesOrThreatens ∧ protectedReportOrParticipation

def autonomyDutyMet (autonomyPreserved interferingPressureReportedWhenApplicable : Prop) : Prop :=
  autonomyPreserved ∧ interferingPressureReportedWhenApplicable

def misconductReportRequired (outsideConfidentialClientRelationship
    reasonableGroundsForQualifiedConcern : Prop) : Prop :=
  outsideConfidentialClientRelationship ∧ reasonableGroundsForQualifiedConcern

def practiceSourcedInformationDisclosurePermitted (explicitClientAuthorization : Prop) : Prop :=
  explicitClientAuthorization

def collegialDutiesMet (cooperated noAbuseBreachOrUnfairPractice : Prop) : Prop :=
  cooperated ∧ noAbuseBreachOrUnfairPractice

def orderCommitmentDutyMet (commitmentToListedBodyOrOfficer commitmentRespected : Prop) : Prop :=
  commitmentToListedBodyOrOfficer → commitmentRespected

def researchApprovalConditionMet (institutionalResearch qualifiedCommitteeApproved
    qualifiedCommitteeUnavailable generallyRecognizedStandardsEnsured : Prop) : Prop :=
  qualifiedCommitteeApproved ∨
    (¬institutionalResearch ∧ qualifiedCommitteeUnavailable ∧ generallyRecognizedStandardsEnsured)

def researchOversightDutiesMet (collaboratorsInformedAndDignityRespected
    knowinglyHidNegativeResults : Prop) : Prop :=
  collaboratorsInformedAndDignityRespected ∧ ¬knowinglyHidNegativeResults

def participantConsentCompliant (adequatelyInformed freeInformedWrittenConsentAtRequiredTimes
    toldConsentVerballyRevocable : Prop) : Prop :=
  adequatelyInformed ∧ freeInformedWrittenConsentAtRequiredTimes ∧ toldConsentVerballyRevocable

def participantCommunicationCompliant (honestAndOpen disclosureDelayedForMethodology
    promptlyDebriefedAtParticipationEnd : Prop) : Prop :=
  honestAndOpen ∧ (disclosureDelayedForMethodology → promptlyDebriefedAtParticipationEnd)

def mustRefuseDisproportionateResearch (risksAppearDisproportionateToComparisonBenefits :
    Prop) : Prop :=
  risksAppearDisproportionateToComparisonBenefits

def researchIndependenceCompliant (interestsAndConflictsDisclosed
    acceptedIndependenceCompromisingTermOrCompensation : Prop) : Prop :=
  interestsAndConflictsDisclosed ∧ ¬acceptedIndependenceCompromisingTermOrCompensation

def unrelatedProductAdvertisingProhibited (participatesAsPsychologist recommendsPurchaseOrUse
    outsidePsychology : Prop) : Prop :=
  participatesAsPsychologist ∧ recommendsPurchaseOrUse ∧ outsidePsychology

def commercialPsychologyProductClaimCompliant (claimDuringDistribution recognizedEvidence : Prop) :
    Prop :=
  claimDuringDistribution → recognizedEvidence

def specialSkillAdvertisingCompliant (claimsSpecialSkillOrQuality canSubstantiate : Prop) : Prop :=
  claimsSpecialSkillOrQuality → canSubstantiate

def advertisingRetentionCompliant (withinThreeYearsOfLastPublication copyRetained
    authorizedRequest copyProvided : Prop) : Prop :=
  (withinThreeYearsOfLastPublication → copyRetained) ∧ (authorizedRequest → copyProvided)

/-- §§79–81. The organization must preserve these requirements when using the symbol. -/
def orderSymbolAdvertisingCompliant (usesOrderSymbol conformsToOriginal
    suggestsAdvertisingFromOrder : Prop) : Prop :=
  usesOrderSymbol → conformsToOriginal ∧ ¬suggestsAdvertisingFromOrder

def organizationSymbolUsePermitted (linkedToPsychologistName allServicesProvidedByPsychologists
    mixedServices allApplicableProfessionalSymbolsUsed : Prop) : Prop :=
  linkedToPsychologistName ∨ allServicesProvidedByPsychologists ∨
    (mixedServices ∧ allApplicableProfessionalSymbolsUsed)

/-- §83 replaces Decision 83-02-18 and R.R.Q., 1981, c. C-26, r. 153. -/
def predecessorRulesReplaced (codeApplies : Prop) : Prop := codeApplies

end QuebecLaw.ProfessionalCode.PsychologistServicesResearchAndAdvertising
