import Std.Internal.Rat

namespace QuebecLaw.HistoricalMineDiseaseIndemnities.Provisions001To016

open Std.Internal (Rat)

/-- Facts required by the first paragraph of A-3.001, s. 576. -/
structure RecurrenceFacts where
  receivedI7IndemnityBeforeDivisionI : Prop
  recurrenceRelapseOrAggravationAfterDivisionI : Prop
  receivesI7ComplementAtEvent : Prop

def RecurrenceFacts.qualifies (facts : RecurrenceFacts) : Prop :=
  facts.receivedI7IndemnityBeforeDivisionI ∧
    facts.recurrenceRelapseOrAggravationAfterDivisionI ∧ facts.receivesI7ComplementAtEvent

/-- A-3.001, ss. 504, 506 and 576(1), as cross-referenced by both I-7 archive notices. -/
def historicalClaimScope (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) : Prop :=
  verifiedApplicableVersion ∧
    ((madeUnderI7 ∧ claimDateYYYYMMDD < 19850819) ∨ recurrence.qualifies)

/-- I-7, s. 1. -/
def archivedWorkerDefinition (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (contextIndicatesDifferentMeaning coveredMineOrQuarryEmployment isStudent : Prop) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (¬ contextIndicatesDifferentMeaning ∧ coveredMineOrQuarryEmployment ∧ ¬ isStudent)

/-- I-7, s. 2. -/
def complementaryIndemnityBeforeDeductions (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (qualifyingPermanentDisabilityMedicallyEstablished employmentCeasedDueToDisability : Prop) (disposableNetIncome indemnity : Rat) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (qualifyingPermanentDisabilityMedicallyEstablished ∧ employmentCeasedDueToDisability ∧ indemnity = disposableNetIncome * (90 / 100))

/-- I-7, s. 3. -/
def grossAnnualIncomeLimit (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (actualGrossIncome compensationEarningsCeiling consideredIncome : Rat) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (consideredIncome = if actualGrossIncome ≤ compensationEarningsCeiling then actualGrossIncome else compensationEarningsCeiling)

/-- I-7, s. 4. -/
def reemploymentIndemnityReduction (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (hasNewEmployment : Prop) (newDisposableIncome reduction : Rat) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (hasNewEmployment ∧ 0 ≤ newDisposableIncome ∧ reduction = (if newDisposableIncome ≤ 5000 then newDisposableIncome * (50 / 100) else 2500 + (newDisposableIncome - 5000) * (75 / 100)))

/-- I-7, s. 5. -/
def complementaryIndemnityInterruptionGate (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (coveredWorker validReason listedRefusalDepartureOrNeglect : Prop) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (coveredWorker ∧ ¬ validReason ∧ listedRefusalDepartureOrNeglect)

/-- I-7, s. 6. -/
def age65ComplementaryIndemnityException (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (attainedAge65 conditionCausedOrdinaryRetirementPensionLoss : Prop) (retirementPensionLoss replacementAmount : Rat) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (attainedAge65 ∧ conditionCausedOrdinaryRetirementPensionLoss ∧ replacementAmount = retirementPensionLoss)

/-- I-7, s. 7. -/
def permanentDisabilityPensionDeduction (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (pensionGrantDate : Nat) (permanentDisabilityPension causedByAsbestosisOrSilicosis : Prop) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (permanentDisabilityPension ∧ (pensionGrantDate < 19750627 ∨ (19750627 < pensionGrantDate ∧ ¬ causedByAsbestosisOrSilicosis)))

/-- I-7, s. 8. -/
def aggravationFixedIndemnityGate (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (aggravationDate : Nat) (permanentDisabilityCausedByAsbestosisOrSilicosis priorPensionGrantedUnderA3 : Prop) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (19750627 < aggravationDate ∧ permanentDisabilityCausedByAsbestosisOrSilicosis ∧ priorPensionGrantedUnderA3)

/-- I-7, s. 9. -/
def indemnityOverpaymentRecoveryDuty (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (overpayment occurredImmediateReimbursement commissionRecoversOrDeducts : Prop) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (overpayment → occurredImmediateReimbursement ∧ commissionRecoversOrDeducts)

/-- I-7, s. 10. -/
def sectionTwoIndemnityIndexingDuty (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (sectionTwoIndemnity indexedInFormerA3Section41Manner : Prop) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (sectionTwoIndemnity → indexedInFormerA3Section41Manner)

/-- I-7, s. 11. -/
def commissionLegacyCompensationAdministration (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (commissionAdministers appliesConsistentFormerA3Rules : Prop) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (commissionAdministers ∧ appliesConsistentFormerA3Rules)

/-- I-7, s. 12. -/
def tribunalContestationGate (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (coveredReviewBoardDecision : Prop) (daysFromNotification : Nat) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (coveredReviewBoardDecision ∧ daysFromNotification ≤ 60)

/-- I-7, s. 13. -/
def governmentRegulationSubject (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (pensionExceptionTerms expertAppointmentTerms : Prop) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (pensionExceptionTerms ∨ expertAppointmentTerms)

/-- I-7, s. 14. -/
def accidentFundPaysAdministrationExpenses (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (implementationExpense paidFromFormerA3AccidentFund : Prop) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (implementationExpense → paidFromFormerA3AccidentFund)

/-- I-7, s. 15. -/
def responsibleMinisterDesignationDuty (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (governmentDesignatesMinister : Prop) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (governmentDesignatesMinister)

/-- I-7, s. 16. -/
def archivedNotwithstandingClause (verifiedApplicableVersion madeUnderI7 : Prop)
    (claimDateYYYYMMDD : Nat) (recurrence : RecurrenceFacts) (charterSection : Nat) : Prop :=
  historicalClaimScope verifiedApplicableVersion madeUnderI7 claimDateYYYYMMDD recurrence ∧ (charterSection = 2 ∨ (7 ≤ charterSection ∧ charterSection ≤ 15))

end QuebecLaw.HistoricalMineDiseaseIndemnities.Provisions001To016
