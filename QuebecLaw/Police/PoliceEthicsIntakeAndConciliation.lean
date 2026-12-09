namespace QuebecLaw.Police

def section127GovernmentMaySetEthicsCodeByRegulation
    (setsDutiesAndConductStandardsForPolicePublicRelations : Bool) : Bool :=
  setsDutiesAndConductStandardsForPolicePublicRelations

inductive PoliceEthicsCommissionerFunction where
  | receivesAndExaminesQualifyingComplaintsAndReports
  | educationAndPrevention
  | addressesRemissionApplications
  | appliesToRevokeGrantedRemissions
  | otherAssignedByMinister

def section128HasFunction (_function : PoliceEthicsCommissionerFunction) : Bool := true

def section129CommissionerAppointmentComplies
    (governmentAppointed advocate governmentFixedEmploymentTerms : Bool) (barYears : Nat) : Bool :=
  governmentAppointed && advocate && governmentFixedEmploymentTerms && decide (10 ≤ barYears)

def section130CommissionerFixedTermComplies (termLengthPositiveAndAtMostFiveYears : Bool) : Bool :=
  termLengthPositiveAndAtMostFiveYears

def section130CommissionerTermMayBeRenewed : Bool := true

def section131GovernmentMayAppointDeputyAndSetTerms : Bool := true

def section132DeputyFixedTermComplies (termLengthPositiveAndAtMostFiveYears : Bool) : Bool :=
  termLengthPositiveAndAtMostFiveYears

def section132DeputyTermMayBeRenewed : Bool := true

def section133OathRequirementMet
    (tookScheduleBOath tookScheduleDOath beforeCourtOfQuebecJudge beforeTakingOffice : Bool) :
    Bool :=
  tookScheduleBOath && tookScheduleDOath && beforeCourtOfQuebecJudge && beforeTakingOffice

def section134FunctionsComplyWithExclusiveDuties
    (ordinaryDutiesOfOffice validAssignmentUnderSection128Paragraph4 : Bool) : Bool :=
  ordinaryDutiesOfOffice || validAssignmentUnderSection128Paragraph4

inductive PoliceEthicsProtectedActor where
  | commissioner
  | deputy
  | staff
  | investigator
  | conciliator

def section135ProtectionAgainstSuit (_actor : PoliceEthicsProtectedActor)
    (officialActInPerformanceOfDuties goodFaith : Bool) : Bool :=
  officialActInPerformanceOfDuties && goodFaith

def section136DeputyMustReplaceAbsentOrUnableCommissioner (absentOrUnable : Bool) : Bool :=
  absentOrUnable

def section136GovernmentMustAppointTemporaryDeputyReplacementAndSetFees
    (deputyAbsentOrUnable : Bool) : Bool :=
  deputyAbsentOrUnable

def section137StaffAppointmentComplies (appointedUnderPublicServiceAct : Bool) : Bool :=
  appointedUnderPublicServiceAct

def section138CommissionerMustDefineDutiesAndDirectWork : Bool := true

inductive PoliceEthicsDelegatedPower where
  | section140
  | section141
  | section188
  | otherPowerOfCommissioner

def section138DelegationPermitted (power : PoliceEthicsDelegatedPower)
    (inWriting toDeputy : Bool) : Bool :=
  inWriting && toDeputy && match power with
  | .otherPowerOfCommissioner => true
  | _ => false

inductive PoliceEthicsDisclosureText where
  | french
  | english

def section139CompulsionProtectionApplies (wording : PoliceEthicsDisclosureText)
    (actor : PoliceEthicsProtectedActor)
    (protectedOfficialInformationOrDocument penalProcedureArticle61Applies
      beforePoliceEthicsTribunal inInvestigationBeforePoliceEthicsTribunal : Bool) : Bool :=
  protectedOfficialInformationOrDocument && !penalProcedureArticle61Applies &&
    match wording with
    | .french =>
        match actor with
        | .investigator => !beforePoliceEthicsTribunal
        | _ => true
    | .english => !inInvestigationBeforePoliceEthicsTribunal

def section140CommissionerMustBringPublicInterestMatterToAttention
    (prejudicialSituationNotedInDuties deemsMatterInPublicInterest
      aimsToRemedyOrPreventRecurrence : Bool) : Bool :=
  prejudicialSituationNotedInDuties && deemsMatterInPublicInterest && aimsToRemedyOrPreventRecurrence

structure PoliceEthicsAnnualReportFacts where
  submittedToMinister : Bool
  coversPreviousFiscalYear : Bool
  statesNumberAndNatureOfComplaintsReportsInvestigationsAndFollowUp : Bool
  summarizesSection140Interventions : Bool
  containsAllOtherInformationRequiredByMinister : Bool

def section141AnnualReportComplies (report : PoliceEthicsAnnualReportFacts)
    (submissionMonthDay : Nat) : Bool :=
  report.submittedToMinister && report.coversPreviousFiscalYear &&
    report.statesNumberAndNatureOfComplaintsReportsInvestigationsAndFollowUp &&
    report.summarizesSection140Interventions && report.containsAllOtherInformationRequiredByMinister &&
    decide (submissionMonthDay ≤ 1031)

inductive PoliceEthicsReportTablingClock where
  | sinceReceiptWhileSitting (days : Nat)
  | sinceResumption (days : Nat)

def section142TablingTimely (clock : PoliceEthicsReportTablingClock) : Bool :=
  match clock with
  | .sinceReceiptWhileSitting days | .sinceResumption days => decide (days ≤ 30)

inductive PoliceEthicsFilingKind where
  | complaint
  | report
  deriving DecidableEq

def section143AvailableFilingKind
    (onDutyConductMayBreachCode presentAtIntervention subjectOfConduct : Bool) :
    Option PoliceEthicsFilingKind :=
  if onDutyConductMayBreachCode then
    if presentAtIntervention || subjectOfConduct then some .complaint else some .report
  else none

def section143FilingModeComplies (written oralAllowedByCommissioner : Bool) : Bool :=
  written || oralAllowedByCommissioner

def section143ExpresslyAllowsAnonymousFiling (kind : PoliceEthicsFilingKind) : Bool :=
  kind == .report

def section143_1ExtraProvincialComplaintWithinScope
    (quebecPoliceOfficer onDutyInOtherCanadianProvinceOrTerritory couldBreachCode : Bool) : Bool :=
  quebecPoliceOfficer && onDutyInOtherCanadianProvinceOrTerritory && couldBreachCode

def section143_1DirectorMustInformCommissionerAndForwardDocumentsIfAny
    (qualifyingComplaintFiledInOtherProvinceOrTerritory directorNotified : Bool) : Bool :=
  qualifyingComplaintFiledInOtherProvinceOrTerritory && directorNotified

def section143_1TreatQualifyingComplaintAsConductInQuebec : Bool := true

structure PoliceEthicsReportProcedureContents where
  filingTerms : Bool
  availableSupportMeasures : Bool
  processingAndAnonymityMeasuresWhereApplicable : Bool
  followUpAndItsDeadline : Bool
  processingDeadline : Bool

def section143_2ProcedureComplies (contents : PoliceEthicsReportProcedureContents) : Bool :=
  contents.filingTerms && contents.availableSupportMeasures &&
    contents.processingAndAnonymityMeasuresWhereApplicable && contents.followUpAndItsDeadline &&
    contents.processingDeadline

def section143_2CommissionerMustDisseminateProcedureAndApplyItToReports : Bool := true

def section144StaffMustAssistWithComplaint (assistanceRequested : Bool) : Bool :=
  assistanceRequested

def section144StaffMustHelpIdentifyAndPreserveEvidence : Bool := true

def section144WrittenDescriptionRequired (complaintOral : Bool) : Bool := complaintOral

def section144MaySendWrittenComplaintCopy (complaintWritten copyRequested : Bool) : Bool :=
  complaintWritten && copyRequested

def section144MustSendListOfComplaintDocumentsAndEvidence : Bool := true

def section145TransmissionComplies
    (toDirectorOfConcernedPoliceForce includesEvidenceAndComplaintOrWrittenAccount : Bool)
    (daysAfterReceipt : Nat) : Bool :=
  toDirectorOfConcernedPoliceForce && includesEvidenceAndComplaintOrWrittenAccount &&
    decide (daysAfterReceipt ≤ 5)

def section146CommissionerMustExplainComplaintAndConciliationProcedure : Bool := true

def section147OrdinaryComplaintNormallyRequiresConciliation (allegesDiscriminatoryConduct : Bool) :
    Bool :=
  !allegesDiscriminatoryConduct

def section147ObjectionSubmittedInTime
    (writtenReasonsGivenToCommissioner : Bool) (daysAfterComplaintLodged : Nat) : Bool :=
  writtenReasonsGivenToCommissioner && decide (daysAfterComplaintLodged ≤ 30)

def section147CommissionerMayRejectWithReasons
    (validObjectionSubmission reasonsDoNotJustifyRefusal : Bool) : Bool :=
  validObjectionSubmission && reasonsDoNotJustifyRefusal

def section147MustNotifyOfReviewRight (complaintRejectedOnObjection : Bool) : Bool :=
  complaintRejectedOnObjection

def section147ReviewRequestMeetsRequirements
    (submittedNewFactsOrElements : Bool) (daysElapsedForReviewRequest : Nat) : Bool :=
  submittedNewFactsOrElements && decide (daysElapsedForReviewRequest ≤ 15)

def section147FinalReviewDecisionTimely (daysElapsedForDecision : Nat) : Bool :=
  decide (daysElapsedForDecision ≤ 10)

def section147ComplainantCanWithdrawObjection (finalDecisionMade : Bool) : Bool :=
  !finalDecisionMade

inductive DiscriminatoryConductConciliationChoice where
  | accepts
  | refuses
  deriving DecidableEq

/-- Absence of a timely written choice triggers the statutory presumption of acceptance. -/
def section147_1ConciliationPresumedAccepted
    (timelyWrittenChoice : Option DiscriminatoryConductConciliationChoice) : Bool :=
  timelyWrittenChoice.isNone

def section147_1TimelyWrittenChoice
    (writtenNoticeToCommissioner : Bool) (daysAfterComplaintLodged : Nat)
    (choice : DiscriminatoryConductConciliationChoice) :
    Option DiscriminatoryConductConciliationChoice :=
  if writtenNoticeToCommissioner && decide (daysAfterComplaintLodged ≤ 30) then
    some choice
  else none

def section147_1CommissionerMustInvestigate
    (timelyWrittenChoice : Option DiscriminatoryConductConciliationChoice) : Bool :=
  timelyWrittenChoice == some .refuses

end QuebecLaw.Police
