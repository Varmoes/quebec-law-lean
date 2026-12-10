namespace QuebecLaw.ConsumerProtection.AdministrativePenaltyReview

/-- Section 281. Repeat offences double the penalty amounts. -/
def fineMultiplier (repeatOffence : Bool) : Nat := if repeatOffence then 2 else 1

def personAmount (naturalPerson : Bool) (naturalPersonCents : Nat) : Nat :=
  if naturalPerson then naturalPersonCents else 2 * naturalPersonCents

def fixedFineWithinBounds (naturalPerson repeatOffence : Bool)
    (minimumForNaturalPerson maximumForNaturalPerson fineCents : Nat) : Prop :=
  fineMultiplier repeatOffence * personAmount naturalPerson minimumForNaturalPerson ≤ fineCents ∧
    fineCents ≤ fineMultiplier repeatOffence * personAmount naturalPerson maximumForNaturalPerson


/-- Section 276.4. Two-year limitation runs from failure, or President's observation after false representations. -/
def penaltyWithinLimitation
    (falseRepresentationsToPresident withinTwoYearsOfFailure withinTwoYearsOfPresidentNotingFailure : Prop) : Prop :=
  (falseRepresentationsToPresident ∧ withinTwoYearsOfPresidentNotingFailure) ∨ (¬ falseRepresentationsToPresident ∧ withinTwoYearsOfFailure)

/-- Section 276.5. Prior service of offence statement bars duplicative penalty only when person and all three identity conditions match. -/
def priorOffenceNoticeBarsPenalty
    (servedOnSameResponsiblePerson sameProvision sameDay sameFacts : Prop) : Prop :=
  servedOnSameResponsiblePerson ∧ sameProvision ∧ sameDay ∧ sameFacts

/-- Section 276.6. Required notification and notice contents; interest starts on day 31 after notice. -/
def noticeOfClaimCompliant
    (notified amountAndDueDate reasons interestStart tribunalRightAndDeadline : Prop) : Prop :=
  notified ∧ amountAndDueDate ∧ reasons ∧ interestStart ∧ tribunalRightAndDeadline

/-- Section 276.7. Director/officer solidary liability and due care and diligence defence. -/
def officerSolidaryLiability
    (unpaidPenalty directorOrOfficer establishedDueCareAndDiligence : Prop) : Prop :=
  unpaidPenalty ∧ directorOrOfficer ∧ ¬ establishedDueCareAndDiligence

/-- Section 276.8. Legal hypothec on debtor's movable or immovable property. -/
def legalHypothecSecuresPenalty
    (debtorOwnsProperty debtorIsResponsiblePayerOrSolidaryOfficer : Prop) : Prop :=
  debtorOwnsProperty ∧ debtorIsResponsiblePayerOrSolidaryOfficer

/-- Section 276.9. Payment agreement permitted; agreement or payment alone is not acknowledgement in specified proceedings. -/
def paymentAgreementAvailable
    (debtorAndPresidentAgree : Prop) : Prop :=
  debtorAndPresidentAgree

/-- Section 276.10. Authorizes filing upon default; filing effect modeled below. -/
def decisionFilingAvailable
    (failedToPayFullAmount failedToAdhereToPaymentAgreement : Prop) : Prop :=
  failedToPayFullAmount ∨ failedToAdhereToPaymentAgreement

/-- Section 276.11. Recovery charges when statutory role and prescribed case and conditions are met. -/
def recoveryChargesPayable
    (debtor prescribedCase prescribedConditions : Prop) : Prop :=
  debtor ∧ prescribedCase ∧ prescribedConditions

/-- Section 277. Offence-class fine bands differentiated by natural-person status and recidivism. -/
def section277FineWithinBounds
    (listedAndOperativeViolation : Prop) (naturalPerson repeatOffence : Bool) (fineCents : Nat) : Prop :=
  listedAndOperativeViolation ∧ fixedFineWithinBounds naturalPerson repeatOffence 150000 3750000 fineCents

/-- Section 278. Distinct minima, greater of fixed maximum and 5% of prior-year worldwide turnover, with repeat-offence multiplier. -/
def section278FineWithinBounds
    (listedOperativeViolationOrOrderBreach : Prop) (naturalPerson repeatOffence : Bool) (worldwideTurnoverCents fineCents : Nat) : Prop :=
  listedOperativeViolationOrOrderBreach ∧ fineMultiplier repeatOffence * personAmount naturalPerson 250000 ≤ fineCents ∧ (fineCents ≤ fineMultiplier repeatOffence * personAmount naturalPerson 6250000 ∨ 100 * fineCents ≤ fineMultiplier repeatOffence * 5 * worldwideTurnoverCents)

/-- Section 279. Fine bands for enumerated enforcement offences, differentiated by person type and recidivism. -/
def section279FineWithinBounds
    (qualifyingOffence : Prop) (naturalPerson repeatOffence : Bool) (fineCents : Nat) : Prop :=
  qualifyingOffence ∧ fixedFineWithinBounds naturalPerson repeatOffence 350000 8750000 fineCents

/-- Section 280. Residual fine bands for Act violations beyond §§277–279. -/
def residualFineWithinBounds
    (violationOutside277To279 : Prop) (naturalPerson repeatOffence : Bool) (fineCents : Nat) : Prop :=
  violationOutside277To279 ∧ fixedFineWithinBounds naturalPerson repeatOffence 60000 1500000 fineCents

/-- Section 281. Double qualifying fines for subsequent offences; numeric implementation used by §§277–280. -/
def fineAmountsDoubled
    (withinStatutoryOrRegulatoryScope secondOrSubsequent : Prop) : Prop :=
  withinStatutoryOrRegulatoryScope ∧ secondOrSubsequent

/-- Section 282. Sentencing factors and reasons when aggravator present despite minimum fine. -/
def sentencingConsiderationsCompliant
    (considersListedFactors aggravatingFactor imposedMinimum reasonsGiven : Prop) : Prop :=
  considersListedFactors ∧ ((aggravatingFactor ∧ imposedMinimum) → reasonsGiven)

/-- Section 282.1. Presumption for listed affiliate roles, subject to diligence and beneficiary control defences; partnership and association presumption below. -/
def offencePresumed
    (principalCommittedOffence coveredRole dueDiligence ultimateBeneficiary provedNoInfluenceEnablingControl : Prop) : Prop :=
  principalCommittedOffence ∧ coveredRole ∧ ¬ dueDiligence ∧ ¬ (ultimateBeneficiary ∧ provedNoInfluenceEnablingControl)

/-- Section 283. Purposeful aid or specified encouragement triggers offence participation and same penalty. -/
def partyToOffence
    (aidsByPurposefulActOrOmission advisesEncouragesOrIncites : Prop) : Prop :=
  aidsByPurposefulActOrOmission ∨ advisesEncouragesOrIncites

/-- Section 276.6. Interest is charged starting on the thirty-first day after notice. -/
def claimBearsInterest (daysAfterNotification : Nat) : Prop := 31 ≤ daysAfterNotification

/-- Section 276.9. An agreement or payment alone does not admit the facts. -/
def paymentIsNotAcknowledgement (agreementOrPayment penalOrAdministrativePenaltyProceeding : Prop) :
    Prop :=
  agreementOrPayment ∧ penalOrAdministrativePenaltyProceeding

/-- Section 276.10. Filing makes the decision enforceable as a final judgment. -/
def decisionEnforceableAsFinalJudgment (validDecisionFiledInCompetentCourt : Prop) : Prop :=
  validDecisionFiledInCompetentCourt

/-- Section 282.1. Director presumption for non-special partners and association members. -/
def presumedDirector (nonSpecialPartner associationMember contraryAppointmentEvidence : Prop) :
    Prop :=
  (nonSpecialPartner ∨ associationMember) ∧ ¬ contraryAppointmentEvidence

end QuebecLaw.ConsumerProtection.AdministrativePenaltyReview
