namespace QuebecLaw.Family

def article541_26_crossBorderRequirements
    (personGivingBirthDomiciledOutsideQuebec generalConditionsMet subdivisionConditionsMet : Prop) :
    Prop :=
  personGivingBirthDomiciledOutsideQuebec → generalConditionsMet ∧ subdivisionConditionsMet

def article541_27_priorApplicationDuty (submittedToMinisterBeforeProcessStarts : Prop) : Prop :=
  submittedToMinisterBeforeProcessStarts

def article541_27_priorAuthorizationRequirements
    (attestationProvided chosenStateDesignated otherLegalAndRegulatoryConditionsMet : Prop) : Prop :=
  attestationProvided ∧ chosenStateDesignated ∧ otherLegalAndRegulatoryConditionsMet

def article541_27_registrarNoticeDuty
    (applicationReceived registrarNotified : Prop) : Prop :=
  applicationReceived → registrarNotified

def article541_28_applicantEligibility
    (allApplicantsDomiciledInQuebecAtLeastOneYearBeforeApplication
      personGivingBirthDomiciledOutsideCanada atLeastOneApplicantCitizen
      atLeastOneApplicantPermanentResident statutoryConditionWhenNoCitizenMet
      otherRegulatoryConditionsMet : Prop) : Prop :=
  allApplicantsDomiciledInQuebecAtLeastOneYearBeforeApplication ∧
  (personGivingBirthDomiciledOutsideCanada →
    (atLeastOneApplicantCitizen ∨ atLeastOneApplicantPermanentResident) ∧
      (¬ atLeastOneApplicantCitizen → statutoryConditionWhenNoCitizenMet)) ∧
  otherRegulatoryConditionsMet

def article541_29_informationMeetingRequirements (Applicant : Type)
    (attended receivedSignedAttestation : Applicant → Prop)
    (qualifiedPsychosocialAndEthicalProfessional memberOfDesignatedOrder
      compliesWithMeetingStandards : Prop) : Prop :=
  qualifiedPsychosocialAndEthicalProfessional ∧ memberOfDesignatedOrder ∧
  compliesWithMeetingStandards ∧ ∀ applicant, attended applicant ∧ receivedSignedAttestation applicant

inductive CrossBorderFiliationConsentForm where
  | written | judicialDeclarationInChildFiliationProceeding | other

def article541_30_consentFormalities (expressConsent givenInFrench
    quebecAuthenticatedTranslationAccompanies : Prop) : CrossBorderFiliationConsentForm → Prop
  | .written | .judicialDeclarationInChildFiliationProceeding =>
    expressConsent ∧ (¬ givenInFrench → quebecAuthenticatedTranslationAccompanies)
  | .other => False

def article541_31_projectLocationRequirement (birthPersonsDomicileInDesignatedState : Prop) :
    Prop :=
  birthPersonsDomicileInDesignatedState

def article541_31_designationPrerequisites
    (rulesAndPracticesRespectPublicOrder safeguardChildInterestSafetyAndIntegrity
      safeguardParticipantsSafetyAndIntegrity justiceAndHealthMinistersRecommend
      relevantInternationalOrIntergovernmentalMinisterRecommends : Prop) : Prop :=
  rulesAndPracticesRespectPublicOrder ∧ safeguardChildInterestSafetyAndIntegrity ∧
    safeguardParticipantsSafetyAndIntegrity ∧ justiceAndHealthMinistersRecommend ∧
    relevantInternationalOrIntergovernmentalMinisterRecommends

def article541_32_agreementSubmissionRequirements
    (priorAuthorizationObtained submittedToMinisterBeforeSignature profileInformationIncluded
      regulatoryDocumentsIncluded regulatorySubmissionTermsMet : Prop) : Prop :=
  priorAuthorizationObtained ∧ submittedToMinisterBeforeSignature ∧ profileInformationIncluded ∧
    regulatoryDocumentsIncluded ∧ regulatorySubmissionTermsMet

def article541_32_ministerIssuesAuthorizationToProceed
    (ministerConsidersAgreementCompliant authorizationIssued : Prop) : Prop :=
  ministerConsidersAgreementCompliant → authorizationIssued

def article541_32_signedCopyFilingRequirements
    (signedCopyFiledWithMinister necessaryDocumentsFiled : Prop) : Prop :=
  signedCopyFiledWithMinister ∧ necessaryDocumentsFiled

def article541_32_modificationRequirement (agreementModified ministerAuthorized : Prop) : Prop :=
  agreementModified → ministerAuthorized

def article541_33_birthNotificationDuty (birthFromAuthorizedProject ministerNotified : Prop) :
    Prop :=
  birthFromAuthorizedProject → ministerNotified

def article541_33_reviewRequirements (projectAsWholeReviewed designatedStateOfBirthVerified : Prop) :
    Prop :=
  projectAsWholeReviewed ∧ designatedStateOfBirthVerified

def article541_33_certificateOutcomeRequirements
    (ministerFindsImplementationCompliant issuedCertificate notifiedRefusal suppliedReasons : Prop) :
    Prop :=
  (ministerFindsImplementationCompliant → issuedCertificate) ∧
    (¬ ministerFindsImplementationCompliant → notifiedRefusal ∧ suppliedReasons)

inductive ForeignFiliationRecord where
  | birthActOfCompetentAuthority | decisionEstablishingFiliation

inductive ForeignFiliationEstablishedFor where
  | soleApplicant | bothApplicantSpouses | oneOfTwoApplicantSpouses

def article541_34_quebecRecognitionRequired (_record : ForeignFiliationRecord)
    (_filiation : ForeignFiliationEstablishedFor) : Prop := True

def article541_34_attachedStatusClaimRequired
    (filiation : ForeignFiliationEstablishedFor) (otherSpouseClaimAttached : Prop) : Prop :=
  match filiation with
  | .oneOfTwoApplicantSpouses => otherSpouseClaimAttached
  | _ => True

def article541_35_applicantsDutyAfterNotice
    (receivedCertificateOrRefusal promptlyUndertookRecognitionSteps : Prop) : Prop :=
  receivedCertificateOrRefusal → promptlyUndertookRecognitionSteps

inductive SubstituteRecognitionMeasure where
  | undertake | complete | endSteps

def article541_35_youthProtectionDirectorMayAct
    (ministerRequests stepsNotStartedOrCompletedWithinReasonableTime : Prop)
    (_measure : SubstituteRecognitionMeasure) : Prop :=
  ministerRequests ∧ stepsNotStartedOrCompletedWithinReasonableTime

def article541_36_filiationConsentEstablished
    (validConsentAfterBirthToExclusiveFiliation deathBeforeExpressingWill
      incapacityBeforeExpressingWillAfterBirth : Prop) : Prop :=
  validConsentAfterBirthToExclusiveFiliation ∨ deathBeforeExpressingWill ∨
    incapacityBeforeExpressingWillAfterBirth

def article541_36_projectLawReviewSatisfied
    (applicableQuebecRulesCompliedWith applicableOriginStateRulesCompliedWith
      filiationConsentEstablished : Prop) : Prop :=
  applicableQuebecRulesCompliedWith ∧ applicableOriginStateRulesCompliedWith ∧
    filiationConsentEstablished

def article541_36_hearingRequiredWithoutCertificate (certificateIssued partiesAndMinisterHeard :
    Prop) : Prop :=
  ¬ certificateIssued → partiesAndMinisterHeard

def article541_36_refusalRequired (certificateIssued courtFindsGeneralConditionsUnmet : Prop) :
    Prop :=
  ¬ certificateIssued ∧ courtFindsGeneralConditionsUnmet

/-- Addresses only the discretionary exception for absent or partial ministerial steps. -/
def article541_36_exceptionForIncompleteMinisterialSteps
    (ministerialStepsAbsentOrPartial seriousReasons childInterestDemandsRecognition : Prop) : Prop :=
  ministerialStepsAbsentOrPartial ∧ seriousReasons ∧ childInterestDemandsRecognition

def article541_37_recognitionEffectiveDate (foreignFiliationEffectiveDate : Nat) : Nat :=
  foreignFiliationEffectiveDate

def article541_37_recognitionEffects {Effect : Type} (recognizedForeignEffects quebecRecordEffects :
    Effect → Prop) : Prop :=
  ∀ effect, recognizedForeignEffects effect ↔ quebecRecordEffects effect

end QuebecLaw.Family
