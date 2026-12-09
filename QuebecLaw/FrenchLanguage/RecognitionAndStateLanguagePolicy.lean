namespace QuebecLaw.FrenchLanguage

inductive RecognizedBodyWrittenContext where
  | documentsServicesOrTechnology
  | name
  | internalOrInterBodyCommunications
  | assemblyNoticeAgendaOrMinutes

/-- Section 26. Institutional written use of another language is alongside French. -/
def recognizedBodyMayUseBothLanguagesInWriting
    (_context : RecognizedBodyWrittenContext) (recognizedUnderSection29_1 : Bool) : Bool :=
  recognizedUnderSection29_1

def recognizedBodyMayUseOtherLanguageAloneOrally
    (recognizedUnderSection29_1 remainsAbleToComplyWithSection23 : Bool) : Bool :=
  recognizedUnderSection29_1 && remainsAbleToComplyWithSection23

def personsWithinRecognizedBodyMayChooseCommunicationLanguage
    (communicationBetweenPersonsWithinRecognizedBody : Bool) : Bool :=
  communicationBetweenPersonsWithinRecognizedBody

def recognizedBodyMustPrepareFrenchVersionOfInternalWriting
    (writtenBetweenPersonsWithinRecognizedBody requestedByPersonWhoMustConsultInDuties : Bool) :
    Bool :=
  writtenBetweenPersonsWithinRecognizedBody && requestedByPersonWhoMustConsultInDuties

inductive ClinicalRecordLanguage where
  | french
  | english
  | other

/-- Section 27. -/
def clinicalRecordDocumentLanguagePermitted
    (language : ClinicalRecordLanguage) (serviceRequiresFrenchOnly : Bool) : Bool :=
  match language with
  | .french => true
  | .english => !serviceRequiresFrenchOnly
  | .other => false

def serviceMustPromptlyProvideFrenchClinicalSummaryAtOwnExpense
    (authorizedPersonRequestedRecords : Bool) : Bool :=
  authorizedPersonRequestedRecords

def serviceMustPromptlyProvideFrenchClinicalDocumentAtOwnExpense
    (authorizedPersonRequestedRecords documentContainsEnglishInformation : Bool) : Bool :=
  authorizedPersonRequestedRecords && documentContainsEnglishInformation

/-- Section 28. An exception to sections 23 and 26 for pedagogical communication. -/
def recognizedSchoolMayUseLanguageOfInstructionAlone
    (recognizedSchool pedagogicalCommunication : Bool) : Bool :=
  recognizedSchool && pedagogicalCommunication

inductive OfficeRecognitionApplicant where
  | municipality (englishMotherTongueResidents totalResidents : Nat)
  | municipalBody (territorialAdministration allSupervisingMunicipalitiesRecognized : Bool)
  | healthAndSocialServicesInstitution (scheduleOne predominantClientLanguageOtherThanFrench :
      Bool)
  | other

/-- Section 29.1. The English-language centres and Littoral centre are recognized by statute. -/
def englishLanguageOrLittoralSchoolServiceCentreRecognized : Bool := true

def officeMustRecognizeUponRequest (applicant : OfficeRecognitionApplicant) (requested : Bool) :
    Bool :=
  requested && match applicant with
    | .municipality english total => decide (english ≤ total ∧ total < 2 * english)
    | .municipalBody administers allRecognized => administers && allRecognized
    | .healthAndSocialServicesInstitution listed majority => listed && majority
    | .other => false

def governmentMayWithdrawOfficeRecognitionOnRequest
    (bodyOrInstitutionRequested initialConditionNoLongerMet officeConsulted
      governmentConsidersAppropriate : Bool) : Bool :=
  bodyOrInstitutionRequested && initialConditionNoLongerMet && officeConsulted &&
    governmentConsidersAppropriate

def officeMustTransmitRecognitionWithdrawalRequestWithRecord (receivedQualifyingRequest : Bool) :
    Bool :=
  receivedQualifyingRequest

def governmentMustInformOfficeAndEntityOfRecognitionDecision (decisionMade : Bool) : Bool :=
  decisionMade

/-- Section 29.2. Expiry is measured from receipt, not sending of notice. -/
def officeMustSendMunicipalityRecognitionNotice
    (recognizedMunicipality qualifyingCensusShowsMajorityConditionNotMet : Bool) : Bool :=
  recognizedMunicipality && qualifyingCensusShowsMajorityConditionNotMet

def municipalRecognitionWithdrawnByLaw
    (noticeReceived oneHundredTwentyDayPeriodExpired timelyRetentionResolution : Bool) : Bool :=
  noticeReceived && oneHundredTwentyDayPeriodExpired && !timelyRetentionResolution

def municipalityMustPromptlyNotifyOfficeOfRetentionResolution (timelyRetentionResolution : Bool) :
    Bool :=
  timelyRetentionResolution

def municipalRecognitionNoticePublicationMeetsSection29_2
    (officePublished receivingMunicipalityPublished : Bool) : Bool :=
  officePublished && receivingMunicipalityPublished

/-- Section 29.3. -/
def officeMustNotifyRecognizedMunicipalBodyAndCopyMunicipality
    (recognitionWithdrawnUnderSection29_1Or29_2 recognizedBodyUnderMunicipality : Bool) :
    Bool :=
  recognitionWithdrawnUnderSection29_1Or29_2 && recognizedBodyUnderMunicipality

def municipalBodyRecognitionWithdrawnByLaw
    (bodyReceivedQualifyingNotice oneHundredTwentyDayPeriodExpired : Bool) : Bool :=
  bodyReceivedQualifyingNotice && oneHundredTwentyDayPeriodExpired

def municipalBodyNoticePublicationMeetsSection29_3
    (officePublished municipalityPublished bodyPublished : Bool) : Bool :=
  officePublished && municipalityPublished && bodyPublished

/-- Section 29.4. -/
def officeMustPublishRecognizedBodiesAndInstitutionsList : Bool := true

/-- Section 29.5. Partnerships are an example of means for promoting coordinated action. -/
def civilAdministrationPromotesFrenchInExternalActions
    (promotesAndValuesFrenchAbroadAndInCanada leadsWithFrancophoneAndAcadianCommunities
      promotesCommonActionForResourcesFrenchAndCommunityGrowth : Bool) : Bool :=
  promotesAndValuesFrenchAbroadAndInCanada && leadsWithFrancophoneAndAcadianCommunities &&
    promotesCommonActionForResourcesFrenchAndCommunityGrowth

/-- Section 29.6. Resident status refers to the General and Vocational Colleges Act.
    Proficiency is an institutional judgment at admission/enrolment. -/
def eligibleForQuebecResidentTuition
    (domiciledInCanada notQuebecResident qualifiedFrenchCollegeOrUniversity
      frenchProgramUnavailableInFrenchElsewhereInCanada sufficientFrenchAccordingToInstitution
      remedialActivityForAdmission : Bool) : Bool :=
  domiciledInCanada && notQuebecResident && qualifiedFrenchCollegeOrUniversity &&
    frenchProgramUnavailableInFrenchElsewhereInCanada && sufficientFrenchAccordingToInstitution &&
    !remedialActivityForAdmission

/-- Section 29.7. Lawful agreements are a means of supporting mobility. -/
def higherEducationMinisterMustSupportFrancophoneStudentMobilityAcrossCanada : Bool := true

/-- Section 29.8. -/
def higherEducationAnnualReportMeetsSection29_8
    (reportsNumberUsingTuitionRight describesMobilityMeasures consultedInstitutionsElsewhereInCanada
      reportsConsultationsOnEffects : Bool) : Bool :=
  reportsNumberUsingTuitionRight && describesMobilityMeasures &&
    consultedInstitutionsElsewhereInCanada && reportsConsultationsOnEffects

/-- Section 29.9. -/
def highestAdministrativeAuthorityMustTakeNecessaryComplianceMeasures : Bool := true

inductive StateLanguagePolicyEntity where
  | governmentDepartment
  | governmentBody
  | municipalBody
  | parliamentaryInstitution
  | other
  deriving DecidableEq

/-- Section 29.10. Schedule I classifications are supplied. Parliamentary institutions
    are subject to the Commissioner's special provisions. -/
def stateLanguagePolicyApplies (entity : StateLanguagePolicyEntity) : Bool := entity != .other

def stateLanguagePolicyPreparedApprovedAndPublished
    (ministerDevelopedAndSubmitted governmentApproved ministryPublished : Bool) : Bool :=
  ministerDevelopedAndSubmitted && governmentApproved && ministryPublished

structure StateLanguagePolicyContents where
  optionalOtherLanguageUseRules : Bool
  personnelObligationsAndRights : Bool
  controlOfFrenchQuality : Bool
  promotesFrenchExternally : Bool
  disseminatesPolicyToPersonnelSuppliersAndPublic : Bool
  frenchEnvironmentAndQuebecCulturalWorks : Bool
  annualReportingAndOtherApplicationInformation : Bool
  examplesOfPermittedOtherLanguageUse : Bool
  actsAndOmissionsThatMayPreventSection13_1Compliance : Bool

/-- Section 29.11. -/
def StateLanguagePolicyContents.coversEnumeratedSubjects (facts : StateLanguagePolicyContents) :
    Bool :=
  facts.optionalOtherLanguageUseRules && facts.personnelObligationsAndRights &&
    facts.controlOfFrenchQuality && facts.promotesFrenchExternally &&
    facts.disseminatesPolicyToPersonnelSuppliersAndPublic && facts.frenchEnvironmentAndQuebecCulturalWorks &&
    facts.annualReportingAndOtherApplicationInformation && facts.examplesOfPermittedOtherLanguageUse &&
    facts.actsAndOmissionsThatMayPreventSection13_1Compliance

/-- Section 29.12. -/
def stateLanguagePolicyDevelopmentConsidersRequiredFactors
    (commonFrenchForImmigrantIntegration recognizedBodyParticularities communicationExemplarity :
      Bool) : Bool :=
  commonFrenchForImmigrantIntegration && recognizedBodyParticularities && communicationExemplarity

/-- Section 29.13. This is a whole-year check. -/
def stateLanguagePolicyReviewIntervalMeetsLimit (years : Nat) : Bool := decide (years ≤ 10)

/-- Section 29.14. -/
def governmentLanguageComplianceMeasuresApply
    (entity : StateLanguagePolicyEntity) (governmentDesignated commissionerConsented : Bool) :
    Bool :=
  stateLanguagePolicyApplies entity && governmentDesignated &&
    (entity != .parliamentaryInstitution || commissionerConsented)

def omissionOfMandatoryLanguageMeasureDeemedNoncompliance
    (measureApplies measureImplemented : Bool) : Bool :=
  measureApplies && !measureImplemented

/-- Sections 29.15–29.16. Applicable measures relate to section 22.4. -/
def stateLanguageDirectiveMeetsContentRequirements
    (specifiesAllowedOtherLanguageSituations setsOutApplicableSection22_4Measures : Bool) : Bool :=
  specifiesAllowedOtherLanguageSituations && setsOutApplicableSection22_4Measures

def stateLanguageDirectiveReviewIntervalMeetsLimit (years : Nat) : Bool := decide (years ≤ 5)

inductive NetworkLanguageDirectiveMaker where
  | educationMinistry
  | santeQuebec

def networkDirectiveCoversSchools (maker : NetworkLanguageDirectiveMaker) : Bool :=
  match maker with
  | .educationMinistry => true
  | .santeQuebec => false

def networkDirectiveCoversHealthAndSocialServices (maker : NetworkLanguageDirectiveMaker) :
    Bool :=
  match maker with
  | .educationMinistry => false
  | .santeQuebec => true

inductive LanguageDirectiveRoute where
  | submitToMinisterForApproval
  | sendToMinisterAndPublish
  | submitToCommissioner
  | outsideSpecifiedRoute
  deriving DecidableEq

/-- Sections 29.17 and 29.19. Network directives follow the ministerial approval route. -/
def stateLanguageDirectiveRoute
    (entity : StateLanguagePolicyEntity) (networkDirective : Bool) : LanguageDirectiveRoute :=
  if networkDirective then .submitToMinisterForApproval else match entity with
  | .governmentBody | .governmentDepartment => .submitToMinisterForApproval
  | .municipalBody => .sendToMinisterAndPublish
  | .parliamentaryInstitution => .submitToCommissioner
  | .other => .outsideSpecifiedRoute

def appropriateLanguageAuthorityMayApproveDirective (considersCompliantWithSection29_15 : Bool) :
    Bool :=
  considersCompliantWithSection29_15

inductive SubstituteLanguageDirectiveDuty where
  | mayMake
  | mustMakeImmediately
  | noTrigger
  deriving DecidableEq

/-- Sections 29.18–29.19. Apply to the Minister or, with necessary changes, the Commissioner. -/
def substituteLanguageDirectiveDuty
    (entityMissedSpecifiedDeadline section29_20Paragraph2Applies : Bool) :
    SubstituteLanguageDirectiveDuty :=
  if section29_20Paragraph2Applies then .mustMakeImmediately
  else if entityMissedSpecifiedDeadline then .mayMake else .noTrigger

def ministerialDirectiveSameEffectAsEntityDirective : Bool := true

def ministryMustPublishDirectiveAndSendCopyToCommissioner (approvedOrMadeByMinister : Bool) :
    Bool :=
  approvedOrMadeByMinister

def commissionerMustPublishDirective (approvedOrMadeByCommissioner : Bool) : Bool :=
  approvedOrMadeByCommissioner

/-- Section 29.20. The agency or designated network authority has not made its directive,
    nor has the competent Minister or Commissioner substituted one. -/
def noStateLanguageDirectiveYetUnderSection29_20Paragraph2
    (agencyOrNetworkDirectiveMade substituteDirectiveMade : Bool) : Bool :=
  !agencyOrNetworkDirectiveMade && !substituteDirectiveMade

def section22_3FourthParagraphDoesNotPreventOtherLanguage
    (caseAllowedBySection22_3FirstParagraph agencyOrNetworkDirectiveMade
      substituteDirectiveMade : Bool) : Bool :=
  caseAllowedBySection22_3FirstParagraph &&
    (substituteDirectiveMade ||
      noStateLanguageDirectiveYetUnderSection29_20Paragraph2 agencyOrNetworkDirectiveMade
        substituteDirectiveMade)

/-- Section 29.21. -/
def stateLanguageDirectiveAnnualReportingRequired
    (agencyCoveredBySection29_15 requiredToFileAnnualReport : Bool) : Bool :=
  agencyCoveredBySection29_15 && requiredToFileAnnualReport

/-- Section 29.22. Verification may be on initiative or after complaint. -/
def ministerMayOrderMunicipalLanguageDirectiveAmendments
    (directiveFoundNoncompliant priorIntentionNoticeGiven : Bool)
    (daysAllowedForObservations : Nat) : Bool :=
  directiveFoundNoncompliant && priorIntentionNoticeGiven && decide (15 ≤ daysAllowedForObservations)

/-- Section 29.23. -/
def ministerialExemplarityRegulationApplies
    (reasonableMeasureWithinDivisionOne respectsSection29_14Measures parliamentaryInstitution
      commissionerConsented : Bool) : Bool :=
  reasonableMeasureWithinDivisionOne && respectsSection29_14Measures &&
    (!parliamentaryInstitution || commissionerConsented)

/-- Section 29.24. -/
def recognizedBodyMayDepartFromExemplarityWithoutSubdivisionCompliance
    (recognizedUnderSection29_1 usingRecognitionPermittedOtherLanguageInAccordanceWithAct :
      Bool) : Bool :=
  recognizedUnderSection29_1 && usingRecognitionPermittedOtherLanguageInAccordanceWithAct

def languageExemplaritySection13_1AppliesToRecognizedSchool : Bool := false

end QuebecLaw.FrenchLanguage
