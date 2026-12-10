import Std.Internal.Rat

namespace QuebecLaw.StudentFinancialAssistance.Regulation076To099

open Std.Internal (Rat mkRat)

private def rationalCount (count : Nat) : Rat :=
  mkRat (Int.ofNat count) 1

/-- Section 74 gives this threshold in dollars per month. -/
def precariousIncomeThreshold (minimumHourlyWage : Rat) (children : Nat)
    (noSpouseAndCohabitsWithChild : Bool) : Rat :=
  (minimumHourlyWage + 175 / 100) * (16021 / 100) + rationalCount children * 317 +
    (if noSpouseAndCohabitsWithChild then 157 else 0)

/-- Section 74.1 computes the monthly amount before comparison with the required payment. -/
def minimumAffordableMonthlyPayment (income threshold : Rat) (children : Nat)
    (noSpouseAndCohabitsWithChild : Bool) : Rat :=
  let divisor : Rat := 25000 + 7500 * rationalCount children +
    (if noSpouseAndCohabitsWithChild then 10000 else 0)
  let calculated := income * ((income - threshold) / divisor + (2 / 100))
  let cap := income * (20 / 100)
  if calculated ≤ cap then calculated else cap

private def partTimeResourceThreshold (studentHasSpouseOrDeemedContribution section21Situation
    noSpouseAndCohabitsWithOwnChild : Bool) (cohabitingEligibleChildren : Nat) : Rat :=
  let usesHigherBase := studentHasSpouseOrDeemedContribution && !section21Situation
  let base : Rat := if usesHigherBase then 75000 else 43575
  base + 3804 * rationalCount cohabitingEligibleChildren +
    (if !usesHigherBase && noSpouseAndCohabitsWithOwnChild then 2848 else 0)

inductive PartTimeExpense where
  | schoolFees
  | childDayCare
  | transportation

inductive HourlySchoolLevel where
  | secondaryVocational
  | publicCollege
  | privateCollege

private def schoolFeeHourlyRate : HourlySchoolLevel → Rat
  | .secondaryVocational => 283 / 100
  | .publicCollege => 420 / 100
  | .privateCollege => 1408 / 100

/-- A-13.3, r. 1, s. 68. -/
def postExemptionRepaymentAgreementDuty (verifiedApplicableVersion : Prop)
    (partialExemptionEnded repaymentTermsAlreadyAgreed recognizedPrecariousBorrower contractedWithCreditorInstitution : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partialExemptionEnded ∧ ¬ repaymentTermsAlreadyAgreed ∧ ¬ recognizedPrecariousBorrower → contractedWithCreditorInstitution)

/-- A-13.3, r. 1, s. 69. -/
def repaymentAgreementPaymentTerms (verifiedApplicableVersion : Prop)
    (agreementMade specifiesPaymentAmountOrMethod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (agreementMade → specifiesPaymentAmountOrMethod)

/-- A-13.3, r. 1, s. 70. -/
def hypothecaryRateForExtendedTerm (verifiedApplicableVersion : Prop)
    (partialExemptionEnded partiesAgreedOnTermBeyondOfferedTerms : Prop) (longestOfferedHypothecaryRate appliedRate : Rat) : Prop :=
  verifiedApplicableVersion ∧ (partialExemptionEnded ∧ partiesAgreedOnTermBeyondOfferedTerms ∧ appliedRate = longestOfferedHypothecaryRate)

/-- A-13.3, r. 1, s. 71. -/
def ministerInterestRateBasisPoints (verifiedApplicableVersion : Prop)
    (firstWorkingDayCORRA payableRate : Rat) : Prop :=
  verifiedApplicableVersion ∧ (payableRate = firstWorkingDayCORRA + 11 + 150)

/-- A-13.3, r. 1, s. 72. -/
def ministerInterestPaymentDeadline (verifiedApplicableVersion : Prop)
    (paymentMadeByEndOfMonthFollowingPayableMonth : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paymentMadeByEndOfMonthFollowingPayableMonth)

/-- A-13.3, r. 1, s. 73. -/
def borrowerVariableInterestBasisPoints (verifiedApplicableVersion : Prop)
    (applicablePreferentialRate payableRate : Rat) : Prop :=
  verifiedApplicableVersion ∧ (payableRate = applicablePreferentialRate + 50)

/-- A-13.3, r. 1, s. 74. -/
def precariousBorrowerIncomeTest (verifiedApplicableVersion : Prop)
    (expectsIncomeRemainsBelowThresholdForFiveMonths : Prop) (minimumHourlyWage monthlyIncome : Rat) (borrowersChildren : Nat) (noSpouseAndCohabitsWithChild : Bool) : Prop :=
  verifiedApplicableVersion ∧ (expectsIncomeRemainsBelowThresholdForFiveMonths ∧ monthlyIncome < precariousIncomeThreshold minimumHourlyWage borrowersChildren noSpouseAndCohabitsWithChild)

/-- A-13.3, r. 1, s. 74.1. -/
def precariousBorrowerRepaymentTest (verifiedApplicableVersion : Prop)
    (expectsSituationPersistsFiveMonths : Prop) (monthlyIncome section74Threshold requiredMonthlyRepayment180Months : Rat) (borrowersChildren : Nat) (noSpouseAndCohabitsWithChild : Bool) : Prop :=
  verifiedApplicableVersion ∧ (expectsSituationPersistsFiveMonths ∧ minimumAffordableMonthlyPayment monthlyIncome section74Threshold borrowersChildren noSpouseAndCohabitsWithChild < requiredMonthlyRepayment180Months)

/-- A-13.3, r. 1, s. 74.2. -/
def precariousBorrowerMonthlyIncome (verifiedApplicableVersion : Prop)
    (scheduleIncome includedBursaries excluded2021To2022EmploymentIncome modeledMonthlyIncome : Rat) (allocationStartYear : Nat) : Prop :=
  verifiedApplicableVersion ∧ (modeledMonthlyIncome = scheduleIncome + includedBursaries - (if allocationStartYear = 2021 then excluded2021To2022EmploymentIncome else 0))

/-- A-13.3, r. 1, s. 75. -/
def precariousBorrowerRecognitionWindow (verifiedApplicableVersion : Prop)
    (inPrecariousSituationAtApplication : Prop) (requestedMonths endMonthsAfterPartialExemption : Nat) : Prop :=
  verifiedApplicableVersion ∧ (inPrecariousSituationAtApplication ∧ requestedMonths ≤ 6 ∧ endMonthsAfterPartialExemption ≤ 120)

/-- A-13.3, r. 1, s. 76. -/
def repeatPrecariousBorrowerRecognitionGate (verifiedApplicableVersion : Prop)
    (earlierRecognitionPeriodExpired section74Point1Case defaultedRequiredMonthlyPayment : Prop) (cumulativeRecognitionMonths : Nat) : Prop :=
  verifiedApplicableVersion ∧ (earlierRecognitionPeriodExpired ∧ ¬ (section74Point1Case ∧ defaultedRequiredMonthlyPayment) ∧ cumulativeRecognitionMonths ≤ 60)

/-- A-13.3, r. 1, s. 77. -/
def repaymentDutyAfterPrecariousRecognition (verifiedApplicableVersion : Prop)
    (noLongerPrecarious repaymentAgreementExists makingMonthlyPayments entersAgreementUponCessation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (noLongerPrecarious → (repaymentAgreementExists → makingMonthlyPayments) ∧ (¬ repaymentAgreementExists → entersAgreementUponCessation))

/-- A-13.3, r. 1, s. 78. -/
def studentLoanDefaultGround (verifiedApplicableVersion : Prop)
    (bankruptcyInsolvencyOrDebtorProtectionLawApplied failsToEnterRequiredRepaymentAgreement missesPaymentDueUnderAgreement : Prop) (daysOfMissedPayment : Nat) : Prop :=
  verifiedApplicableVersion ∧ (bankruptcyInsolvencyOrDebtorProtectionLawApplied ∨ failsToEnterRequiredRepaymentAgreement ∨ (missesPaymentDueUnderAgreement ∧ 30 < daysOfMissedPayment))

/-- A-13.3, r. 1, s. 79. -/
def schoolLoanDebtAcceleration (verifiedApplicableVersion : Prop)
    (borrowerInDefault principalAndInterestBalancePayable : Prop) : Prop :=
  verifiedApplicableVersion ∧ (borrowerInDefault → principalAndInterestBalancePayable)

/-- A-13.3, r. 1, s. 80. -/
def defaultInterestResetAfterMinisterReimbursement (verifiedApplicableVersion : Prop)
    (ministerReimbursesLenderUnderActSection28 defaultBorrower variableSection73RateFromReimbursement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerReimbursesLenderUnderActSection28 ∧ defaultBorrower → variableSection73RateFromReimbursement)

/-- A-13.3, r. 1, s. 81. -/
def fullTimeReturnUnpaidInterestCapitalizationDuty (verifiedApplicableVersion : Prop)
    (borrowerResumesFullTime section43RepaymentAgreementRequired unpaidInterestCapitalized : Prop) : Prop :=
  verifiedApplicableVersion ∧ (borrowerResumesFullTime ∧ ¬ section43RepaymentAgreementRequired → unpaidInterestCapitalized)

/-- A-13.3, r. 1, s. 82. -/
def partTimeResourcesEligibilityGate (verifiedApplicableVersion : Prop)
    (studentHasSpouseOrDeemedContribution section21Situation noSpouseAndCohabitsWithOwnChild : Bool) (cohabitingEligibleChildren : Nat) (annualResources : Rat) : Prop :=
  verifiedApplicableVersion ∧ (annualResources < partTimeResourceThreshold studentHasSpouseOrDeemedContribution section21Situation noSpouseAndCohabitsWithOwnChild cohabitingEligibleChildren)

/-- A-13.3, r. 1, s. 83. -/
def studentPartTimeResourcesSection21Exclusion (verifiedApplicableVersion : Prop)
    (section21Situation familyIncomeExcluded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section21Situation → familyIncomeExcluded)

/-- A-13.3, r. 1, s. 84. -/
def lowerCurrentYearFinancialResources (verifiedApplicableVersion : Prop)
    (priorYearResources currentYearResources resourcesConsidered : Rat) : Prop :=
  verifiedApplicableVersion ∧ (currentYearResources * 100 ≤ priorYearResources * 90 → resourcesConsidered = currentYearResources)

/-- A-13.3, r. 1, s. 85. -/
def partTimeAllowableExpenseClass (verifiedApplicableVersion : Prop)
    (expense : PartTimeExpense) (allowable : PartTimeExpense → Prop) : Prop :=
  verifiedApplicableVersion ∧ (allowable expense)

/-- A-13.3, r. 1, s. 86. -/
def partTimeHourlySchoolFeeAllowance (verifiedApplicableVersion : Prop)
    (level : HourlySchoolLevel) (courseHours allocatedAmount : Rat) : Prop :=
  verifiedApplicableVersion ∧ (allocatedAmount = courseHours * schoolFeeHourlyRate level)

/-- A-13.3, r. 1, s. 87. -/
def partTimeChildCareExpenseAllowance (verifiedApplicableVersion : Prop)
    (cohabitsWithOwnOrSpousesChild disabilitySupplementPaid : Prop) (childAge : Nat) (prescribedChildCareContribution allocatedAmount : Rat) : Prop :=
  verifiedApplicableVersion ∧ (cohabitsWithOwnOrSpousesChild ∧ (childAge < 12 ∨ (childAge ≤ 17 ∧ disabilitySupplementPaid)) ∧ allocatedAmount = prescribedChildCareContribution * 70)

/-- A-13.3, r. 1, s. 87.1. -/
def partTimeOutlyingTransportationAllowance (verifiedApplicableVersion : Prop)
    (studiesInSection40OutlyingArea : Prop) (trimesterAllocationDollars : Nat) : Prop :=
  verifiedApplicableVersion ∧ (studiesInSection40OutlyingArea ∧ trimesterAllocationDollars = 482)

/-- A-13.3, r. 1, s. 88. -/
def noDuplicatePartTimeExpenseAllocation (verifiedApplicableVersion : Prop)
    (fundedByGovernmentForSamePurposeInSameTrimester : Prop) (allocatedAmount : Rat) : Prop :=
  verifiedApplicableVersion ∧ (fundedByGovernmentForSamePurposeInSameTrimester → allocatedAmount = 0)

end QuebecLaw.StudentFinancialAssistance.Regulation076To099
