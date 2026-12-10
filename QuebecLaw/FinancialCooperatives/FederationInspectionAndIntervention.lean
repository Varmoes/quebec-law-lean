namespace QuebecLaw.FinancialCooperatives.FederationInspectionAndIntervention

/-- Section 387. Appointment on ethics board recommendation for a five-year term. -/
def inspectionHeadAppointment
    (directorBoardAppoints ethicsBoardRecommends : Prop) (termYears : Nat) : Prop :=
  directorBoardAppoints ∧ ethicsBoardRecommends ∧ termYears = 5

/-- Section 388. Director-only commission of at least three with no chief-manager majority. -/
def commissionComposition
    (members chiefManagers : Nat) (allAreDirectors : Prop) : Prop :=
  allAreDirectors ∧ 3 ≤ members ∧ 2 * chiefManagers ≤ members

/-- Section 389. Listed matters require commission review before director board approval. -/
def priorCommissionReviewRequired
    (section424Statements section426Report section158AuditorReport federationBylawMatter governmentPrescribedMatter : Prop) : Prop :=
  section424Statements ∨ section426Report ∨ section158AuditorReport ∨ federationBylawMatter ∨ governmentPrescribedMatter

/-- Section 390. Annual activity report to AMF within four months, with membership and mandate information. -/
def annualCommissionReportCompliant
    (monthsFromBalanceSheet : Nat) (sentToAuthority coversActivitiesThroughBalanceSheet includesMembership includesMembershipChanges includesMandateTerms : Prop) : Prop :=
  monthsFromBalanceSheet ≤ 4 ∧ sentToAuthority ∧ coversActivitiesThroughBalanceSheet ∧ includesMembership ∧ includesMembershipChanges ∧ includesMandateTerms

/-- Section 391. Appropriate periodic inspection interval capped at three years, including activities on a credit union’s behalf. -/
def inspectionIntervalCompliant
    (yearsBetweenInspections : Nat) (appropriateInterval : Prop) : Prop :=
  appropriateInterval ∧ yearsBetweenInspections ≤ 3

/-- Section 392. Evaluation and legal and regulatory compliance objectives. -/
def periodicInspectionObjectives
    (evaluatesPoliciesPracticesAndControls checksApplicableLegalAndInstructionCompliance : Prop) : Prop :=
  evaluatesPoliciesPracticesAndControls ∧ checksApplicableLegalAndInstructionCompliance

/-- Section 393. Mandatory inspection at request of credit union’s supervision board. -/
def requestedInspectionRequired
    (requestByCreditUnionOwnSupervisionBoard : Prop) : Prop :=
  requestByCreditUnionOwnSupervisionBoard

/-- Section 394. Discretionary whole or partial inspection of listed targets. -/
def discretionaryInspectionAllowed
    (inspectionHeadConsidersAdvisable creditUnion associationOfCreditUnions controlledPartnershipOrLegalPerson : Prop) : Prop :=
  inspectionHeadConsidersAdvisable ∧ (creditUnion ∨ associationOfCreditUnions ∨ controlledPartnershipOrLegalPerson)

/-- Section 395. Examinations and investigations assess management and standards compliance. -/
def examinationObjectives
    (assessesCreditUnionManagement checksApplicableStandards : Prop) : Prop :=
  assessesCreditUnionManagement ∧ checksApplicableStandards

/-- Section 396. Legal gate for statutory information demands. -/
def mayDemandInformation
    (authorizedInspectionOrInvestigation actAdministration creditUnionMatter officerOrManagerConflict groupPartnershipOrLegalPersonMatter : Prop) : Prop :=
  authorizedInspectionOrInvestigation ∧ (actAdministration ∨ creditUnionMatter ∨ officerOrManagerConflict ∨ groupPartnershipOrLegalPersonMatter)

/-- Section 397. Identification and capacity certificate upon request. -/
def inspectorIdentificationCompliant
    (request identifiesSelf showsFederationCertificate : Prop) : Prop :=
  request → (identifiesSelf ∧ showsFederationCertificate)

/-- Section 398. Hindering statutory inspection work, including misleading conduct that hinders. -/
def prohibitedInterference
    (statutoryInspectionOrInvestigation hindersWork : Prop) : Prop :=
  statutoryInspectionOrInvestigation ∧ hindersWork

/-- Section 399. Results, report, jurisdiction limits and required insider and conflict assessment, with security-fund notice. -/
def inspectionReportingCompliant
    (resultsToAuthority resultsToDirectors resultsToSupervisionBoardWithinItsJurisdiction copyToAuthority authorityMaterialWithinJurisdiction includesInsiderAndConflictAssessment securityFundInGroup resultsToSecurityFund : Prop) : Prop :=
  resultsToAuthority ∧ resultsToDirectors ∧ resultsToSupervisionBoardWithinItsJurisdiction ∧ copyToAuthority ∧ authorityMaterialWithinJurisdiction ∧ includesInsiderAndConflictAssessment ∧ (securityFundInGroup → resultsToSecurityFund)

/-- Section 400. Federation may convene both boards to present report to inspected or qualifying controlling credit union. -/
def federationMayConveneBoards
    (unionInspected controlsInspectedLegalPersonOrPartnership presentingInspectionReport : Prop) : Prop :=
   (unionInspected ∨ controlsInspectedLegalPersonOrPartnership) ∧ presentingInspectionReport

/-- Section 401. Special or annual meeting route to inform members. -/
def memberBriefingAuthorized
    (presentingInspectionOrInvestigationResults orderedSpecialMeeting annualMeeting : Prop) : Prop :=
  presentingInspectionOrInvestigationResults ∧ (orderedSpecialMeeting ∨ annualMeeting)

/-- Section 402.1. Federation’s assessed grounds for corrective action. -/
def correctiveInterventionGrounds
    (unsoundManagementOrCommercialPractices contravention unresolvedConflict unsatisfactoryFinancialPosition : Prop) : Prop :=
  unsoundManagementOrCommercialPractices ∨ contravention ∨ unresolvedConflict ∨ unsatisfactoryFinancialPosition

/-- Section 402.2. Written instructions bind addressees. -/
def writtenInstructionsBind
    (federationInstructionsUnderAct personAddressed : Prop) : Prop :=
  federationInstructionsUnderAct ∧ personAddressed

/-- Section 403. First suspension and provisional administrator route on reasonable statutory ground for at most thirty days. -/
def initialSuspensionAllowed
    (days : Nat) (reasonToBelieveMisappropriation reasonToBelieveSeriousFaultOrSubstantialBreach reasonToBelieveInsufficientPropertyControl : Prop) : Prop :=
  days ≤ 30 ∧ (reasonToBelieveMisappropriation ∨ reasonToBelieveSeriousFaultOrSubstantialBreach ∨ reasonToBelieveInsufficientPropertyControl)

/-- Section 404. Reasons and opportunity to respond, subject to urgent action or irreparable injury exception. -/
def suspensionProcedureCompliant
    (informedAffectedBoardMembersOfReasons opportunityForObservations urgentActionNeeded preventsIrreparableInjury : Prop) : Prop :=
   (informedAffectedBoardMembersOfReasons ∧ opportunityForObservations) ∨ urgentActionNeeded ∨ preventsIrreparableInjury

/-- Section 405. Provisional administrator protection from proceedings for qualifying conduct. -/
def administratorProtection
    (goodFaith actWithinFunctions : Prop) : Prop :=
  goodFaith ∧ actWithinFunctions

/-- Section 406. Prompt detailed findings and recommendations to federation and AMF. -/
def administratorReportCompliant
    (asSoonAsPracticable toFederation toAuthority detailedFindings recommendations : Prop) : Prop :=
  asSoonAsPracticable ∧ toFederation ∧ toAuthority ∧ detailedFindings ∧ recommendations

/-- Section 407. Qualifying costs, fees and expenses allocated to administered credit union. -/
def administrationChargesToUnion
    (provisionalAdministrationCostFeeOrExpense administeredCreditUnion : Prop) : Prop :=
  provisionalAdministrationCostFeeOrExpense ∧ administeredCreditUnion

/-- Section 407.1. Noncompliance or post-expiry report grounds, with notice to credit union and affected officers or managers and observations opportunity. -/
def escalatedInterventionAllowed
    (failedSection402OneInstructionsOrOrder thirtyDayPeriodExpired reportFindingsOrRecommendationsWarrant gaveRequiredNotice opportunityForObservations : Prop) : Prop :=
   (failedSection402OneInstructionsOrOrder ∨ (thirtyDayPeriodExpired ∧ reportFindingsOrRecommendationsWarrant)) ∧ gaveRequiredNotice ∧ opportunityForObservations

/-- Section 407.2. Ten-day notice for covered interventions and separate noncompliance notice. -/
def interventionNoticeCompliant
    (coveredMeasure sentNoticeWithinTenDays failureToComplyWithInstructionsOrOrder notifiedFailure : Prop) : Prop :=
   (coveredMeasure → sentNoticeWithinTenDays) ∧ (failureToComplyWithInstructionsOrOrder → notifiedFailure)

/-- Section 407.3. Authority may approve with or without amendment following both opportunities for written observations. -/
def authorityApprovalAllowed
    (federationWrittenInstructionsOrOrder federationWrittenObservationOpportunity creditUnionWrittenObservationOpportunity : Prop) : Prop :=
  federationWrittenInstructionsOrOrder ∧ federationWrittenObservationOpportunity ∧ creditUnionWrittenObservationOpportunity

/-- Section 407.4. Authority can give instructions on federation neglect after its written observations opportunity. -/
def authorityMaySupplyInstructions
    (believesFederationNeglectedEnumeratedPowers federationWrittenObservationOpportunity creditUnionOrFederationAddressee : Prop) : Prop :=
  believesFederationNeglectedEnumeratedPowers ∧ federationWrittenObservationOpportunity ∧ creditUnionOrFederationAddressee

/-- Section 408. Federation fund may be established by by-law. -/
def federationFundCreatedByBylaws
    (federationBylawEstablishesFund : Prop) : Prop :=
  federationBylawEstablishesFund

/-- Section 409. By-law must address administration of its funds. -/
def fundBylawAdministrationCompliant
    (fundEstablishedByBylaws bylawsContainAdministrationTerms : Prop) : Prop :=
  fundEstablishedByBylaws → bylawsContainAdministrationTerms

/-- Section 410. Fund deposit constitutes a claim against federation. -/
def fundDepositGivesClaim
    (depositIntoFederationFund : Prop) : Prop :=
  depositIntoFederationFund

/-- Section 387. The head manages the inspection service and may be renewed. -/
def inspectionHeadCanBeRenewed (holdsInspectionHeadOffice : Prop) : Prop :=
  holdsInspectionHeadOffice

def inspectionHeadDismissalRequiresApproval (proposedDismissal priorAuthorityApproval : Prop) :
    Prop :=
  proposedDismissal → priorAuthorityApproval

/-- Section 396. Statutory gates for entry, document review and custodian cooperation. -/
def inspectionEntryAllowed (authorizedInspectionOrInvestigation enumeratedEstablishmentUnderReview
    reasonableTime : Prop) : Prop :=
  authorizedInspectionOrInvestigation ∧ enumeratedEstablishmentUnderReview ∧ reasonableTime

def inspectionRecordsReviewAllowed (authorizedInspectionOrInvestigation
    documentsConcernUnionActivitiesOrOfficerManagerConflict : Prop) : Prop :=
  authorizedInspectionOrInvestigation ∧ documentsConcernUnionActivitiesOrOfficerManagerConflict

def inspectionCustodianMustFacilitate (authorizedInspectorRequestsAccess holdsOrControlsDocuments :
    Prop) : Prop :=
  authorizedInspectorRequestsAccess ∧ holdsOrControlsDocuments

/-- Section 402.1. A supervision board request gives a separate written-instructions route. -/
def federationWrittenInstructionsAllowed (federationFindsGrounds supervisionBoardRequests
    notified observationsOpportunity specifiesRemedyAndTime : Prop) : Prop :=
  (federationFindsGrounds ∨ supervisionBoardRequests) ∧ notified ∧ observationsOpportunity ∧
    specifiesRemedyAndTime

def federationComplianceProgramOrderAllowed (federationFindsGrounds notified observationsOpportunity
    specifiesDirectivesTimeAndReasons : Prop) : Prop :=
  federationFindsGrounds ∧ notified ∧ observationsOpportunity ∧
    specifiesDirectivesTimeAndReasons

/-- Section 407.1. The federation may select one or more listed measures. -/
def enumeratedInterventionMeasure (agreementWithSupervisionBoardForSpecifiedPeriod
    appointFederationControlledCollaboratorForDeterminedPeriod boardSuspensionForDeterminedPeriod
    extendInitialSuspension dismissAndReplaceOfficerOrManager appointOrExtendAdministrator : Prop) :
    Prop :=
  agreementWithSupervisionBoardForSpecifiedPeriod ∨
    appointFederationControlledCollaboratorForDeterminedPeriod ∨
    boardSuspensionForDeterminedPeriod ∨ extendInitialSuspension ∨
    dismissAndReplaceOfficerOrManager ∨ appointOrExtendAdministrator

/-- Section 407.3. Approved federation instruments are deemed Authority instruments. -/
def approvedInstrumentDeemedAuthorityInstrument (authorityApproved : Prop) : Prop :=
  authorityApproved

/-- Section 409. The federation may adopt an investment policy for a by-law fund. -/
def federationMayAdoptFundInvestmentPolicy (fundEstablishedByBylaws : Prop) : Prop :=
  fundEstablishedByBylaws

end QuebecLaw.FinancialCooperatives.FederationInspectionAndIntervention
