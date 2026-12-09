namespace QuebecLaw.PayEquity

def section96WrittenReferralRequired (committeeRepresentativesDisagreeOnApplication : Bool) :
    Bool :=
  committeeRepresentativesDisagreeOnApplication

def section96_1PostingComplaintAvailable (employeeCount : Nat)
    (eligibleEmployeeOrAssociation noCommittee : Bool) (daysAfterPostingDeadline : Nat) : Bool :=
  decide (100 ≤ employeeCount ∧ daysAfterPostingDeadline ≤ 60) &&
    eligibleEmployeeOrAssociation && noCommittee

def section96_1IncompletePlanComplaintAvailable (employeeCount : Nat)
    (eligibleEmployeeOrAssociation planIncomplete : Bool) : Bool :=
  decide (100 ≤ employeeCount) && eligibleEmployeeOrAssociation && planIncomplete

def section97PostingComplaintAvailable (employeeCount : Nat)
    (eligibleEmployeeOrAssociation outsideSection32Plan noCommittee
      thinksPlanDoesNotComply : Bool) (daysAfterPostingDeadline : Nat) : Bool :=
  decide (50 ≤ employeeCount ∧ employeeCount < 100 ∧ daysAfterPostingDeadline ≤ 60) &&
    eligibleEmployeeOrAssociation && outsideSection32Plan && noCommittee && thinksPlanDoesNotComply

def section97IncompletePlanComplaintAvailable (employeeCount : Nat)
    (eligibleEmployeeOrAssociation planIncomplete : Bool) : Bool :=
  decide (50 ≤ employeeCount ∧ employeeCount < 100) &&
    eligibleEmployeeOrAssociation && planIncomplete

def section98WrittenReferralRequired
    (associationCoveredBySection32Or76_2 employerAndAssociationDisagreeOnApplication : Bool) :
    Bool :=
  associationCoveredBySection32Or76_2 && employerAndAssociationDisagreeOnApplication

def section99AdjustmentComplaintAvailable (employeeCount : Nat)
    (eligibleEmployeeOrAssociation section37DeadlineExpired believesAdjustmentsUndetermined
      compliantChapterIV_1AuditCompleted : Bool) : Bool :=
  decide (employeeCount < 50) && eligibleEmployeeOrAssociation && section37DeadlineExpired &&
    believesAdjustmentsUndetermined && !compliantChapterIV_1AuditCompleted

def section99EmployerShowsEquivalentWorkPay (femaleClassPay maleClassPay : Nat) : Bool :=
  decide (maleClassPay ≤ femaleClassPay)

def section99CommissionSetsMeasuresAndDeadline (measuresNeeded : Bool) : Bool := measuresNeeded

def section99AdaptedSection96_1Applies (employerElectedPlan : Bool) : Bool := employerElectedPlan

def section100AuditComplaintAvailable
    (eligibleEmployeeOrAssociation coveredByEmployerOnlyAudit thinksAuditDoesNotComply : Bool)
    (daysAfterPostingDeadline : Nat) : Bool :=
  eligibleEmployeeOrAssociation && coveredByEmployerOnlyAudit && thinksAuditDoesNotComply &&
    decide (daysAfterPostingDeadline ≤ 60)

def section100MissingAuditComplaintAvailable
    (eligibleEmployeeOrAssociation auditMissing relatedPostingsMissing : Bool) : Bool :=
  eligibleEmployeeOrAssociation && auditMissing && relatedPostingsMissing

inductive PayEquityContravention where
  | section15
  | section76_9

def section101ComplaintAvailable (_contravention : PayEquityContravention)
    (employeeFiling : Bool) (daysSinceContravention : Nat)
    (daysSinceAwareness : Option Nat) : Bool :=
  employeeFiling &&
    (decide (daysSinceContravention ≤ 60) ||
      (daysSinceAwareness.map (fun days => decide (days ≤ 60))).getD false)

def section101RestoreRightsAndAddressPayEquity (contraventionFound : Bool) : Bool :=
  contraventionFound

def section101InterestMayRunFromAdjustmentEvent (contravention : PayEquityContravention) : Bool :=
  match contravention with
  | .section15 => false
  | .section76_9 => true

inductive PayEquityComplaintSource where
  | section96_1
  | section97
  | section99
  | section100
  | other

def section101_0_1ComplaintFormComplies (source : PayEquityComplaintSource)
    (brieflyStatesGrounds usedPrescribedForm : Bool) : Bool :=
  brieflyStatesGrounds && match source with
  | .other => true
  | _ => usedPrescribedForm

def section101_0_1DraftingAssistanceRequired (employeeRequestedAssistance : Bool) : Bool :=
  employeeRequestedAssistance

def section101_1EmployerMayRequestExtension
    (complaintOrDisputeUnderAct compromisesAbilityToMeetDeadline : Bool) : Bool :=
  complaintOrDisputeUnderAct && compromisesAbilityToMeetDeadline

def section101_1ExtensionChangesPaymentDate : Bool := false

def section101_1ExtendedPrescriptionDays (originalDuration grantedExtension : Nat) : Nat :=
  originalDuration + grantedExtension

def section102MustInvestigateAndSeekSettlement (complaintOrDisputeFiled : Bool) : Bool :=
  complaintOrDisputeFiled

def section102_1MayDiscloseEmployeeIdentityDuringInvestigation (employeeConsents : Bool) : Bool :=
  employeeConsents

def section102_1MustNotifyEmployerOfSubstanceDateAndProvision (investigatingComplaint : Bool) :
    Bool :=
  investigatingComplaint

def section102_1MustNotifyOtherRespondent
    (complaintUnderSection15Or76_9 targetsAssociationAgentOrCommitteeMember : Bool) : Bool :=
  complaintUnderSection15Or76_9 && targetsAssociationAgentOrCommitteeMember

def section102_2MayAppointConciliator (investigationUnderway partiesConsent : Bool) : Bool :=
  investigationUnderway && partiesConsent

def section102_2MustAppointConciliator (certifiedAssociationCountInJobClass : Nat)
    (section100ComplaintByOneOfThoseAssociations : Bool) : Bool :=
  decide (1 < certifiedAssociationCountInJobClass) && section100ComplaintByOneOfThoseAssociations

def section102_2MandatoryDesignationTimely (daysAfterSection100Deadline : Nat) : Bool :=
  decide (daysAfterSection100Deadline ≤ 60)

def section102_2ConciliatorEligible (previouslyInvestigatedReferredComplaint : Bool) : Bool :=
  !previouslyInvestigatedReferredComplaint

def section102_2ConciliationStatementsAdmissible (partiesConsent : Bool) : Bool := partiesConsent

def section102_2CanCompelConciliatorDisclosureBeforeAdjudicator : Bool := false

def section102_2ConciliationDocumentAccessBarred (documentBasisOfAgreement : Bool) : Bool :=
  !documentBasisOfAgreement

def section102_2_1MayGroupComplaints (sameJuridicalBasis sameFacts samePointsOfLaw
    circumstancesPermit : Bool) : Bool :=
  sameJuridicalBasis || sameFacts || samePointsOfLaw || circumstancesPermit

def section102_2_1ApplicableFairRepresentationFactorsRequired (groupingComplaints : Bool) : Bool :=
  groupingComplaints

def section102_2_2ConciliationDays (conciliatorGrantedExtension : Bool) : Nat :=
  if conciliatorGrantedExtension then 180 else 120

def section103OrdinaryAgreementValid (written referredDocumentsAttached
    signedByConciliator signedByParties : Bool) : Bool :=
  written && referredDocumentsAttached && signedByConciliator && signedByParties

def section103_0_1SingleAssociationSignaturesSufficient
    (employerSigned filingAssociationSigned conciliatorSigned : Bool) : Bool :=
  employerSigned && filingAssociationSigned && conciliatorSigned

def section103_0_1MultiAssociationRequirementsMet
    (employerSigned associationOrGroupSigned ratifiedByMajorityInEachAffectedClass
      conciliatorSignedAfterRatification : Bool) (daysBetweenAgreementAndRatification : Nat) :
    Bool :=
  employerSigned && associationOrGroupSigned && ratifiedByMajorityInEachAffectedClass &&
    conciliatorSignedAfterRatification && decide (daysBetweenAgreementAndRatification ≤ 30)

def section103_0_1PostDeadlineAgreementAvailable (deadlineElapsed noAgreementAtDeadline
    commissionHasDeterminedMeasures : Bool) : Bool :=
  deadlineElapsed && noAgreementAtDeadline && !commissionHasDeterminedMeasures

def section103_0_1MustTransmitSignedAgreement (coversEmployeeComplainant : Bool) : Bool :=
  coversEmployeeComplainant

def section103_0_2EmployeeRefusalEffective (notifiedByCommission submittedInWritingToCommission :
    Bool) (daysFromNotice : Nat) : Bool :=
  notifiedByCommission && submittedInWritingToCommission && decide (daysFromNotice ≤ 30)

def section103_0_2CoveredComplaintSettled (agreementConforms effectiveEmployeeRefusal : Bool) :
    Bool :=
  agreementConforms && !effectiveEmployeeRefusal

def section103_0_2EmployeeNoticeComplies (summary accessInstructions explainsRightOfRefusal
    refusalFormAttached : Bool) : Bool :=
  summary && accessInstructions && explainsRightOfRefusal && refusalFormAttached

def section103_0_3CommissionMustSetMeasuresAndTime
    (conciliationUnableToReachAgreement mandatoryDeadlineMissed ratificationFailed
      employeeValidlyRefused : Bool) : Bool :=
  conciliationUnableToReachAgreement || mandatoryDeadlineMissed || ratificationFailed ||
    employeeValidlyRefused

/-- Year offsets identify the statutory lookback. Calendar computation is supplied separately. -/
inductive PayEquityLookbackAnchor where
  | yearsBeforeComplaint (years : Nat)
  | yearsBeforeInvestigation (years : Nat)
  | auditPeriodStart
  deriving DecidableEq

inductive PayEquityLookbackContext where
  | incompleteInitialPlanComplaintOrSection99
  | section100AuditComplaint
  | commissionInitiatedInvestigationOfCompletedExercise
  | otherCommissionInvestigationOfInitialExercise
  | otherCommissionInvestigationOfAudit

def section103_1Lookback (context : PayEquityLookbackContext) : PayEquityLookbackAnchor :=
  match context with
  | .incompleteInitialPlanComplaintOrSection99 => .yearsBeforeComplaint 5
  | .section100AuditComplaint | .otherCommissionInvestigationOfAudit => .auditPeriodStart
  | .commissionInitiatedInvestigationOfCompletedExercise => .yearsBeforeInvestigation 1
  | .otherCommissionInvestigationOfInitialExercise => .yearsBeforeInvestigation 5

def section103_1UseOfDateAllowed (earliestAllowedDate date : Nat) : Bool :=
  decide (earliestAllowedDate ≤ date)

def section104TribunalApplicationComplies (dissatisfiedParty inWriting brieflyStatesGrounds
    describesMeasures : Bool) (daysAfterDecision : Nat) : Bool :=
  dissatisfiedParty && inWriting && brieflyStatesGrounds && describesMeasures &&
    decide (daysAfterDecision ≤ 90)

def section104CommissionMayIntervene
    (jurisdictionOrInterpretation issueReferredByTribunal employeeNotUnionMember
      complaintAgainstAssociationOrCommitteeMember employeeUnrepresented : Bool) : Bool :=
  jurisdictionOrInterpretation ||
    (issueReferredByTribunal &&
      (employeeNotUnionMember ||
        (complaintAgainstAssociationOrCommitteeMember && employeeUnrepresented)))

def section104InterventionNoticeComplies (sentToAllParties sentToTribunal statesGrounds : Bool) :
    Bool :=
  sentToAllParties && sentToTribunal && statesGrounds

def section105CommissionMustRefer (implementationDeadlineElapsed
    implementedToCommissionSatisfaction : Bool) : Bool :=
  implementationDeadlineElapsed && !implementedToCommissionSatisfaction

def section106CommissionMayRefer (investigatedOnOwnInitiative noncomplianceFound : Bool) : Bool :=
  investigatedOnOwnInitiative && noncomplianceFound

inductive PayEquityProtectedActivity where
  | exercisesStatutoryRight
  | providesInformationToCommission
  | testifiesInProceeding

inductive PayEquityReprisalReferralSource where
  | commissionInitiative
  | employeeRequest (daysAfterReprisals : Nat)

def section107CommissionMaySeekRelief (_activity : PayEquityProtectedActivity)
    (source : PayEquityReprisalReferralSource)
    (reprisalsBecauseOfActivity reliefForEmployeeBenefit employeeWrittenConsent : Bool) : Bool :=
  reprisalsBecauseOfActivity && (!reliefForEmployeeBenefit || employeeWrittenConsent) &&
    match source with
    | .commissionInitiative => true
    | .employeeRequest days => decide (days ≤ 30)

def section107MaySeekReinstatement (referralRequirementsMet : Bool) : Bool :=
  referralRequirementsMet

def section108ReprisalPresumptionTrigger (protectedActivityShown reprisalShown : Bool) : Bool :=
  protectedActivityShown && reprisalShown

def section108MinimumPresumptionMonths : Nat := 6

def section108ActorRebutsPresumption (otherGoodAndSufficientReasonProven : Bool) : Bool :=
  otherGoodAndSufficientReasonProven

def section109ReasonsNoticeRequired (commissionDeclinesSection107Referral : Bool) : Bool :=
  commissionDeclinesSection107Referral

def section109EmployeeMayApply (receivedDeclinationNotice : Bool) (daysFromReceipt : Nat) : Bool :=
  receivedDeclinationNotice && decide (daysFromReceipt ≤ 90)

def section110EmployerMayApply (dissatisfiedWithSection72Decision : Bool) : Bool :=
  dissatisfiedWithSection72Decision

def section110_1TribunalMustSendCopyToCommission (applicationReceived : Bool) : Bool :=
  applicationReceived

end QuebecLaw.PayEquity
