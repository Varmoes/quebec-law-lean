namespace QuebecLaw.CreditAssessment.ComplaintRegulationHandling

/-- Sections 1 and 4. The institution and intermediary constructors require prior legal
classification. The credit assessment constructor requires verified designation. -/
inductive RegulatedActor where
  | authorizedInsurer | financialServicesCooperative | authorizedDepositInstitution
  | authorizedTrustCompany | registeredFirm | registeredIndependentPartnership
  | registeredIndependentRepresentative | registeredDerivativesDealerOrAdviser
  | registeredSecuritiesDealerOrAdviser | designatedCreditAssessmentAgent

def policyEnablingAct : RegulatedActor → String
  | .authorizedInsurer => "A-32.1"
  | .financialServicesCooperative => "C-67.3"
  | .authorizedDepositInstitution => "I-13.2.2"
  | .authorizedTrustCompany => "S-29.02"
  | .registeredFirm | .registeredIndependentPartnership | .registeredIndependentRepresentative =>
      "D-9.2"
  | .registeredDerivativesDealerOrAdviser => "I-14.01"
  | .registeredSecuritiesDealerOrAdviser => "V-1.1"
  | .designatedCreditAssessmentAgent => "A-8.2"

/-- Section 2 excludes financial institutions and designated credit agents from chapter II. -/
def chapterTwoApplies : RegulatedActor → Bool
  | .registeredFirm | .registeredIndependentPartnership | .registeredIndependentRepresentative
  | .registeredDerivativesDealerOrAdviser | .registeredSecuritiesDealerOrAdviser => true
  | _ => false

/-- Section 3 takes the legal relationship and subject matter as classified inputs. -/
inductive CommunicationKind where
  | ordinary | productOrServiceInformation | privacyAccessOrRectification | insuranceClaim
  | arithmeticOrClericalCorrection | feedback

def isComplaint (kind : CommunicationKind) (qualifiedDissatisfaction finalResponseExpected
    additionalRemedialMeasuresRequired : Prop) : Prop :=
  match kind with
  | .ordinary => qualifiedDissatisfaction ∧ finalResponseExpected
  | .arithmeticOrClericalCorrection => additionalRemedialMeasuresRequired
  | _ => False

structure IntermediaryPolicy where
  receiptAssignmentAnalysisAndResponseOrOffer : Prop
  objectiveAndComplainantInterestsConsidered : Prop
  simpleAndFree : Prop
  implementedDisseminatedAndFollowed : Prop
  authorizedCompetentComplaintLead : Prop
  timelyAssistanceAndStatus : Prop
  competentAssignmentUnderFunctionalSupervision : Prop
  simplifiedRouteCompetentAlternativeAssignment : Prop
  essentialInformationAlwaysAccessible : Prop
  periodicLeadershipReportingOnVolumeCausesOutcomesAndProblems : Prop
  overviewCommonCausesAndResolutionMeasures : Prop

/-- Sections 5–10, as applied to a financial intermediary under section 2. -/
def policyMeetsRequirements (p : IntermediaryPolicy) : Prop :=
  p.receiptAssignmentAnalysisAndResponseOrOffer ∧
  p.objectiveAndComplainantInterestsConsidered ∧ p.simpleAndFree ∧
  p.implementedDisseminatedAndFollowed ∧ p.authorizedCompetentComplaintLead ∧
  p.timelyAssistanceAndStatus ∧ p.competentAssignmentUnderFunctionalSupervision ∧
  p.simplifiedRouteCompetentAlternativeAssignment ∧ p.essentialInformationAlwaysAccessible ∧
  p.periodicLeadershipReportingOnVolumeCausesOutcomesAndProblems ∧
  p.overviewCommonCausesAndResolutionMeasures

/-- Section 11 covers informational documents and staff interactions. -/
def communicationStandards (clearLegiblePreciseNonMisleading
    essentialElementsHighlightedWithoutConfusion staffUsesClearSimpleLanguage : Prop) : Prop :=
  clearLegiblePreciseNonMisleading ∧ essentialElementsHighlightedWithoutConfusion ∧
  staffUsesClearSimpleLanguage

def intakeAssistance (measuresToUnderstand assistanceRequired assistanceProvided : Prop) : Prop :=
  measuresToUnderstand ∧ (assistanceRequired → assistanceProvided)

def otherClientsRemediation (possibleEffectsIdentified necessaryMeasuresTaken : Prop) : Prop :=
  possibleEffectsIdentified → necessaryMeasuresTaken

/-- Section 14 general route. Elapsed days are measured from receipt. -/
def finalResponseTimely (elapsedDays : Nat) (writtenPromptly extensionJustified : Prop) : Prop :=
  writtenPromptly ∧ (elapsedDays ≤ 60 ∨ (extensionJustified ∧ elapsedDays ≤ 90))

def generalHandlingCompliant (diligent fileDocumented registerRecordedAndUpdated
    compliantAcknowledgment timelyFinalResponse : Prop) : Prop :=
  diligent ∧ fileDocumented ∧ registerRecordedAndUpdated ∧ compliantAcknowledgment ∧
    timelyFinalResponse

/-- Section 15 measures agreement performance from acceptance of the offer. -/
def sufficientOfferTime (reasonableTime timeToObtainAdviceIfDesired : Prop) : Prop :=
  reasonableTime ∧ timeToObtainAdviceIfDesired

def agreementTimely (elapsedDays : Nat) (agreedDeadline : Option Nat)
    (complainantInterestsJustify : Prop) : Prop :=
  match agreedDeadline with
  | none => elapsedDays ≤ 30
  | some days =>
      (complainantInterestsJustify ∧ elapsedDays ≤ days) ∨
      (¬ complainantInterestsJustify ∧ elapsedDays ≤ 30)

def furtherExchangesRequired (finalResponseOrSimplifiedInformation stepsStillNeeded : Prop) :
    Prop :=
  finalResponseOrSimplifiedInformation ∧ stepsStillNeeded

def multiEntityNoticeCompliant (multipleEntitiesIdentified extentExplained rightExplained
    holdsContactInformation providedContactInformation : Prop) : Prop :=
  multipleEntitiesIdentified →
    extentExplained ∧ rightExplained ∧ (holdsContactInformation → providedContactInformation)

structure ComplaintFile where
  complaint : Prop
  acknowledgmentCopy : Prop
  analysisMaterials : Prop
  applicableSections15To17Communications : Prop
  applicableSection23Notice : Prop
  applicableSection28Notice : Prop
  finalResponseCopy : Prop
  exchangesOrSummaries : Prop
  currentPreciseAndUnderstandable : Prop

def fileMeetsRequirements (f : ComplaintFile) : Prop :=
  f.complaint ∧ f.acknowledgmentCopy ∧ f.analysisMaterials ∧
    f.applicableSections15To17Communications ∧ f.applicableSection23Notice ∧
    f.applicableSection28Notice ∧ f.finalResponseCopy ∧ f.exchangesOrSummaries ∧
    f.currentPreciseAndUnderstandable

/-- Section 19 matches the period applicable to information concerning the complainant. -/
def fileRetentionPeriodMatches (filePeriod complainantInformationPeriod : Nat) : Prop :=
  filePeriod = complainantInformationPeriod

end QuebecLaw.CreditAssessment.ComplaintRegulationHandling
