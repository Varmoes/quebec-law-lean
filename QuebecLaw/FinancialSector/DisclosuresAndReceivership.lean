/-! Partial E-6.1 model of protected reports, inspections and receivership. -/
namespace QuebecLaw.FinancialSector.DisclosuresAndReceivership

inductive EmploymentMeasure where
  | demotion | suspension | dismissal | transfer | disciplinaryOrOtherAdverse | other

def EmploymentMeasure.presumedReprisal : EmploymentMeasure → Prop
  | .other => False
  | _ => True

def courtOfAppealJudgeMaySummarilyAnnul
    (applicationMade decisionOrderOrInjunctionContravenesSection18 : Prop) : Prop :=
  applicationMade ∧ decisionOrderOrInjunctionContravenesSection18

inductive SubjectKind where
  | naturalPerson | other

inductive OffenceKind where
  | disclosureOrReprisal | inspectionObstruction

def offenceFineBounds (kind : OffenceKind) (subject : SubjectKind) (priorOffences : Nat) :
    Nat × Nat :=
  let base := match kind, subject with
    | .disclosureOrReprisal, .naturalPerson => (2000, 20000)
    | .disclosureOrReprisal, .other => (10000, 250000)
    | .inspectionObstruction, .naturalPerson => (5000, 50000)
    | .inspectionObstruction, .other => (15000, 150000)
  let factor := match kind with
    | .disclosureOrReprisal => if priorOffences = 0 then 1 else 2
    | .inspectionObstruction => min 3 (priorOffences + 1)
  (factor * base.1, factor * base.2)

inductive ReceivershipGround where
  | assetInsufficiencyMisuseOrUnexplainedShortfall
  | officerOrDirectorWrongdoing
  | unacceptableManagement (jeopardizesProtectedRightsOrDepreciatesSecurities : Prop)
  | publicProtection (necessaryInSpecifiedInvestigation : Prop)

def ReceivershipGround.satisfied : ReceivershipGround → Prop
  | .assetInsufficiencyMisuseOrUnexplainedShortfall | .officerOrDirectorWrongdoing => True
  | .unacceptableManagement ground | .publicProtection ground => ground

def alternateReceivershipRequestAvailable (subjectToListedAuthorizationRegime
    suspendedAndCausesUnremediedWithin30Days carriesOnActivityWithoutRequiredAuthorization :
    Prop) : Prop :=
  subjectToListedAuthorizationRegime ∧
    (suspendedAndCausesUnremediedWithin30Days ∨ carriesOnActivityWithoutRequiredAuthorization)

def candidateRecommendationCompliant (authorityRecommendedPersonsToCourt : Prop) : Prop :=
  authorityRecommendedPersonsToCourt

inductive ReceiverPower where
  | possession | affairsOrGovernance | continueAffairsOrConservatoryMeasures
  | terminateOrCancelContract | judicialProceedings | investigate | retainProfessionalAssistance
  | federalInsolvencyAssignmentOrTrustee | windingUp | other (courtDeemsAppropriate : Prop)

def ReceiverPower.mayBeConferred : ReceiverPower → Prop
  | .other appropriate => appropriate
  | _ => True

inductive Edition
  | fr | en

def Edition.hearingSchedulingCompliant (edition : Edition) (urgent preferred : Prop) : Prop :=
  match edition with
  | .fr => urgent
  | .en => preferred

def defendantContestationTimely (daysFromOrder : Nat) : Prop := daysFromOrder ≤ 10
def privateHearingMayBeHeld (requestedByAuthority : Prop) : Prop := requestedByAuthority

inductive FederationFund where
  | guarantee | segregatedInvestment (applicable : Prop)

def FederationFund.included : FederationFund → Prop
  | .guarantee => True
  | .segregatedInvestment applicable => applicable

def illustrativeTerminationGroundExists
    (benefitToStatutoryInterestedPartiesNotReasonablyExpected costsUnlikelyPayable : Prop) :
    Prop :=
  benefitToStatutoryInterestedPartiesNotReasonablyExpected ∨ costsUnlikelyPayable

inductive ReceivershipSuccessorOrder where
  | windingUpAndLiquidator | assignmentForCreditorsAndTrustee

def successorOrderMayIssue (terminatedReceivership : Prop) (_ : ReceivershipSuccessorOrder) :
    Prop :=
  terminatedReceivership

inductive ReceiverFeePriority where
  | sameRankAsCommonInterestExpensesWithRealRightAndRightToFollow

def receiverFeePriority : ReceiverFeePriority :=
  .sameRankAsCommonInterestExpensesWithRealRightAndRightToFollow

def contestedFeeSchedulingCompliant (askedCourtToSetHearing notifiedAuthority : Prop)
    (daysFromOppositionFiling : Nat) : Prop :=
  askedCourtToSetHearing ∧ notifiedAuthority ∧ daysFromOppositionFiling ≤ 10

def contestedFeeDeterminationCompliant (heardPartiesOrally fixedFeesAfterHearing : Prop) : Prop :=
  heardPartiesOrally ∧ fixedFeesAfterHearing

/-- Section 17.0.2. Necessary identity protections and authorized recipients. -/
def reporterAnonymityCompliant
    (allNecessaryAnonymityMeasuresTaken identityDisclosed toDcppOrCompetentAuthority : Prop) : Prop :=
  allNecessaryAnonymityMeasuresTaken ∧ (identityDisclosed → toDcppOrCompetentAuthority)

/-- Section 17.0.3. Notify contactable reporter when report belongs elsewhere. -/
def misdirectedReportNoticeCompliant
    (reportShouldGoToCommissionerOrOtherAuthority reporterContactable informedReporter : Prop) : Prop :=
  reportShouldGoToCommissionerOrOtherAuthority ∧ reporterContactable → informedReporter

/-- Section 17.0.4. Prohibits reprisals and deterrent threats. -/
def reprisalProhibited
    (reprisal goodFaithAuthorityDisclosure cooperationInInvestigation threatToDeterDisclosureOrCooperation : Prop) : Prop :=
  (reprisal ∧ (goodFaithAuthorityDisclosure ∨ cooperationInInvestigation)) ∨ threatToDeterDisclosureOrCooperation

/-- Section 17.0.5. Specified adverse employment measures presumed reprisals. -/
def reprisalPresumed
    (measure : EmploymentMeasure) : Prop :=
  measure.presumedReprisal

/-- Section 17.1. Civil immunity for qualifying report. -/
def reporterCivilImmunity
    (goodFaith compliantSection17Point0Point1 failureUnderSection7Act : Prop) : Prop :=
  goodFaith ∧ compliantSection17Point0Point1 ∧ failureUnderSection7Act

/-- Section 18. Judicial review and injunction bar except jurisdiction, and summary annulment of contravening decisions. -/
def inspectionJudicialRemedyBarApplies
    (authorizedInspectorOrInvestigator judicialReviewOrInjunction jurisdictionQuestion : Prop) : Prop :=
  authorizedInspectorOrInvestigator ∧ judicialReviewOrInjunction ∧ ¬ jurisdictionQuestion

/-- Section 19. False disclosure or reprisal offence and graduated fine band. -/
def disclosureOffenceEstablished
    (knowinglyFalseOrMisleadingSection17Point0Point1Disclosure section17Point0Point4Contravention : Prop) : Prop :=
  knowinglyFalseOrMisleadingSection17Point0Point1Disclosure ∨ section17Point0Point4Contravention

/-- Section 19.0.1. Inspection obstruction or nonappearance and graduated fine bands. -/
def inspectionOffenceEstablished
    (obstructedAttemptedOrWithheldMaterial failedToAppearAfterSummonsOrRefusedTestimony : Prop) : Prop :=
  obstructedAttemptedOrWithheldMaterial ∨ failedToAppearAfterSummonsOrRefusedTestimony

/-- Section 19.0.2. Assisting or inducing either offence carries the same penalty. -/
def assistanceOffenceEstablished
    (underlyingSection19Or19Point0Point1Offence helpedOrInduced : Prop) : Prop :=
  underlyingSection19Or19Point0Point1Offence ∧ helpedOrInduced

/-- Section 19.1. Appointment on statutory grounds, plus alternate regulated authorization routes and recommendation of names. -/
def receiverOrderMayIssue
    (authorityShowsReasonableGrounds : Prop) (ground : ReceivershipGround) : Prop :=
  authorityShowsReasonableGrounds ∧ ground.satisfied

/-- Section 19.2. Enumerated powers only as conferred in the order. -/
def receiverPowerAvailable
    (power : ReceiverPower) (orderConfersPower : Prop) : Prop :=
  orderConfersPower ∧ power.mayBeConferred

/-- Section 19.3. Immediate cessation to extent ordered, unless receiver requests otherwise. -/
def mustStopExercisingPowers
    (powersCoveredByOrder receiverRequestedContinuation : Prop) : Prop :=
  powersCoveredByOrder ∧ ¬ receiverRequestedContinuation

/-- Section 19.4. Judicial proceeding bar for good-faith functional acts. -/
def receivershipProceedingBarApplies
    (receiverOrDesignatedAssistant goodFaithActInFunctions : Prop) : Prop :=
  receiverOrDesignatedAssistant ∧ goodFaithActInFunctions

/-- Section 19.5. Inquiry powers and immunity and Superior Court powers except imprisonment. -/
def receiverInvestigationAuthorityApplies
    (receiverOrDesignatedInvestigationAssistant investigating imprisonmentPowerInvoked : Prop) : Prop :=
  receiverOrDesignatedInvestigationAssistant ∧ investigating ∧ ¬ imprisonmentPowerInvoked

/-- Section 19.5.1. Ten-day application service, oral contest and two clear working days for evidentiary documents. Scheduling wording differs by edition. -/
def ordinaryAppointmentHearingCompliant
    (daysBeforePresentation clearWorkingDaysBeforePresentation : Nat) (edition : Edition) (affidavitsUsed oralContestationAtPresentation urgency priority : Prop) : Prop :=
  10 ≤ daysBeforePresentation ∧ (affidavitsUsed → 2 ≤ clearWorkingDaysBeforePresentation) ∧ oralContestationAtPresentation ∧ edition.hearingSchedulingCompliant urgency priority

/-- Section 19.6. Urgent hearing in defendant absence, with ten-day contestation and private hearing gates separately. -/
def withoutDefendantHearingRequired
    (authorityRequested urgentActionOrIrreparableInjuryPrevention : Prop) : Prop :=
  authorityRequested ∧ urgentActionOrIrreparableInjuryPrevention

/-- Section 19.7. Order prohibiting communication of covered information. -/
def nondisclosureOrderPermitted
    (superiorCourtActs informationRelatedToOrderOrDisclosedAtHearing : Prop) : Prop :=
  superiorCourtActs ∧ informationRelatedToOrderOrDisclosedAtHearing

/-- Section 19.8. Guarantee fund and applicable segregated funds included. -/
def mutualFederationReceivershipIncludes
    (coveredInsurersActFederation : Prop) (fund : FederationFund) : Prop :=
  coveredInsurersActFederation ∧ fund.included

/-- Section 19.9. Personnel or agents cooperate and give relevant information. -/
def cooperationCompliant
    (coveredPersonnelOrAgent subjectToOrder suppliedAffairsAndPropertyInformation cooperated : Prop) : Prop :=
  coveredPersonnelOrAgent ∧ subjectToOrder → suppliedAffairsAndPropertyInformation ∧ cooperated

/-- Section 19.10. Report conclusions and mandate information on request. -/
def receiverReportingCompliant
    (authorityRequested findingsManagementAndInvestigationConclusionsReported mandateInformationCommunicated : Prop) : Prop :=
  authorityRequested → findingsManagementAndInvestigationConclusionsReported ∧ mandateInformationCommunicated

/-- Section 19.11. Modification, termination examples and successor winding-up or assignment options. -/
def powersMayBeModified
    (requestedByAuthorityReceiverOrInterestedPerson superiorCourtActs : Prop) : Prop :=
  requestedByAuthorityReceiverOrInterestedPerson ∧ superiorCourtActs

/-- Section 19.12. Ten-day notice to members of mutual federation. -/
def mutualCompanyNoticeCompliant
    (liquidatorNotifiedMembers : Prop) (daysFollowingCourtWindingUpDecision : Nat) : Prop :=
  liquidatorNotifiedMembers ∧ daysFollowingCourtWindingUpDecision ≤ 10

/-- Section 19.13. First pay debts and costs, then transfer balance to federation. -/
def securityFundWindingUpCompliant
    (securityFundUnderC673 debtsAndWindingUpCostsPaidFirst balanceTransferredToFederation : Prop) : Prop :=
  securityFundUnderC673 → debtsAndWindingUpCostsPaidFirst ∧ balanceTransferredToFederation

/-- Section 19.14. Appointment order without appeal. -/
def appointmentOrderNotAppealable
    (orderUnder19Point1 : Prop) : Prop :=
  orderUnder19Point1

/-- Section 19.15. Fees from assets upon approval, priority ranking and property-following right. -/
def receiverFeesWithdrawalCompliant
    (withdrawnFromAssetMass priorSuperiorCourtApproval : Prop) : Prop :=
  withdrawnFromAssetMass ∧ priorSuperiorCourtApproval

/-- Section 19.16. Request during mandate with summary and notice. -/
def feeApprovalRequestCompliant
    (duringMandate summaryFiledInSuperiorCourt noticeToAuthority : Prop) : Prop :=
  duringMandate ∧ summaryFiledInSuperiorCourt ∧ noticeToAuthority

/-- Section 19.17. Authority-only opposition by day 30, ten-day receiver scheduling and oral determination separately. -/
def feeOppositionCompliant
    (opposerIsAuthority filedInSuperiorCourt noticeToReceiver : Prop) (daysAfterSection19Point16NoticeSent : Nat) : Prop :=
  opposerIsAuthority ∧ filedInSuperiorCourt ∧ noticeToReceiver ∧ daysAfterSection19Point16NoticeSent ≤ 30

/-- Section 19.18. Board of 11–13, chair and CEO included, independence required for other members. -/
def authorityBoardCompliant
    (members : Nat) (appointedByGovernment includesChairAndCEO otherMembersIndependentInGovernmentOpinion : Prop) : Prop :=
  11 ≤ members ∧ members ≤ 13 ∧ appointedByGovernment ∧ includesChairAndCEO ∧ otherMembersIndependentInGovernmentOpinion

end QuebecLaw.FinancialSector.DisclosuresAndReceivership
