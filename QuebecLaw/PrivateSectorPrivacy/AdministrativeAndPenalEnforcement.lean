import Std.Internal.Rat

namespace QuebecLaw.PrivateSectorPrivacy.AdministrativeAndPenalEnforcement

open Std.Internal (Rat mkRat)

/-- Sections 85–87. Inquiry powers exclude imprisonment; order enforceability and
contestation follow distinct incorporated procedures. -/
def inquiryPowerAvailable (commissionOrAuthorizedInquirer inquiryPower wouldOrderImprisonment :
    Prop) : Prop :=
  commissionOrAuthorizedInquirer ∧ inquiryPower ∧ ¬ wouldOrderImprisonment

def oversightOrderEnforceable (issuedByOversightDivision section58ExecutionRequirementsMet :
    Prop) : Prop :=
  issuedByOversightDivision ∧ section58ExecutionRequirementsMet

def oversightOrderContestationAvailable (directlyInterested oversightDivisionOrder
    sections61To69RequirementsMet : Prop) : Prop :=
  directlyInterested ∧ oversightDivisionOrder ∧ sections61To69RequirementsMet

/-- Section 88. Dates use the June 14 first deadline and five-year cadence. -/
def firstImplementationReportDeadline : Nat := 20260614
def reportingIntervalYears : Nat := 5

def ministerTablingTimely (daysFromReceiptOrResumption : Nat) : Prop :=
  daysFromReceiptOrResumption ≤ 15

/-- Section 89. Committee may hear interested persons and bodies in the year after tabling. -/
def committeeExaminationRequirementMet (designatedCommittee examinedAmendmentAdvisability
    heardInterestedRepresentations withinYearAfterTabling : Prop) : Prop :=
  designatedCommittee ∧ examinedAmendmentAdvisability ∧ heardInterestedRepresentations ∧
    withinYearAfterTabling

inductive RegulatoryPurpose where
  | commissionFees | feeExemption | incidentNotice | incidentRegister
  | anonymizationCriteria | recoveryCharge | personalInformationAgentRegistrationFee
  deriving DecidableEq

/-- Section 90. The Government must first obtain Commission advice. -/
def regulationAuthorized (governmentActing commissionAdviceObtained : Prop)
    (_purpose : RegulatoryPurpose) : Prop :=
  governmentActing ∧ commissionAdviceObtained

inductive AdministrativeFailure where
  | disclosureNotice | unlawfulInformationHandling | incidentReporting | securityMeasures
  | automatedDecisionInformationOrObservations | informationAgentProvision
  deriving DecidableEq

/-- Section 90.1. Undertaking protection applies to its covered acts or omissions. -/
def undertakingBarsPenalty (enterpriseOperator commissionAccepted complied
    coversActsOrOmissions : Prop) : Prop :=
  enterpriseOperator ∧ commissionAccepted ∧ complied ∧ coversActsOrOmissions

def penaltyImposerAuthorized (designatedByCommission memberOfAnyDivision : Prop) : Prop :=
  designatedByCommission ∧ ¬ memberOfAnyDivision

inductive AdministrativeCriteria where
  | natureSeriousnessRepetitionDuration | sensitivity | personsAffectedAndRisk
  | remediationOrMitigation | cooperation | restitution | abilityToPay
  deriving DecidableEq

/-- Section 90.2. Criteria are considered through the published framework. -/
def penaltyFrameworkContentsMet (developedAndPublic statesPurpose statesCriteria
    statesPriorityForPenalProceedings statesOtherTerms : Prop) : Prop :=
  developedAndPublic ∧ statesPurpose ∧ statesCriteria ∧
    statesPriorityForPenalProceedings ∧ statesOtherTerms

/-- Sections 90.3–90.4. Noncompliance notice precedes a penalty and is coupled with
an opportunity for observations and documents. -/
def noncomplianceNoticeMayIssue (failureWithin90_1 : Prop) : Prop := failureWithin90_1

def priorPenaltyProcessConforms (noticeWarnsOfPossibleSanctions noticeNotifiedBeforePenalty
    opportunityToSubmitObservationsAndDocuments : Prop) : Prop :=
  noticeWarnsOfPossibleSanctions ∧ noticeNotifiedBeforePenalty ∧
    opportunityToSubmitObservationsAndDocuments

structure ClaimNoticeContents where
  amountAndReasons : Prop
  statesInterestStartingTime : Prop
  statesReviewRight : Prop
  statesCourtContestRightAndTimeLimit : Prop
  statesRecoveryProcedureAndCertificateEffects : Prop
  warnsOfPossiblePenalProceedings : Prop

/-- Section 90.5. Notification imposes the penalty and interrupts recovery prescription. -/
def claimNoticeConforms (facts : ClaimNoticeContents) : Prop :=
  facts.amountAndReasons ∧ facts.statesInterestStartingTime ∧ facts.statesReviewRight ∧
    facts.statesCourtContestRightAndTimeLimit ∧ facts.statesRecoveryProcedureAndCertificateEffects ∧
    facts.warnsOfPossiblePenalProceedings

def interestCanBeginAfterNotice (daysSinceNotification : Nat) : Prop := 31 ≤ daysSinceNotification

/-- Sections 90.6–90.7. Review is written and heard by a member assigned to oversight. -/
def penaltyReviewRequestConforms (submittedInWritingToCommission : Prop)
    (daysSinceClaimNotification : Nat) : Prop :=
  submittedInWritingToCommission ∧ daysSinceClaimNotification ≤ 30

def reviewProcessConforms (reviewedByAssignedOversightMember handledPromptly
    observationAndDocumentOpportunity : Prop) : Prop :=
  reviewedByAssignedOversightMember ∧ handledPromptly ∧ observationAndDocumentOpportunity

inductive PenaltyReviewDisposition where
  | confirm | quash | vary
  deriving DecidableEq

/-- Section 90.8. Elapsed days use the request receipt or the expiry of additional
time granted, whichever is statutorily applicable. -/
def reviewDecisionNoticeConforms (writtenClearConciseReasoned applicantNotified
    statesCourtContestRightAndTimeLimit : Prop) : Prop :=
  writtenClearConciseReasoned ∧ applicantNotified ∧ statesCourtContestRightAndTimeLimit

def penaltyInterestSuspendedForDelay (applicableElapsedDays : Nat) (decisionNotYetRendered :
    Prop) : Prop :=
  30 < applicableElapsedDays ∧ decisionNotYetRendered

/-- Section 90.9. A confirming or varying decision can be contested in court. -/
def courtContestationAvailable (decision : PenaltyReviewDisposition)
    (daysSinceReviewDecisionNotification : Nat) : Prop :=
  decision ≠ .quash ∧ daysSinceReviewDecisionNotification ≤ 30

/-- Sections 90.10–90.11. The latter bar requires identity of provision, day and facts. -/
def administrativePenaltyTimely (withinTwoYearsOfFailure : Prop) : Prop :=
  withinTwoYearsOfFailure

def priorPenalStatementBarsPenalty (statementAlreadyServed sameProvision sameDay sameFacts :
    Prop) : Prop :=
  statementAlreadyServed ∧ sameProvision ∧ sameDay ∧ sameFacts

/-- Section 90.12. Monetary input and output are dollars, before currency rounding. -/
def maximumAdministrativePenalty (naturalPerson : Bool) (priorFiscalWorldwideTurnover : Nat) :
    Rat :=
  if naturalPerson then 50000
  else
    let percent := mkRat (Int.ofNat priorFiscalWorldwideTurnover) 50
    if percent ≤ 10000000 then 10000000 else percent

/-- Section 90.13. No deemed factual admission for penal or other administrative proceedings. -/
def paymentOrAgreementDoesNotAcknowledgeFacts (paymentOrAgreement
    penalOrOtherAdministrativePenaltyProceeding : Prop) : Prop :=
  paymentOrAgreement ∧ penalOrOtherAdministrativePenaltyProceeding

/-- Section 90.14. Relevant expiry depends on the actual review or appeal path. -/
def recoveryCertificateMayIssue (balanceUnpaidOrPaymentAgreementBreached
    applicableReviewContestOrCourtPeriodExpired commissionConsidersAttemptToEvadePayment :
    Prop) : Prop :=
  balanceUnpaidOrPaymentAgreementBreached ∧
    (applicableReviewContestOrCourtPeriodExpired ∨ commissionConsidersAttemptToEvadePayment)

def recoveryCertificateContentsConform (debtorName address debtAmount : Prop) : Prop :=
  debtorName ∧ address ∧ debtAmount

/-- Sections 90.15–90.17. Revenue offset, filing as judgment, and regulatory recovery charge. -/
def fiscalRefundMustBeAllocated (certificateIssued refundOwedUnderFiscalLaw
    allocationUnderTaxAdministrationSection31 : Prop) : Prop :=
  certificateIssued ∧ refundOwedUnderFiscalLaw ∧ allocationUnderTaxAdministrationSection31

def debtDecisionEnforceableAsJudgment (certificateFiledInCompetentCourt
    amountStatedInFiledFinalDecisionCopy : Prop) : Prop :=
  certificateFiledInCompetentCourt ∧ amountStatedInFiledFinalDecisionCopy

def recoveryChargeRequired (applicableRegulatoryCase regulatoryConditionsMet : Prop) : Prop :=
  applicableRegulatoryCase ∧ regulatoryConditionsMet

inductive PenalOffence where
  | unlawfulInformationHandling | incidentReporting | section8_4Prohibition | securityMeasures
  | unlawfulIdentification | informationAgentProvision | obstructionOfCommission
  | section81_1 | failureToComplyWith81_3Demand | commissionOrderNoncompliance
  deriving DecidableEq

/-- Sections 91 and 92.1. Duplication applies to both bounds after a subsequent offence. -/
def basePenalFineBounds (naturalPerson : Bool) (priorFiscalWorldwideTurnover : Nat) :
    Nat × Rat :=
  if naturalPerson then (5000, 100000)
  else
    let percent := mkRat (Int.ofNat priorFiscalWorldwideTurnover) 25
    (15000, if percent ≤ 25000000 then 25000000 else percent)

def penalFineBounds (naturalPerson subsequentOffence : Bool)
    (priorFiscalWorldwideTurnover : Nat) : Nat × Rat :=
  let (minimum, maximum) := basePenalFineBounds naturalPerson priorFiscalWorldwideTurnover
  if subsequentOffence then (minimum * 2, maximum * 2) else (minimum, maximum)

/-- Sections 92 and 92.2. Commission authority incorporates the penal procedure provision. -/
def commissionMayProsecute (offenceUnderDivision article10RequirementsMet : Prop) : Prop :=
  offenceUnderDivision ∧ article10RequirementsMet

def penalProceedingTimely (withinFiveYearsOfOffence : Prop) : Prop :=
  withinFiveYearsOfOffence

inductive PenalSentencingFactor where
  | natureSeriousnessRepetitionDuration | sensitivity | intentNegligenceOrRecklessness
  | foreseeabilityOrWarnings | concealmentOrFailureToMitigate | preventiveMeasures
  | expectedFinancialGainOrSavings | personsAndRiskOfInjury
  deriving DecidableEq

/-- Section 92.3. Listed factors guide sentencing, without an exhaustive list or weights. -/
def judgeConsidersPenalFactor (determiningPenalty : Prop)
    (_factor : PenalSentencingFactor) : Prop :=
  determiningPenalty

/-- Section 93. Party responsibility is tied to an offence by a legal person. -/
def representativeIsPartyToOffence (legalPersonCommittedOffence qualifyingRole
    orderedAuthorizedOrConsented : Prop) : Prop :=
  legalPersonCommittedOffence ∧ qualifyingRole ∧ orderedAuthorizedOrConsented

/-- Section 93.1. Punitive damages are mandatory only when all statutory gates are met. -/
def punitiveDamagesMinimum (unlawfulInfringementOfCoveredRight injuryCaused
    intentionalOrGrossFault : Bool) : Option Nat :=
  if unlawfulInfringementOfCoveredRight && injuryCaused && intentionalOrGrossFault
  then some 1000 else none

end QuebecLaw.PrivateSectorPrivacy.AdministrativeAndPenalEnforcement
