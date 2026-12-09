namespace QuebecLaw.IndustrialAccidents

/-- Section 52. Returns the nonnegative remainder in the common monetary unit. -/
def incomeReplacementReducedForNewEmployment
    (otherwisePayable weightedNetIncomeFromNewEmployment : Nat) : Nat :=
  otherwisePayable - weightedNetIncomeFromNewEmployment

inductive OlderWorkerReplacementRoute where
  | unreducedSection45
  | reducedForNewEmploymentUnderSection52
  | reducedByActualOrPotentialSuitableEmploymentIncome
  | refusalForValidReasonRequiresFurtherDetermination
  | qualificationNotEstablished
  deriving DecidableEq

inductive OlderWorkerEmploymentSituation where
  | noNewOrSuitableEmploymentTakenOrRefused
  | newEmployment
  | suitableEmploymentWithEmployer
  | refusedAvailableSuitableEmploymentWithEmployer (validReason : Bool)

/-- Section 53. The effect of a refusal for a valid reason is left open. -/
def olderWorkerReplacementRoute
    (age : Nat) (injuryCausedPermanentImpairmentPreventingFormerEmployment : Bool)
    (situation : OlderWorkerEmploymentSituation) : OlderWorkerReplacementRoute :=
  if age < 60 || !injuryCausedPermanentImpairmentPreventingFormerEmployment then
    .qualificationNotEstablished
  else match situation with
    | .noNewOrSuitableEmploymentTakenOrRefused => .unreducedSection45
    | .newEmployment => .reducedForNewEmploymentUnderSection52
    | .suitableEmploymentWithEmployer | .refusedAvailableSuitableEmploymentWithEmployer false =>
      .reducedByActualOrPotentialSuitableEmploymentIncome
    | .refusedAvailableSuitableEmploymentWithEmployer true =>
      .refusalForValidReasonRequiresFurtherDetermination

def olderWorkerRecoversSection45AndOtherBenefits
    (qualifiedUnderSection53 employerTerminatedSuitableEmployment
      withinTwoYearsOfBeginningSuitableEmployment : Bool) : Bool :=
  qualifiedUnderSection53 && employerTerminatedSuitableEmployment &&
    withinTwoYearsOfBeginningSuitableEmployment

/-- Section 54. Amounts use the same monetary unit. -/
def commissionMustReviewIncomeReplacementAtTwoYears
    (twoYearsAfterAbilityForFullTimeSuitableEmployment : Bool)
    (currentGrossAnnualIncome revalorizedEvaluatedIncome : Nat) : Bool :=
  twoYearsAfterAbilityForFullTimeSuitableEmployment &&
    decide (revalorizedEvaluatedIncome < currentGrossAnnualIncome)

def reviewedIncomeReplacementAmount
    (entitlementIfUnableToPerformSuitableFullTimeEmployment currentWeightedNetIncome : Nat) :
    Nat :=
  entitlementIfUnableToPerformSuitableFullTimeEmployment - currentWeightedNetIncome

/-- Section 55. Whole-year anniversaries counted from the section 54 review. -/
def commissionMustConductPeriodicIncomeReplacementReview
    (yearsSinceSection54Review age currentGrossAnnualIncome revalorizedEvaluatedIncome
      incomeUsedAsComputationBasis : Nat) : Bool :=
  decide (3 ≤ yearsSinceSection54Review ∧ (yearsSinceSection54Review - 3) % 5 = 0 ∧
    age < 65 ∧ revalorizedEvaluatedIncome < currentGrossAnnualIncome ∧
    currentGrossAnnualIncome < incomeUsedAsComputationBasis)

inductive AgeReductionText where
  | french
  | english

/-- Section 56. The texts differ on whether the later-injury route starts at exactly 64
    or covers age 64 and above. A year count begins at disability or at age 65,
    whichever anchor the chosen text specifies. -/
def incomeReplacementAgeReductionPercent
    (language : AgeReductionText) (ageAtInjury : Nat)
    (fullYearsSinceDisability : Nat) (fullYearsSinceAge65 : Option Nat) : Nat :=
  let olderInjuryRoute := match language with
    | .french => decide (64 ≤ ageAtInjury)
    | .english => decide (ageAtInjury = 64)
  if olderInjuryRoute then min 3 fullYearsSinceDisability * 25
  else match fullYearsSinceAge65 with
    | none => 0
    | some years => min 3 (years + 1) * 25

/-- Section 57. If the worker was 64 or older at injury, use four years
    after inability in place of the 68th birthday. -/
def incomeReplacementRightExtinguished
    (recoveredAbilityToPerformEmployment section48PreservesRight workerDied : Bool)
    (ageAtInjury : Nat) (reachedAge68 fourYearsAfterInability : Bool) : Bool :=
  (recoveredAbilityToPerformEmployment && !section48PreservesRight) || workerDied ||
    (if ageAtInjury < 64 then reachedAge68 else fourYearsAfterInability)

/-- Section 58. Payment continues for the spouse for three months from death. -/
def spouseReceivesContinuedIncomeReplacement
    (workerReceivingIndemnityDied deathUnrelatedToEmploymentInjury qualifyingSpouse
      withinThreeMonthsFromDeath : Bool) : Bool :=
  workerReceivingIndemnityDied && deathUnrelatedToEmploymentInjury && qualifyingSpouse &&
    withinThreeMonthsFromDeath

/-- Section 59. Amount is net wages for the ordinarily worked portion lost
    on the day inability begins. -/
def injuryEmployerOwesNetWagesForLostPartOfDisabilityOnsetDay
    (wasEmployerAtInjury inabilityCausedByEmploymentInjury portionWouldNormallyBeWorked : Bool) :
    Bool :=
  wasEmployerAtInjury && inabilityCausedByEmploymentInjury && portionWouldNormallyBeWorked

/-- Section 60. The first day of disability is excluded from the 14 full days.
    The 90% amount is represented exactly as a numerator over 100. -/
def firstFourteenDayIndemnityNumerator
    (withinFourteenFullDaysAfterOnset ordinarilyWorkedPeriod injuryCausedInability : Bool)
    (netWages : Nat) : Nat :=
  if withinFourteenFullDaysAfterOnset && ordinarilyWorkedPeriod && injuryCausedInability then
    90 * netWages else 0

def employerMustPayInitialIndemnityAtOrdinaryPayTime
    (initialIndemnityOwed section199CertificateFurnished : Bool) : Bool :=
  initialIndemnityOwed && section199CertificateFurnished

def commissionOwesInterestOnInitialIndemnityReimbursement
    (qualifyingEmployerClaim daysElapsedSinceReceipt : Nat) : Bool :=
  decide (0 < qualifyingEmployerClaim ∧ 14 < daysElapsedSinceReceipt)

def initialIndemnityOverpaymentRecoverableFromWorker
    (commissionSubsequentlyDeterminedWholeOrPartialIneligibility : Bool) : Bool :=
  commissionSubsequentlyDeterminedWholeOrPartialIneligibility

/-- Section 61. -/
def returnedWorkerOwedNetWagesForAbsence
    (returnedToWork necessaryInjuryRelatedCareOrExaminationOrRehabilitation : Bool) : Bool :=
  returnedToWork && necessaryInjuryRelatedCareOrExaminationOrRehabilitation

def commissionMustReimbursePostReturnWages
    (employerPaidQualifyingWages employerRequestedReimbursement
      absenceForExamRequiredByEmployer : Bool) : Bool :=
  employerPaidQualifyingWages && employerRequestedReimbursement && !absenceForExamRequiredByEmployer

structure StatutoryPayrollDeductions where
  incomeTax : Nat
  employmentInsurance : Nat
  quebecPensionPlan : Nat
  parentalInsurance : Nat

def StatutoryPayrollDeductions.total (deductions : StatutoryPayrollDeductions) : Nat :=
  deductions.incomeTax + deductions.employmentInsurance + deductions.quebecPensionPlan +
    deductions.parentalInsurance

/-- Section 62. Supply any section 60 maximum adjusted to the basis of the
    gross amount. Tips are included only if eligible under the cited provisions. -/
def netSalaryForInitialIndemnityAndPostReturn
    (gross eligibleTips : Nat) (tipsRulesApply : Bool) (applicableGrossCap : Option Nat)
    (deductions : StatutoryPayrollDeductions) : Nat :=
  let grossWithTips := gross + if tipsRulesApply then eligibleTips else 0
  min grossWithTips (applicableGrossCap.getD grossWithTips) - deductions.total

/-- Section 63. Weighted deductions are those from the relevant income
    bracket and family situation, not actual payroll deductions. -/
def weightedAnnualNetEmploymentIncome
    (grossAnnualEmploymentIncome : Nat) (weightedDeductions : StatutoryPayrollDeductions) : Nat :=
  grossAnnualEmploymentIncome - weightedDeductions.total

def indemnityUsesHigherBracketWhenBetween (lowerBracket upperBracket : Nat) : Nat :=
  max lowerBracket upperBracket

def incomeReplacementTableMustBePublishedAnnuallyAndEffectiveJanuaryFirst : Bool := true

/-- Section 64. Applies on review, determination under section 76 or revalorization. -/
def incomeReplacementRecalculationUsesApplicableInputs
    (usesCurrentIndemnityTable usesFamilySituationAtManifestationOfInjury : Bool) : Bool :=
  usesCurrentIndemnityTable && usesFamilySituationAtManifestationOfInjury

/-- Section 65. Assumes a minimum wage basis no higher than the insurable maximum. -/
def annualGrossIncomeForIndemnity (actual minimumWageBasis insurableMaximum : Nat) : Nat :=
  min (max actual minimumWageBasis) insurableMaximum

/-- Section 66. For years after 1985 use the ratio of the statutory rolling 12-month
    Statistics Canada sums. Round upwards to a multiple of $500, in whole dollars. -/
def maximumYearlyInsurableEarnings
    (year currentApplicableWageSum baselineWageSum : Nat) : Option Nat :=
  if year < 1985 then none
  else if year = 1985 then some 33000
  else if baselineWageSum = 0 then none
  else
    let base := 500 * baselineWageSum
    some (500 * ((33000 * currentApplicableWageSum + base - 1) / base))

def commissionMustAdjustWagesForMethodChange
    (methodChangedObservationTimeOrContent : Bool) (newWageSum oldWageSum : Nat) : Bool :=
  methodChangedObservationTimeOrContent && decide (0 < oldWageSum ∧
    (101 * oldWageSum < 100 * newWageSum ∨ 100 * newWageSum < 99 * oldWageSum))

end QuebecLaw.IndustrialAccidents
