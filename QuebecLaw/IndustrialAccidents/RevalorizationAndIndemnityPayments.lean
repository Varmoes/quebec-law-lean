namespace QuebecLaw.IndustrialAccidents

inductive AnnualRevalorizationAmount where
  | chapterIIIExcluding50_63_66 | chapterIV | scheduleII | scheduleV
  | deathIndemnityUnder102FirstParagraph | other
  deriving DecidableEq, Repr

/-- A-3.001, s. 118. The month and day are January 1 for these amounts. -/
def annualRevalorizationDate (source : AnnualRevalorizationAmount) : Option (Nat × Nat) :=
  if source == .other then none else some (1, 1)

/-- An exact nonnegative quotient, with a positive denominator. -/
structure RevalorizationQuotient where
  numerator : Nat
  denominator : Nat
  deriving DecidableEq, Repr

private def roundAtScale (numerator denominator scale : Nat) : Nat :=
  (2 * numerator * scale + denominator) / (2 * denominator)

/-- A-3.001, s. 120. The caller supplies the applicable Canadian monthly
indices in common fixed-point units for the year-specific statutory window. -/
def annualCpiSample (monthlyIndices : List Nat)
    (unitsPerIndexPoint : Nat) (commissionUsesAvailableDataOnDecember1 : Bool) :
    Option RevalorizationQuotient :=
  if unitsPerIndexPoint > 0 && !monthlyIndices.isEmpty &&
      (monthlyIndices.length == 12 ||
        (monthlyIndices.length < 12 && commissionUsesAvailableDataOnDecember1)) then
    some ⟨monthlyIndices.sum, monthlyIndices.length * unitsPerIndexPoint⟩
  else none

/-- A-3.001, s. 120. Supply the absolute variation as a ratio of the old average;
a change of exactly one percent does not trigger adjustment. -/
def cpiHistoricalMethodAdjustmentRequired
    (newMethodChangesTimeOrContentBasis : Bool)
    (absoluteVariationNumerator absoluteVariationDenominator : Nat) : Bool :=
  newMethodChangesTimeOrContentBasis && (0 < absoluteVariationDenominator) &&
    (absoluteVariationDenominator < 100 * absoluteVariationNumerator)

/-- A-3.001, s. 121. The resulting integer is in tenths of an index point. -/
def annualCpiRoundedTenths (annualAverage : RevalorizationQuotient) : Option Nat :=
  if annualAverage.denominator = 0 then none
  else some (roundAtScale annualAverage.numerator annualAverage.denominator 10)

/-- A-3.001, s. 122. Inputs are the rounded annual index values on the same scale.
The result expresses the ratio in thousandths. -/
def revalorizationRatioRoundedThousandths (currentIndex priorIndex : Nat) : Option Nat :=
  if priorIndex = 0 then none
  else some (roundAtScale currentIndex priorIndex 1000)

/-- A-3.001, ss. 119 and 123. Preserve the exact product for Schedule V.
The dollar-rounding route treats an exact half dollar as rounding upward. -/
def revalorizedAmount
    (amountDollars : RevalorizationQuotient) (ratioThousandths : Nat) (forScheduleV : Bool) :
    Option RevalorizationQuotient :=
  if amountDollars.denominator = 0 then none
  else
    let numerator := amountDollars.numerator * ratioThousandths
    let denominator := amountDollars.denominator * 1000
    if forScheduleV then some ⟨numerator, denominator⟩
    else some ⟨roundAtScale numerator denominator 1, 1⟩

/-- A-3.001, s. 124. A day number of one starts on the first full day after incapacity. -/
def commissionPaysIncomeReplacementUnder124
    (entitled employerBoundToPayUnder60 normalEmploymentIncomeButForInjury
      suppliedMedicalCertificateUnder199 : Bool) (fullDayNumberAfterIncapacity : Nat) : Bool :=
  entitled &&
    ((15 ≤ fullDayNumberAfterIncapacity) ||
      ((1 ≤ fullDayNumberAfterIncapacity) && (fullDayNumberAfterIncapacity ≤ 14) &&
        !employerBoundToPayUnder60 && normalEmploymentIncomeButForInjury &&
        suppliedMedicalCertificateUnder199))

/-- A-3.001, s. 125. The default pension payment interval is expressed in weeks. -/
def standardIncomeReplacementPensionIntervalWeeks : Nat := 2

/-- A-3.001, s. 126. Only the qualifying amount is available for withholding and reimbursement. -/
def employerAllowanceReimbursementLimit
    (allowanceOrIndemnityWasPaid makesUpWageIndemnityDifference : Bool)
    (fullDayNumberAfterIncapacity amountPaid : Nat) : Nat :=
  if allowanceOrIndemnityWasPaid && !makesUpWageIndemnityDifference &&
      (15 ≤ fullDayNumberAfterIncapacity) then amountPaid
  else 0

/-- A-3.001, s. 128. -/
def incomeReplacementContinuesDespiteReturn
    (returnOnMedicalAdvice abandonedSameDay becauseOfHealthRelatedToInjury : Bool) : Bool :=
  returnOnMedicalAdvice && abandonedSameDay && becauseOfHealthRelatedToInjury

/-- A-3.001, s. 129. Payment before decision is discretionary. -/
def commissionMayAdvanceIncomeReplacement
    (decisionPending commissionConsidersClaimPrimaFacieFounded commissionConsidersInBeneficiaryInterest
      beneficiaryUrgentlyNeedsPayment : Bool) : Bool :=
  decisionPending && commissionConsidersClaimPrimaFacieFounded &&
    (commissionConsidersInBeneficiaryInterest || beneficiaryUrgentlyNeedsPayment)

def advancedIncomeReplacementRecoveryLimit
    (claimLaterDismissedOrAllowedInPart amountsObtainedInBadFaith
      entitledUnderOtherPublicSchemeForSameInjuryOrDisease : Bool)
    (overpayment otherSchemeEntitlement : Nat) : Nat :=
  if claimLaterDismissedOrAllowedInPart then
    if amountsObtainedInBadFaith then overpayment
    else if entitledUnderOtherPublicSchemeForSameInjuryOrDisease then
      min overpayment otherSchemeEntitlement
    else 0
  else 0

/-- A-3.001, s. 130. -/
def directIncomeReplacementDepositAuthorized
    (beneficiaryAgrees beneficiaryAccountAtBankOrQualifyingFinancialServicesCooperative : Bool) :
    Bool :=
  beneficiaryAgrees && beneficiaryAccountAtBankOrQualifyingFinancialServicesCooperative

inductive AlternativeIncomeReplacementPayment where
  | representativeCapitalInstalments (monthsRepresented : Nat)
  | alternativeIntervals
  | partialCapitalPlusPensionBalance

/-- A-3.001, s. 131. The mixed route is only available on the rehabilitation ground. -/
def alternativeIncomeReplacementPaymentAuthorized
    (ordinaryPeriodicAmountMinimal nonresidentOrCeasesQuebecResidence
      commissionBelievesBeneficialForRehabilitation beneficiaryConsents : Bool) :
    AlternativeIncomeReplacementPayment → Bool
  | .representativeCapitalInstalments months =>
      (months ≤ 12) && (ordinaryPeriodicAmountMinimal || nonresidentOrCeasesQuebecResidence ||
        (commissionBelievesBeneficialForRehabilitation && beneficiaryConsents))
  | .alternativeIntervals =>
      ordinaryPeriodicAmountMinimal || nonresidentOrCeasesQuebecResidence ||
        (commissionBelievesBeneficialForRehabilitation && beneficiaryConsents)
  | .partialCapitalPlusPensionBalance =>
      commissionBelievesBeneficialForRehabilitation && beneficiaryConsents

end QuebecLaw.IndustrialAccidents
