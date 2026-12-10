import Std

namespace QuebecLaw.Insurers.AdministrativePenaltiesAndOffences

inductive SubjectKind where
  | naturalPerson | other

/-- Sections 491–494. Each constructor presupposes a qualifying breach of the
specified provision. Incomplete and late material in s. 491 is included. -/
inductive MonetaryPenaltyTier where
  | section491ReportingInformationOrPolicyForm
  | section492UndertakingsPoliciesOrGovernance
  | section493PrudentialGovernanceNoticesOrAuthorization
  | section494AuthorityOrderOrDecision

def monetaryPenaltyAmount (tier : MonetaryPenaltyTier) (kind : SubjectKind) : Nat :=
  match tier, kind with
  | .section491ReportingInformationOrPolicyForm, .naturalPerson => 250
  | .section491ReportingInformationOrPolicyForm, .other => 1000
  | .section492UndertakingsPoliciesOrGovernance, _ => 2500
  | .section493PrudentialGovernanceNoticesOrAuthorization, .naturalPerson => 1000
  | .section493PrudentialGovernanceNoticesOrAuthorization, .other => 5000
  | .section494AuthorityOrderOrDecision, .naturalPerson => 2000
  | .section494AuthorityOrderOrDecision, .other => 10000

/-- Section 495, applied to a qualifying continuing breach. -/
def separatelyPenalizableDays (qualifyingBreach : Bool) (daysOfBreach : Nat) : Nat :=
  if qualifyingBreach then daysOfBreach else 0

/-- Section 496. -/
def regulatoryMonetaryPenaltyWithinCap (kind : SubjectKind) (amount : Nat) : Prop :=
  amount ≤ monetaryPenaltyAmount .section494AuthorityOrderOrDecision kind

/-- Section 497. -/
def nonComplianceWarningComplies (coveredFailure urgesImmediateRemedy warnsPenaltyPossible : Prop) :
    Prop :=
  coveredFailure ∧ urgesImmediateRemedy ∧ warnsPenaltyPossible

/-- Section 498, measured from the date of the failure. -/
def penaltyPrescriptionPeriodYears : Nat := 2

/-- Section 499. -/
def priorOffenceStatementBarsPenalty (alreadyServedOnResponsibleParty sameProvision sameDay
    sameFacts : Prop) : Prop :=
  alreadyServedOnResponsibleParty ∧ sameProvision ∧ sameDay ∧ sameFacts

/-- Section 500. -/
def claimNoticeComplies (amount reasons interestStart reviewRightAndDeadline
    contestationRightAndDeadline recoveryProcedure applicableAdditionalWarnings : Prop) : Prop :=
  amount ∧ reasons ∧ interestStart ∧ reviewRightAndDeadline ∧ contestationRightAndDeadline ∧
    recoveryProcedure ∧ applicableAdditionalWarnings

def defaultInterestStartDayAfterNotice : Nat := 31

/-- Section 501. -/
def reviewApplicationTimely (daysFromClaimNotice : Nat) (responsibleParty appliedInWriting : Prop) :
    Prop :=
  daysFromClaimNotice ≤ 30 ∧ responsibleParty ∧ appliedInWriting

def reviewerMeetsDesignationAndIndependence (designatedByAuthority
    differentAdministrativeAuthority : Prop) : Prop :=
  designatedByAuthority ∧ differentAdministrativeAuthority

/-- Section 502. -/
def reviewProcessComplies (prompt opportunityForObservationsAndDocuments decidedOnRecord
    reviewerDeemsAnotherProcessNecessary : Prop) : Prop :=
  prompt ∧ opportunityForObservationsAndDocuments ∧
    (decidedOnRecord ∨ reviewerDeemsAnotherProcessNecessary)

/-- Section 503. -/
def reviewNotificationComplies (clearConciseWrittenReasons notifiedApplicant
    statesTribunalContestationRightAndDeadline : Prop) : Prop :=
  clearConciseWrittenReasons ∧ notifiedApplicant ∧ statesTribunalContestationRightAndDeadline

def delayedReviewSuspendsInterest (daysFromApplicableReviewDeadlineStart : Nat)
    (reviewDecisionStillPending : Prop) : Prop :=
  30 < daysFromApplicableReviewDeadlineStart ∧ reviewDecisionStillPending

/-- Section 504. -/
def tribunalContestationTimely (daysAfterReviewDecisionNotice : Nat)
    (reviewConfirmedPenalty responsiblePartyContests : Prop) : Prop :=
  daysAfterReviewDecisionNotice ≤ 60 ∧ reviewConfirmedPenalty ∧ responsiblePartyContests

inductive TribunalOutcome where
  | confirm | quash

/-- Section 505. -/
def directorOrOfficerSolidarilyLiable (defaultOnPenalty directorOrOfficer provedDueCareAndDiligence :
    Prop) : Prop :=
  defaultOnPenalty ∧ directorOrOfficer ∧ ¬ provedDueCareAndDiligence

/-- Section 506. -/
def legalHypothecSecuresPenalty (responsiblePartyRequiredToPay solidarilyLiableDirectorOrOfficer
    movableOrImmovablePropertyOfThatDebtor : Prop) : Prop :=
  (responsiblePartyRequiredToPay ∨ solidarilyLiableDirectorOrOfficer) ∧
    movableOrImmovablePropertyOfThatDebtor

/-- Section 507. -/
def paymentAgreementOrPaymentAcknowledgesFactsForAnotherActPenalty : Bool := false

/-- Section 508. -/
inductive RecoveryStage where
  | administrativeReviewDeadline | tribunalContestationDeadline | finalTribunalConfirmation

def mayIssueRecoveryCertificate (stage : RecoveryStage) (daysSinceFinalConfirmation : Nat)
    (unpaidInFullOrAgreementBreached applicableReviewOrContestationDeadlineExpired
      authorityBelievesDebtorAttemptingToEvadePayment : Prop) : Prop :=
  unpaidInFullOrAgreementBreached ∧
    (authorityBelievesDebtorAttemptingToEvadePayment ∨
      match stage with
      | .administrativeReviewDeadline | .tribunalContestationDeadline =>
        applicableReviewOrContestationDeadlineExpired
      | .finalTribunalConfirmation => 30 ≤ daysSinceFinalConfirmation)

/-- Section 509. -/
def mayWithholdRefundAfterCertificate (certificateIssued refundOwedByRevenueMinister
    compliesWithTaxAdministrationActSection31 : Prop) : Prop :=
  certificateIssued ∧ refundOwedByRevenueMinister ∧ compliesWithTaxAdministrationActSection31

/-- Section 510. -/
def decisionEnforceableAsFinalJudgment (certificateFiledWithCompetentCourt
    copyOfFinalDecisionStatingDebtFiled : Prop) : Prop :=
  certificateFiledWithCompetentCourt ∧ copyOfFinalDecisionStatingDebtFiled

/-- Section 511. -/
def debtorOwesRecoveryCharge (withinCasesAndConditionsPrescribedByMinisterialRegulation : Prop) :
    Prop :=
  withinCasesAndConditionsPrescribedByMinisterialRegulation

/-- Section 512. -/
def registerInformationPublic (decisionImposingPenaltyFinal : Prop) : Prop :=
  decisionImposingPenaltyFinal

/-- Section 512.1. The dollar cap applies per contravention. -/
def tribunalAdministrativePenaltyPermitted (amount : Nat)
    (factsEstablishViolationOrAidingByActOrOmission : Prop) : Prop :=
  amount ≤ 2000000 ∧ factsEstablishViolationOrAidingByActOrOmission

/-- Sections 512.2–516. Dollar bounds before a possible recidivism adjustment. -/
inductive PenalTier where
  | section512_2 | section513 | section514 | section515 | section516

def fineBounds (tier : PenalTier) (kind : SubjectKind) : Nat × Nat :=
  match tier, kind with
  | .section512_2, .naturalPerson => (2000, 150000)
  | .section512_2, .other => (3000, 200000)
  | .section513, .naturalPerson => (2500, 150000)
  | .section513, .other => (3500, 200000)
  | .section514, .naturalPerson => (3000, 150000)
  | .section514, .other => (7500, 200000)
  | .section515, .naturalPerson => (5000, 150000)
  | .section515, .other => (15000, 200000)
  | .section516, .naturalPerson => (5000, 1500000)
  | .section516, .other => (30000, 2000000)

def residualOffenceEstablished (specialProvisionApplies requiredInformationFailureOrRefusal
    contraventionOfAct : Prop) : Prop :=
  ¬ specialProvisionApplies ∧ (requiredInformationFailureOrRefusal ∨ contraventionOfAct)

def section513OffenceEstablished (breachedSection488Or490 coveredSecretaryOrRepresentative
    withheldRequiredDeclarationOrDestroyedOrFalsified : Prop) : Prop :=
  breachedSection488Or490 ∨
    (coveredSecretaryOrRepresentative ∧ withheldRequiredDeclarationOrDestroyedOrFalsified)

inductive Section514Ground where
  | requestUnderSection54 | policyholderDealingUnderSection59 | dismissalUnderSection121
  | noticeUnderSection139Or153Or154

inductive Section515Ground where
  | capitalMaintenance | unauthorizedInsurerRepresentation | requiredAuthorizationMissing
  | knowinglyFalseInformationOrDocument | hindranceOrAttemptedHindrance

inductive Section516Ground where
  | breachOfOrder | continuedBusinessDespiteAuthorizationDecision
  | falseOrMisleadingClientInformation | qualifyingFraudParticipationOrAttempt
  | unlawfulInsurerDissolutionOrLiquidation | directorAssentOrLiquidatorAgreement

def section516MaximumPrisonMonths (kind : SubjectKind) (ground : Section516Ground) : Option Nat :=
  match kind, ground with
  | .other, _ | _, .unlawfulInsurerDissolutionOrLiquidation => none
  | .naturalPerson, _ => some 18

/-- Section 517, fine cap. Any applicable imprisonment provision is separate. -/
def regulatoryFineWithinSection516Maximum (kind : SubjectKind) (amount : Nat) : Prop :=
  amount ≤ (fineBounds .section516 kind).2

/-- Section 518. The prior finding must be in the prescribed period before
the subsequent offence. Calendar computation is supplied by the caller. -/
def priorFindingWindowYears (priorMinimumWasSection516 : Bool) : Nat :=
  if priorMinimumWasSection516 then 5 else 2

def recidivismIncreaseApplies (prosecutorRequests priorFindingWithinApplicableWindow : Prop)
    (priorBaseMinimum subsequentBaseMinimum : Nat) : Prop :=
  prosecutorRequests ∧ priorFindingWithinApplicableWindow ∧ subsequentBaseMinimum ≤ priorBaseMinimum

def repeatFineBounds (baseBounds : Nat × Nat) (priorOffenceSanctionedAsRecidivism : Bool) :
    Nat × Nat :=
  let multiplier := if priorOffenceSanctionedAsRecidivism then 3 else 2
  (multiplier * baseBounds.1, multiplier * baseBounds.2)

/-- The first component is calendar years, the second is days subtracted. -/
def repeatMaximumImprisonmentYearsLessDays : Nat × Nat := (5, 1)

end QuebecLaw.Insurers.AdministrativePenaltiesAndOffences
