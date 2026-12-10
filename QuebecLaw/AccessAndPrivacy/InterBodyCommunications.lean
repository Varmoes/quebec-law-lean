namespace QuebecLaw.AccessAndPrivacy.InterBodyCommunications

/-- Section 61. Consent-independent personal information release from one police force to another. -/
def policeInterForceReleaseAvailable
    (senderPoliceForce recipientOtherPoliceForce : Prop) : Prop :=
  senderPoliceForce ∧ recipientOtherPoliceForce

/-- Section 61.1. Information from event report or related document may be shared with designated body when needed for initial intervention with suspect. -/
def spousalViolenceReferralAvailable
    (policeForce qualifyingIntervention suspectedSpousalViolence eventReportOrRelatedDocument justiceMinisterDesignatedBody necessaryForInitialIntervention : Prop) : Prop :=
  policeForce ∧ qualifyingIntervention ∧ suspectedSpousalViolence ∧ eventReportOrRelatedDocument ∧ justiceMinisterDesignatedBody ∧ necessaryForInitialIntervention

/-- Section 61.2. Consent-independent disclosure to victim of release conditions necessary for safety, including in writing. -/
def victimSafetyReleaseConditionsDisclosure
    (policeForce arrestedForOffence releasedPendingAppearance recipientVictim conditionsNecessaryForSafety : Prop) : Prop :=
  policeForce ∧ arrestedForOffence ∧ releasedPendingAppearance ∧ recipientVictim ∧ conditionsNecessaryForSafety

/-- Section 62. Internal need-to-know and qualifying statutory recipient category. -/
def internalAccessWithoutConsent
    (qualifiedRecipientWithinBody necessaryToDischargeDuties listedUnderSection76Or81 : Prop) : Prop :=
  qualifiedRecipientWithinBody ∧ necessaryToDischargeDuties ∧ listedUnderSection76Or81

/-- Section 63.1. Necessary and reasonable safeguards across collection, use, release, retention and destruction. -/
def securityMeasuresCompliant
    (protectsCoveredInformationAcrossLifecycle necessary reasonableGivenStatutoryFactors : Prop) : Prop :=
  protectsCoveredInformationAcrossLifecycle ∧ necessary ∧ reasonableGivenStatutoryFactors

/-- Section 63.2. Prescribed protection measures apply subject to institutional exclusions. -/
def prescribedMeasuresDutyMet
    (excludedConstitutionalOffice prescribedMeasuresImplemented : Prop) : Prop :=
  ¬ excludedConstitutionalOffice → prescribedMeasuresImplemented

/-- Section 63.3. Website publication, committee approval, governance contents and survey safeguards. -/
def governanceRulesCompliant
    (websitePublication committeeApproval lifecycleRoles complaintProcess trainingDescription surveyMeasures surveyNecessityAndEthicsAssessed : Prop) : Prop :=
  websitePublication ∧ committeeApproval ∧ lifecycleRoles ∧ complaintProcess ∧ trainingDescription ∧ surveyMeasures ∧ surveyNecessityAndEthicsAssessed

/-- Section 63.4. Clear published and disseminated privacy policy and equivalent notice for amendments where applicable. -/
def technologicalCollectionPolicyCompliant
    (usesTechnology collectsPersonalInformation policyClearSimplePublishedAndDistributed amendmentNoticeClearPublishedAndDistributed : Prop) : Prop :=
  (usesTechnology ∧ collectsPersonalInformation) → policyClearSimplePublishedAndDistributed ∧ amendmentNoticeClearPublishedAndDistributed

/-- Section 63.5. Assessment, committee consultation from outset, and portable format obligation for covered projects. -/
def projectImpactAssessmentCompliant
    (coveredSystemProject involvesPersonalInformation assessedProportionately committeeConsultedAtOutset structuredCommonFormatForComputerizedDataCollectedFromPerson : Prop) : Prop :=
  (coveredSystemProject ∧ involvesPersonalInformation) → assessedProportionately ∧ committeeConsultedAtOutset ∧ structuredCommonFormatForComputerizedDataCollectedFromPerson

/-- Section 63.6. Committee may suggest safeguards at any phase of covered project. -/
def committeeMaySuggestMeasures
    (coveredSection63Point5Project committeeActing : Prop) : Prop :=
  coveredSection63Point5Project ∧ committeeActing

/-- Section 63.7. Highest default confidentiality for covered settings except browser cookies. -/
def privacyDefaultDutyMet
    (collectsPersonalInformationInPublicProductOrService hasPrivacySettings browserCookieSetting highestConfidentialityByDefaultWithoutIntervention : Prop) : Prop :=
  (collectsPersonalInformationInPublicProductOrService ∧ hasPrivacySettings ∧ ¬ browserCookieSetting) → highestConfidentialityByDefaultWithoutIntervention

/-- Section 63.8. Reasonable prevention and mitigation, serious-risk notices and affected-person investigation delay exception. Separate risk-reduction disclosure and recording rules below. -/
def incidentResponseCompliant
    (reasonToBelieveHeldInformationIncident reasonableMitigationAndPrevention seriousInjuryRisk promptlyNotifiedCommission informedAffectedPersons noticeCouldHamperQualifyingInvestigation : Prop) : Prop :=
  (reasonToBelieveHeldInformationIncident → reasonableMitigationAndPrevention) ∧ (seriousInjuryRisk → promptlyNotifiedCommission ∧ (¬ noticeCouldHamperQualifyingInvestigation → informedAffectedPersons))

/-- Section 63.9. Four statutory confidentiality incident categories. -/
def confidentialityIncident
    (unauthorizedAccess unauthorizedUse unauthorizedDisclosure lossOrOtherProtectionBreach : Prop) : Prop :=
  unauthorizedAccess ∨ unauthorizedUse ∨ unauthorizedDisclosure ∨ lossOrOtherProtectionBreach

/-- Section 63.10. Risk factors and consultation of privacy officer. -/
def riskAssessmentCompliant
    (consideredSensitivity consideredConsequences consideredLikelihoodOfInjuriousUse privacyOfficerConsulted : Prop) : Prop :=
  consideredSensitivity ∧ consideredConsequences ∧ consideredLikelihoodOfInjuriousUse ∧ privacyOfficerConsulted

/-- Section 63.11. Maintain incident register and transmit copy to Commission on request. -/
def incidentRegisterDutyMet
    (registerKept commissionRequestedCopy copySent : Prop) : Prop :=
  registerKept ∧ (commissionRequestedCopy → copySent)

/-- Section 64. Cooperative collection requires necessity, proper cooperation, assessment and written agreement effective 30 days after receipt. -/
def cooperativeCollectionAllowed
    (necessaryForOtherBodyDutyPowersOrProgram serviceCooperationOrCommonMission priorImpactAssessment writtenAgreementSent completeAgreementTerms : Prop) (daysSinceCommissionReceipt : Nat) : Prop :=
  necessaryForOtherBodyDutyPowersOrProgram ∧ serviceCooperationOrCommonMission ∧ priorImpactAssessment ∧ writtenAgreementSent ∧ completeAgreementTerms ∧ 30 ≤ daysSinceCommissionReceipt

/-- Section 64.1. Under-14 direct collection requires parent/tutor consent unless clearly for minor’s benefit. -/
def minorDirectCollectionBar
    (collectedFromMinor parentalAuthorityOrTutorConsented clearlyForMinorsBenefit : Prop) (ageYears : Nat) : Prop :=
  collectedFromMinor ∧ ageYears < 14 ∧ ¬ parentalAuthorityOrTutorConsented ∧ ¬ clearlyForMinorsBenefit

/-- Section 65. Direct and third-party collection notices, on-request information and judicial or designated law-enforcement exclusion. -/
def collectionNoticeDutyMet
    (qualifyingJudicialInquiryOrInvestigationOrReport collectedFromPerson requiredBasicAndApplicableInformation subsequentRequest extraRequestedInformation collectedFromThirdParty requiredThirdPartyInformation : Prop) : Prop :=
  ¬ qualifyingJudicialInquiryOrInvestigationOrReport → ((collectedFromPerson → requiredBasicAndApplicableInformation ∧ (subsequentRequest → extraRequestedInformation)) ∧ (collectedFromThirdParty → requiredThirdPartyInformation))

/-- Section 65.0.1. Prior disclosure of identifying, locating or profiling technology and how to activate relevant functions. -/
def technologyCollectionNoticeCompliant
    (directCollectionWithIdentifyLocateOrProfileTechnology noticeBeforeCollection explainsUse explainsMeansToActivate : Prop) : Prop :=
  directCollectionWithIdentifyLocateOrProfileTechnology → noticeBeforeCollection ∧ explainsUse ∧ explainsMeansToActivate

/-- Section 65.0.2. Consent follows compliant provision of information, limited to stated collection purposes. -/
def collectingPurposeConsent
    (informationProvidedInAccordanceWith65 useOrReleaseForDisclosedPurpose : Prop) : Prop :=
  informationProvidedInAccordanceWith65 ∧ useOrReleaseForDisclosedPurpose

/-- Section 65.1. Permitted original, consented and enumerated nonconsensual uses, with express sensitive consent and de-identified research/statistics. -/
def internalUseAllowed
    (originalPurpose consentGiven sensitive expressConsent directRelevantConnection clearlyForPersonsBenefit necessaryToApplyQuebecAct necessaryForStudyResearchOrStatistics deidentified : Prop) : Prop :=
  originalPurpose ∨ (consentGiven ∧ (sensitive → expressConsent)) ∨ directRelevantConnection ∨ clearlyForPersonsBenefit ∨ necessaryToApplyQuebecAct ∨ (necessaryForStudyResearchOrStatistics ∧ deidentified)

/-- Section 65.2. Timely automated-decision notice, on-request explanations and correction rights, and opportunity for observations before staff who can review. -/
def automatedDecisionDutyMet
    (exclusivelyAutomatedProcessing noticeByTimeOfDecision disclosureRequested disclosedInformationReasonsMainFactorsParametersAndCorrectionRight opportunityForObservationsToQualifiedReviewer : Prop) : Prop :=
  exclusivelyAutomatedProcessing → noticeByTimeOfDecision ∧ (disclosureRequested → disclosedInformationReasonsMainFactorsParametersAndCorrectionRight) ∧ opportunityForObservationsToQualifiedReviewer

/-- Section 66. Limited identity release without consent to collect existing information after prior Commission notice. -/
def identityReleaseForCollectionAvailable
    (publicBody identityInformationOnly collectionOfAlreadyAssembledPersonalInformation personOrPrivateBody priorCommissionNotice : Prop) : Prop :=
  publicBody ∧ identityInformationOnly ∧ collectionOfAlreadyAssembledPersonalInformation ∧ personOrPrivateBody ∧ priorCommissionNotice

/-- Section 63.8. Consent-independent disclosure is limited by risk-reduction necessity. -/
def seriousIncidentDisclosureAvailable (seriousInjuryRisk recipientCouldReduceRisk
    onlyNecessaryInformation : Prop) : Prop :=
  seriousInjuryRisk ∧ recipientCouldReduceRisk ∧ onlyNecessaryInformation

def incidentDisclosureRecorded (releasedToRiskReductionRecipient privacyOfficerRecorded : Prop) :
    Prop :=
  releasedToRiskReductionRecipient → privacyOfficerRecorded

/-- Section 64. Ordinary collection requires necessity for the body's powers or program. -/
def selfCollectionAllowed (necessaryForBodysRightsPowersOrManagedProgram : Prop) : Prop :=
  necessaryForBodysRightsPowersOrManagedProgram

/-- Section 65.1. Record alternative-purpose uses under subparagraphs 1 to 3. -/
def alternativeUseRecordDutyMet (usedUnderCompatibilityBenefitOrQuebecAct
    privacyOfficerRecordedInSection67Point3Register : Prop) : Prop :=
  usedUnderCompatibilityBenefitOrQuebecAct → privacyOfficerRecordedInSection67Point3Register

def deidentifiedUseSafeguardMet (usesDeidentifiedInformation reasonableReidentificationLimits :
    Prop) : Prop :=
  usesDeidentifiedInformation → reasonableReidentificationLimits

end QuebecLaw.AccessAndPrivacy.InterBodyCommunications
