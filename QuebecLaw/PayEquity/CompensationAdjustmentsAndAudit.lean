namespace QuebecLaw.PayEquity

inductive EquityActor where
  | employer
  | committee
  deriving DecidableEq, Repr

def responsibleEquityActor (hasCommittee : Bool) : EquityActor :=
  if hasCommittee then .committee else .employer

/-- Sections 61–64. Job classification, the earning curve, and covering all female classes
are inputs. The individual branch selects the comparator rule. -/
inductive GapValuationMethod where
  | overall
  | individual
  | other

def gapValuationMethodAllowed (method : GapValuationMethod)
    (prescribed authorized applicationByResponsibleActor includesAllFemaleClasses : Prop) :
    Prop :=
  includesAllFemaleClasses ∧
    match method with
    | .overall | .individual => True
    | .other => prescribed ∨ (authorized ∧ applicationByResponsibleActor)

def overallComparison (comparesEachFemaleClass usesCurveOfAllMaleClasses : Prop) : Prop :=
  comparesEachFemaleClass ∧ usesCurveOfAllMaleClasses

inductive IndividualComparator where
  | sameValue
  | averageSameValue
  | proportionalClosestValue
  deriving DecidableEq, Repr

def individualComparator (hasEqualValueComparator hasMultipleEqualValueWithDifferentPay : Bool) :
    IndividualComparator :=
  if hasEqualValueComparator then
    if hasMultipleEqualValueWithDifferentPay then .averageSameValue else .sameValue
  else .proportionalClosestValue

/-- Sections 65–66 and 76.1.1. Test availability across the compared classes separately for
each flexible pay or pecuniary benefit item. -/
def includeUnequallyAvailableItem (isQualifyingItem equallyAvailable : Prop) : Prop :=
  isQualifyingItem ∧ ¬ equallyAvailable

inductive CompensationDifferenceFactor where
  | seniority
  | fixedDurationAssignment
  | region
  | skilledWorkerShortage
  | temporaryProtectionAfterReclassificationOrDemotion
  | temporaryProtectionAfterIntegrationInSection3EnterpriseDueToReorganization
  | specialDisabilityArrangement
  | missingBenefitDueToTemporaryCasualOrSeasonalJob

/-- Section 67 and the audit cross-reference in section 76.1.1. The protected-pay inputs
include the purpose of preventing disadvantage under the new rate or scale. -/
def excludedCompensationDifference (factor : CompensationDifferenceFactor)
    (discriminatoryApplication temporaryProtectionWithReasonableCatchUp : Prop) : Prop :=
  match factor with
  | .seniority | .region => ¬ discriminatoryApplication
  | .temporaryProtectionAfterReclassificationOrDemotion
  | .temporaryProtectionAfterIntegrationInSection3EnterpriseDueToReorganization =>
      temporaryProtectionWithReasonableCatchUp
  | _ => True

/-- Sections 68–69. The committee determines adjustments where present. The employer sets
payment terms after the applicable consultation. -/
def adjustmentDetermination (eliminatesDifferences : Prop) : Prop :=
  eliminatesDifferences

def adjustmentPaymentTerms (byEmployer consultationApplies wasConsulted : Prop) : Prop :=
  byEmployer ∧ (consultationApplies → wasConsulted)

/-- Sections 70 and 72. Extension is separate from the ordinary four-year cap. -/
def ordinaryAdjustmentSpread (years : Nat) (annual equalAmounts : Prop) : Prop :=
  years ≤ 4 ∧ annual ∧ equalAmounts

def adjustmentExtensionAllowed (additionalYears : Nat)
    (inabilityShown commissionAuthorized commissionConditionsMet : Prop) : Prop :=
  additionalYears ≤ 3 ∧ inabilityShown ∧ commissionAuthorized ∧ commissionConditionsMet

def commissionMayOrderPaymentOrResetTerms (reasonableGroundsFinancialImprovement : Prop) :
    Prop :=
  reasonableGroundsFinancialImprovement

/-- Section 71. Due dates for determination and plan completion are supplied. -/
def initialAdjustmentDueDay (employees planCompletionDue adjustmentDeterminationDue : Nat) :
    Nat :=
  if employees < 50 then adjustmentDeterminationDue else planCompletionDue

def overdueAdjustmentInterestStart (dueDay : Nat) (unpaidWhenDue : Bool) : Option Nat :=
  if unpaidWhenDue then some dueDay else none

/-- Sections 73 and 76.5.2. Flexible pay and pecuniary benefits are remuneration; the audit
lump sum is excluded from the latter rule. -/
def prohibitedEquityReduction (forEquity currentEmployee reducesRemuneration : Prop) : Prop :=
  forEquity ∧ currentEmployee ∧ reducesRemuneration

def prohibitedAuditReduction (forEquity currentEmployee reducesRemunerationOtherThanLumpSum :
    Prop) : Prop :=
  prohibitedEquityReduction forEquity currentEmployee reducesRemunerationOtherThanLumpSum

/-- Sections 74 and 76.6. For the maintenance lump sum, incorporation is limited to remedies
on nonpayment. -/
def adjustmentDeemedEmploymentTerm (femaleClass adjustmentComplies : Prop) : Prop :=
  femaleClass ∧ adjustmentComplies

def auditLumpSumDeemedTermForRemedy (qualifyingLumpSum paymentDefault forRemedy : Prop) : Prop :=
  qualifyingLumpSum ∧ paymentDefault ∧ forRemedy

/-- Sections 75–76 and 76.3–76.4. Dates are days on a common timeline. -/
def equityPostingDurationDays : Nat := 60

def planResultsPosting (dated prominent accessible statesRightsAndTiming secondStagePosting
    includesValuationMethod includesCopyOfFirstPosting : Prop) : Prop :=
  dated ∧ prominent ∧ accessible ∧ statesRightsAndTiming ∧
    (secondStagePosting → includesValuationMethod ∧ includesCopyOfFirstPosting)

def employeeResponseWindow (posting response : Nat) (written : Prop) : Prop :=
  posting ≤ response ∧ response ≤ posting + 60 ∧ written

def equityFollowUpDeadline (firstPosting : Nat) : Nat :=
  firstPosting + 60 + 30

def planFollowUpContent (dated indicatesAmendmentsOrTheirAbsence noCommittee
    statesRemedies96_1_97_99TimeAndForm statesRemedy101 : Prop) : Prop :=
  dated ∧ indicatesAmendmentsOrTheirAbsence ∧
    (noCommittee → statesRemedies96_1_97_99TimeAndForm) ∧ statesRemedy101

/-- Section 76.1. A missing or late posting uses its due date as the anchor. A simultaneous
audit uses the earliest statutory deadline among included parts. -/
def auditAnchor (postingDue : Nat) (posting : Option Nat) : Nat :=
  min postingDue (posting.getD postingDue)

def synchronizedAuditDeadline (firstDeadline : Nat) (otherDeadlines : List Nat) : Nat :=
  otherDeadlines.foldl min firstDeadline

def auditIntervalYears : Nat := 5

/-- Section 76.2. Employer chooses the audit route regardless of headcount. -/
inductive AuditRoute where
  | employerAlone
  | auditCommittee
  | jointlyWithCertifiedAssociation
  deriving DecidableEq, Repr

/-- Section 76.2.1. Participation, consultation and confidentiality in the employer-only
route. The existing committee fact refers to the prior plan's pay equity committee. -/
def auditParticipationRequired (route : AuditRoute)
    (priorPlanCommittee certifiedAssociationRepresentsCoveredEmployees : Prop) : Prop :=
  route = .employerAlone ∧ (priorPlanCommittee ∨ certifiedAssociationRepresentsCoveredEmployees)

def auditParticipationTimely (completed posting : Nat) : Prop :=
  completed + 60 ≤ posting

def auditParticipationContent (sentInformation enabledQuestionsAndObservations : Prop) : Prop :=
  sentInformation ∧ enabledQuestionsAndObservations

def auditParticipationDisclosureAllowed (toRepresentedEmployees confidentialityProtected :
    Prop) : Prop :=
  toRepresentedEmployees ∧ confidentialityProtected

structure AuditPostingContent where
  processSummary : Prop
  consultationSummaryAndTreatmentIfApplicable : Prop
  triggeringEventsWithDatesOrNoAdjustmentNotice : Prop
  entitledFemaleClassesIfAny : Prop
  amountsAndPaymentTermsIfApplicable : Prop
  postingDateAndRightsWithTiming : Prop

def AuditPostingContent.complete (content : AuditPostingContent) : Prop :=
  content.processSummary ∧ content.consultationSummaryAndTreatmentIfApplicable ∧
    content.triggeringEventsWithDatesOrNoAdjustmentNotice ∧ content.entitledFemaleClassesIfAny ∧
    content.amountsAndPaymentTermsIfApplicable ∧ content.postingDateAndRightsWithTiming

def auditFollowUpContent (dated addressesQuestionsOrStatesNone statesChangesOrNone
    employerConductedAlone statesRemedy100TimeAndForm statesRemedy101 : Prop) : Prop :=
  dated ∧ addressesQuestionsOrStatesNone ∧ statesChangesOrNone ∧
    (employerConductedAlone → statesRemedy100TimeAndForm) ∧ statesRemedy101

/-- Sections 76.5–76.5.1. Retroactive accrual and the payment date are separate. -/
def auditAdjustmentAccrualStart (eventDay : Nat) : Nat :=
  eventDay

def auditLumpSumDueDay (followUpPosting : Nat) : Nat :=
  followUpPosting

def auditLumpSumIsBenefitPlanRemuneration (qualifyingLumpSum paid : Prop) : Prop :=
  qualifyingLumpSum ∧ paid

def auditLumpSumSpreadAllowed (years : Nat)
    (consultationApplies consultationCompleted annual equalPrincipal firstAtFollowUp : Prop) :
    Prop :=
  ordinaryAdjustmentSpread years annual equalPrincipal ∧
    (consultationApplies → consultationCompleted) ∧ firstAtFollowUp

def auditLumpSumSpreadInterestStart (followUpPosting : Nat) : Nat :=
  followUpPosting

/-- Section 76.6.1. The accelerated balance is due with applicable interest. -/
def formerEmployeeLumpSum (alreadyLeft entitledToLumpSum : Prop) : Prop :=
  alreadyLeft ∧ entitledToLumpSum

def auditAcceleratedBalanceDueDay (departure : Nat) : Nat :=
  departure + 15

/-- Section 76.7. Even with a common procedure each employer retains its obligations. -/
def commonAuditProcedure (employerCount : Nat) (allRequiredConsents : Prop) : Prop :=
  2 ≤ employerCount ∧ allRequiredConsents

/-- Section 76.8. Calendar-year computation is supplied as a common-unit date. -/
def auditRetentionEnd (sixYearRetentionEnd : Nat) (finalDisposition : Option Nat) : Nat :=
  max sixYearRetentionEnd (finalDisposition.getD sixYearRetentionEnd)

def auditRetentionRequired (currentDay retentionEnd : Nat) (complaintOrInvestigationPending :
    Prop) : Prop :=
  currentDay < retentionEnd ∨ complaintOrInvestigationPending

/-- Section 76.9. Applies to employers, certified associations and audit committee members. -/
def prohibitedMaintenanceConduct (coveredActor concernsMaintenance
    badFaith arbitrary discriminatory grossNegligence : Prop) : Prop :=
  coveredActor ∧ concernsMaintenance ∧ (badFaith ∨ arbitrary ∨ discriminatory ∨ grossNegligence)

/-- Sections 76.10–76.11. Existing obligations persist, but an employer may elect separate
planning for represented employees on request. -/
def separatePlanElectionAllowed (certifiedBeforeCompletion requestByCertifiedAssociation :
    Prop) : Prop :=
  certifiedBeforeCompletion ∧ requestByCertifiedAssociation

def newEmployerInheritsEquityObligations (alienation orLegalRestructuring : Prop) : Prop :=
  alienation ∨ orLegalRestructuring

def restructuringControllingHeadcount (firstHeadcount : Nat) (otherHeadcounts : List Nat) :
    Nat :=
  otherHeadcounts.foldl max firstHeadcount

end QuebecLaw.PayEquity
