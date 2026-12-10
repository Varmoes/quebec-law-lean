import Std

namespace QuebecLaw.FinancialCooperatives.PenaltyRecoveryAndProsecution

/-- Section 601.19. Supply the legally established liability of the party
or applicable solidarily liable officer, manager or director. -/
def penaltySecuredByLegalHypothec (responsiblePartyOwesPenalty
    officerManagerOrDirectorSolidarilyLiable propertyOfThatDebtor : Prop) : Prop :=
  (responsiblePartyOwesPenalty ∨ officerManagerOrDirectorSolidarilyLiable) ∧ propertyOfThatDebtor

/-- Section 601.20. -/
def paymentAgreementAcknowledgesFactsForAnotherActPenalty : Bool := false

/-- Section 601.21. -/
inductive RecoveryRoute where
  | initialReviewDeadline | tribunalContestationDeadline | finalTribunalConfirmation

def mayIssueRecoveryCertificate (route : RecoveryRoute) (daysSinceFinalConfirmation : Nat)
    (fullPaymentMissingOrPaymentAgreementBreached applicableOrdinaryDeadlineExpired
      authorityBelievesDebtorAttemptingToEvadePayment : Prop) : Prop :=
  fullPaymentMissingOrPaymentAgreementBreached ∧
    (authorityBelievesDebtorAttemptingToEvadePayment ∨
      match route with
      | .initialReviewDeadline | .tribunalContestationDeadline => applicableOrdinaryDeadlineExpired
      | .finalTribunalConfirmation => 30 ≤ daysSinceFinalConfirmation)

def recoveryCertificateContentsComply (statesDebtorName statesDebtorAddress statesDebtAmount : Prop) :
    Prop :=
  statesDebtorName ∧ statesDebtorAddress ∧ statesDebtAmount

/-- Section 601.22. -/
def refundWithholdingPermitted (certificateIssued revenueMinisterOwesDebtorRefund
    taxAdministrationActSection31Satisfied : Prop) : Prop :=
  certificateIssued ∧ revenueMinisterOwesDebtorRefund ∧ taxAdministrationActSection31Satisfied

def withholdingInterruptsPrescription (statutoryWithholdingOccurred : Prop) : Prop :=
  statutoryWithholdingOccurred

/-- Section 601.23. -/
def decisionBecomesEnforceableAsFinalJudgment (certificateFiledWithCompetentCourt
    finalDecisionCopyStatingDebtFiled : Prop) : Prop :=
  certificateFiledWithCompetentCourt ∧ finalDecisionCopyStatingDebtFiled

/-- Section 601.24. -/
def recoveryChargeOwing (caseAndConditionsPrescribedByMinisterialRegulationApply : Prop) : Prop :=
  caseAndConditionsPrescribedByMinisterialRegulationApply

/-- Section 601.25. -/
def penaltyRegisterInformationPublic (penaltyDecisionFinal : Prop) : Prop := penaltyDecisionFinal

/-- Section 601.26. -/
def tribunalMayImposeAdministrativePenalty (amount : Nat)
    (factsEstablishViolationOrParticipationByActOrOmission : Prop) : Prop :=
  amount ≤ 2000000 ∧ factsEstablishViolationOrParticipationByActOrOmission

/-- Section 602. -/
inductive Section602Ground where
  | section18Paragraph2 | section21 | section28Paragraph1 | section28Paragraph2
  | section51 | section52 | section135Paragraph1 | section135Paragraph2 | section136 | section144

/-- Section 603. -/
def falseCapacityOffence (legalPerson falselyRepresentsItselfAsGovernedInstitution : Prop) : Prop :=
  legalPerson ∧ falselyRepresentsItselfAsGovernedInstitution

/-- Section 604. -/
def informationOmissionOffence (lawRequiresFurnishing omittedOrRefused : Prop) : Prop :=
  lawRequiresFurnishing ∧ omittedOrRefused

/-- Section 605. -/
def falseRequiredMaterialOffence (requiredUnderAct furnishedToCoveredRecipient
    knowsFalseOrMisleading : Prop) : Prop :=
  requiredUnderAct ∧ furnishedToCoveredRecipient ∧ knowsFalseOrMisleading

/-- Section 606. -/
def missingStatutoryRecordOffence (omittedOrRefusedRequiredBookOrRegister
    omittedOrRefusedRequiredEntry : Prop) : Prop :=
  omittedOrRefusedRequiredBookOrRegister ∨ omittedOrRefusedRequiredEntry

/-- Section 607. -/
def falseStatutoryEntryOffence (madeEntryRequiredByAct knownFalseOrMisleading : Prop) : Prop :=
  madeEntryRequiredByAct ∧ knownFalseOrMisleading

/-- Section 608. -/
def hindranceOffence (hinderedPerson carryingOutStatutoryInspectionAuditExaminationOrInvestigation :
    Prop) : Prop :=
  hinderedPerson ∧ carryingOutStatutoryInspectionAuditExaminationOrInvestigation

/-- Section 609. -/
def coveredOrderSections : List Nat := [23, 443, 453, 567, 569, 571]

def authorityOrderBreachOffence (sectionNumber : Nat) (authorityIssuedOrder failedToComply : Prop) :
    Prop :=
  sectionNumber ∈ coveredOrderSections ∧ authorityIssuedOrder ∧ failedToComply

/-- Section 610. -/
inductive ProhibitedCreditRecipient where
  | knownOfficerOrManager | knownNaturalPersonOrGroupWithEconomicTie
  | knownOfficerOfSameFinancialGroupLegalPerson

def prohibitedCreditOffence (_recipient : ProhibitedCreditRecipient)
    (cooperativeExtendedCreditInBreachOfSection130 : Prop) : Prop :=
  cooperativeExtendedCreditInBreachOfSection130

/-- Section 611. Apply the penalty prescribed for the aided or induced offence. -/
def accessoryOffence (aidedAbettedCounselledAllowedAuthorizedOrCommandedByActOrOmission
    anotherPersonCommittedRelevantOffence : Prop) : Prop :=
  aidedAbettedCounselledAllowedAuthorizedOrCommandedByActOrOmission ∧
    anotherPersonCommittedRelevantOffence

/-- Section 611.1. At least one qualifying dealing or fraud ground. -/
def falseClientInformationOrFraudOffence (misleadingClientMaterial
    involvedOrAttemptedInvolvementInFraud knewOrShouldReasonablyKnow : Prop) : Prop :=
  misleadingClientMaterial ∨ (involvedOrAttemptedInvolvementInFraud ∧ knewOrShouldReasonablyKnow)

/-- Section 611.2. The input bounds are the natural-person fines for the offence. -/
def directorOrOfficerFineBounds (naturalPersonBounds : Nat × Nat) : Nat × Nat :=
  (2 * naturalPersonBounds.1, 2 * naturalPersonBounds.2)

/-- Section 611.3. Supply elapsed days for the actual continuing offence. -/
def continuingOffenceCount (daysOfOffence : Nat) : Nat := daysOfOffence

/-- Section 612. The fourth tier has a separate imprisonment ceiling. -/
inductive FineTier where
  | residualOrSection604 | enumeratedParagraph2OrRegulatoryOffence
  | sections603_605_608 | sections609_611_1

inductive SubjectKind where
  | naturalPerson | other

def fineBounds (tier : FineTier) (kind : SubjectKind) : Nat × Nat :=
  match tier, kind with
  | .residualOrSection604, .naturalPerson => (2000, 150000)
  | .residualOrSection604, .other => (3000, 200000)
  | .enumeratedParagraph2OrRegulatoryOffence, .naturalPerson => (2500, 150000)
  | .enumeratedParagraph2OrRegulatoryOffence, .other => (3500, 200000)
  | .sections603_605_608, .naturalPerson => (5000, 150000)
  | .sections603_605_608, .other => (15000, 200000)
  | .sections609_611_1, .naturalPerson => (5000, 1500000)
  | .sections609_611_1, .other => (30000, 2000000)

def baseMaximumPrisonMonths : FineTier → Option Nat
  | .sections609_611_1 => some 18
  | _ => none

/-- Section 613. -/
def repeatFindingWindowYears (priorMinimumFromSection612Paragraph4 : Bool) : Nat :=
  if priorMinimumFromSection612Paragraph4 then 5 else 2

def repeatFineBounds (baseBounds : Nat × Nat) (priorOffenceSanctionedAsRepeat : Bool) : Nat × Nat :=
  let multiplier := if priorOffenceSanctionedAsRepeat then 3 else 2
  (multiplier * baseBounds.1, multiplier * baseBounds.2)

def repeatPenaltyMayApply (prosecutorRequests priorFindingWithinApplicableWindow : Prop)
    (priorMinimum subsequentMinimum : Nat) : Prop :=
  prosecutorRequests ∧ priorFindingWithinApplicableWindow ∧ subsequentMinimum ≤ priorMinimum

/-- The first value is elapsed years before subtraction, the second the number of days subtracted. -/
def repeatMaximumPrisonYearsLessDays : Nat × Nat := (5, 1)

/-- Section 613.1. The numbered interval uses whole sections 602–611. -/
def authorityMayInstituteProceeding (sectionNumber : Nat)
    (section612FirstParagraphOffence : Prop) : Prop :=
  (602 ≤ sectionNumber ∧ sectionNumber ≤ 611) ∨ section612FirstParagraphOffence

/-- Section 613.2. -/
def courtFinePayableToAuthority (authorityConductedProsecution : Prop) : Prop :=
  authorityConductedProsecution

/-- Section 613.3. Each duration is computed from its own statutory trigger. -/
def specialProsecutionTimingSatisfied (offenceCoveredBySection613_3
    withinThreeYearsFromRecordOpening noMoreThanFiveYearsFromOffence : Prop) : Prop :=
  offenceCoveredBySection613_3 ∧ withinThreeYearsFromRecordOpening ∧ noMoreThanFiveYearsFromOffence

def certificateConclusiveForOpeningDate (secretaryCertificateStatesOpeningDate
    contraryEvidence : Prop) : Prop :=
  secretaryCertificateStatesOpeningDate ∧ ¬ contraryEvidence

end QuebecLaw.FinancialCooperatives.PenaltyRecoveryAndProsecution
