namespace QuebecLaw.StudentFinancialAssistance.Regulation051To075

inductive StudyLevel where
  | secondaryVocational
  | college
  | university
  deriving DecidableEq

def firstLoanPortionDollars : StudyLevel → Nat
  | .secondaryVocational | .college => 1000
  | .university => 2400

def loanAndBursaryBaseMaximumDollars : StudyLevel → Int
  | .secondaryVocational | .college => 18415
  | .university => 22942

def childLoanIncreaseDollars : Nat → Nat
  | 0 => 0
  | 1 => 4963
  | 2 => 6282
  | _ => 7607

inductive LoanIncreaseCategory where
  | secondaryVocational
  | ordinaryCollege
  | collegeUnsubsidizedProgram
  | ordinaryUndergraduate
  | undergraduateWithQualifyingDegree
  | mastersOrDoctoral

def monthlyLoanIncreaseDollars : LoanIncreaseCategory → Nat
  | .secondaryVocational => 259
  | .ordinaryCollege => 284
  | .collegeUnsubsidizedProgram => 405
  | .ordinaryUndergraduate => 393
  | .undergraduateWithQualifyingDegree | .mastersOrDoctoral => 518

inductive EligibilityCategory where
  | secondaryVocational
  | collegeTechnical
  | collegePreUniversity
  | undergraduate
  | masters
  | doctoral

def baseEligibilityMonths : EligibilityCategory → Nat
  | .secondaryVocational => 35
  | .collegeTechnical => 42
  | .collegePreUniversity => 33
  | .undergraduate => 39
  | .masters => 31
  | .doctoral => 47

inductive DebtCeilingCategory where
  | secondaryVocational
  | ordinaryCollegePreUniversity
  | ordinaryCollegeTechnical
  | qualifyingPrivateOrUnsubsidizedCollege
  | undergraduate
  | masters
  | doctoral
  | universityInCanadaOutsideQuebec
  | institutionOutsideCanada

def maximumDebtDollars : DebtCeilingCategory → Nat → Nat
  | .secondaryVocational, _ => 22000
  | .ordinaryCollegePreUniversity, _ => 16000
  | .ordinaryCollegeTechnical, _ => 23000
  | .qualifyingPrivateOrUnsubsidizedCollege, _ => 27000
  | .undergraduate, months => if months < 28 then 30000 else 36000
  | .masters, months => if months < 20 then 42000 else 48000
  | .doctoral, _ | .universityInCanadaOutsideQuebec, _ => 55000
  | .institutionOutsideCanada, _ => 70000

inductive ExemptionExtensionEvent where
  | reachedTwentiethWeekOfPregnancy
  | gaveBirth
  | adoptedOrSpouseGaveBirth
  | certifiedDisabilityLongerThanOneMonth
  | electedStudentAssociationService (months : Nat)
  | reserveForceOperationalPosting (months : Nat)

def interruptionExtensionMonths : ExemptionExtensionEvent → Nat
  | .reachedTwentiethWeekOfPregnancy => 4
  | .gaveBirth | .adoptedOrSpouseGaveBirth | .certifiedDisabilityLongerThanOneMonth => 8
  | .electedStudentAssociationService months | .reserveForceOperationalPosting months => min 24 months

/-- A-13.3, r. 1, s. 45. -/
def incomeDropSupplementMatches
    (verifiedEditionApplicability : Prop) (eligibleForPriorBursary fullTimeEveryRelevantCalendarMonth expensesAllowedForEachAllocationMonth : Prop) (priorIncome currentIncome priorContribution currentContribution supplement : Int) : Prop :=
  verifiedEditionApplicability ∧ (eligibleForPriorBursary ∧
    fullTimeEveryRelevantCalendarMonth ∧ expensesAllowedForEachAllocationMonth ∧ currentIncome < priorIncome ∧ 100 * currentIncome ≤ 90 * priorIncome ∧ 3 * supplement = priorContribution - currentContribution)

/-- A-13.3, r. 1, s. 46. -/
def partTimeStudentDeemedFullTime
    (verifiedEditionApplicability : Prop) (partTimeStudies soleParentCohabitingChildUnderTwelve : Prop) (pregnancyWeeks : Nat) (cohabitingChildBeforeCompulsorySchoolOrExtendedPeriod spouseAlreadyDeemedUnderChildRoute employmentCapacityAndProgramCondition certifiedEpisodicNonMajorDeficiencyCondition : Prop) : Prop :=
  verifiedEditionApplicability ∧ (partTimeStudies ∧
    (soleParentCohabitingChildUnderTwelve ∨ 20 ≤ pregnancyWeeks ∨ (cohabitingChildBeforeCompulsorySchoolOrExtendedPeriod ∧ ¬ spouseAlreadyDeemedUnderChildRoute) ∨ employmentCapacityAndProgramCondition ∨ certifiedEpisodicNonMajorDeficiencyCondition))

/-- A-13.3, r. 1, s. 47. -/
def majorFunctionalDeficiencyClassified
    (verifiedEditionApplicability : Prop) (significantPersistentDisabilityDespiteMitigation seriousObstacleToFullTimeStudies seriousObstacleToPotentialLabourMarketEntry : Prop) : Prop :=
  verifiedEditionApplicability ∧ (significantPersistentDisabilityDespiteMitigation ∧
    seriousObstacleToFullTimeStudies ∧ seriousObstacleToPotentialLabourMarketEntry)

/-- A-13.3, r. 1, s. 48. -/
def majorFunctionalDeficiencyEvidenceCompliant
    (verifiedEditionApplicability : Prop) (medicalCertificate qualifiedProfessionalEvaluation mitigationMeasuresTakenIntoAccount : Prop) : Prop :=
  verifiedEditionApplicability ∧ (medicalCertificate ∧ qualifiedProfessionalEvaluation ∧ mitigationMeasuresTakenIntoAccount)

/-- A-13.3, r. 1, s. 49. -/
def firstLoanPortionMatches (verifiedEditionApplicability : Prop) (level : StudyLevel) (amountDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (amountDollars = firstLoanPortionDollars level)

/-- A-13.3, r. 1, s. 50. -/
def loanAndBursaryInstitutionMaximumMatches
    (verifiedEditionApplicability : Prop) (eligibleDesignatedInstitution : Prop) (level : StudyLevel) (cohabitingQualifyingChildren : Nat) (unappliedUniversityAdjustmentDollars maximumDollars : Int) : Prop :=
  verifiedEditionApplicability ∧ (eligibleDesignatedInstitution ∧
    maximumDollars = loanAndBursaryBaseMaximumDollars level + (if level = .university then unappliedUniversityAdjustmentDollars else 0) + (childLoanIncreaseDollars cohabitingQualifyingChildren : Int))

/-- A-13.3, r. 1, s. 50. For an allocation year to which annual adjustment applies, the
increment is the change in the basic tuition fees for 30 credits, in common currency units. -/
def universityAnnualLoanMaximumAdjustmentMatches
    (verifiedEditionApplicability yearSubjectToAnnualAdjustment : Prop)
    (currentPerCreditTuition priorPerCreditTuition adjustment : Int) : Prop :=
  verifiedEditionApplicability ∧ yearSubjectToAnnualAdjustment ∧
    adjustment = 30 * (currentPerCreditTuition - priorPerCreditTuition)

/-- A-13.3, r. 1, s. 51. -/
def monthlyLoanIncreaseMatches
    (verifiedEditionApplicability : Prop) (eligibleSection24Months : Nat) (category : LoanIncreaseCategory) (section29AllowedFeesDollars amountDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (amountDollars = eligibleSection24Months * monthlyLoanIncreaseDollars category + section29AllowedFeesDollars)

/-- A-13.3, r. 1, s. 52. -/
def loanOnlyInstitutionMaximumMatches
    (verifiedEditionApplicability : Prop) (attendsDesignatedLoanOnlyInstitution : Prop) (fullTimeMonths maximumDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (attendsDesignatedLoanOnlyInstitution ∧ maximumDollars = 1223 * fullTimeMonths)

/-- A-13.3, r. 1, s. 53. -/
def maximumLoanReducedForExcessThirdPartyContribution
    (verifiedEditionApplicability : Prop) (thirdPartyContribution firstLoanPortion allowableExpenses section51Increase maximumLoan : Int) : Prop :=
  verifiedEditionApplicability ∧ (allowableExpenses < thirdPartyContribution - firstLoanPortion ∧
    maximumLoan = section51Increase - (thirdPartyContribution - firstLoanPortion - allowableExpenses))

/-- A-13.3, r. 1, s. 54. -/
def smallBursaryRequiresLoanOnly (verifiedEditionApplicability : Prop) (computedBursaryCents : Nat) : Prop :=
  verifiedEditionApplicability ∧ (computedBursaryCents < 2500)

/-- A-13.3, r. 1, s. 54.1. -/
def deemedFullTimeMonthlyIncreaseHalved
    (verifiedEditionApplicability : Prop) (deemedFullTimeUnderSection46OrActSection10 : Prop) (ordinaryIncrease adjustedIncrease : Int) : Prop :=
  verifiedEditionApplicability ∧ (deemedFullTimeUnderSection46OrActSection10 ∧ 2 * adjustedIncrease = ordinaryIncrease)

/-- A-13.3, r. 1, s. 55. -/
def bursaryLossLoanPortionIncreaseMatches
    (verifiedEditionApplicability : Prop) (ceasedBursaryEligibilityDuringYear : Prop) (nonBursaryMonths expenseEligibleMonths : Nat) (expensesInNonBursaryMonths totalContribution increase : Int) : Prop :=
  verifiedEditionApplicability ∧ (ceasedBursaryEligibilityDuringYear ∧
    0 < expenseEligibleMonths ∧ (expenseEligibleMonths : Int) * (expensesInNonBursaryMonths - increase) = (nonBursaryMonths : Int) * totalContribution)

/-- A-13.3, r. 1, s. 56. -/
def ordinaryLoanEligibilityPeriodMatches
    (verifiedEditionApplicability : Prop) (category : EligibilityCategory) (programDurationMonths eligibleMonths : Nat) : Prop :=
  verifiedEditionApplicability ∧ (eligibleMonths = max (baseEligibilityMonths category) (programDurationMonths + 15))

/-- A-13.3, r. 1, s. 57. -/
def ordinaryBursaryEligibilityPeriodMatches
    (verifiedEditionApplicability : Prop) (loanEligibilityMonths bursaryEligibilityMonths : Nat) : Prop :=
  verifiedEditionApplicability ∧ (9 ≤ loanEligibilityMonths ∧ bursaryEligibilityMonths = loanEligibilityMonths - 9)

/-- A-13.3, r. 1, s. 58. -/
def bursaryEligibilityPeriodWithChildMatches
    (verifiedEditionApplicability : Prop) (cohabitsWithOwnOrSpousesChild : Prop) (loanEligibilityMonths bursaryEligibilityMonths : Nat) : Prop :=
  verifiedEditionApplicability ∧ (cohabitsWithOwnOrSpousesChild ∧ bursaryEligibilityMonths = loanEligibilityMonths)

/-- A-13.3, r. 1, s. 59. -/
def guaranteedLoanDebtWithinCap
    (verifiedEditionApplicability : Prop) (category : DebtCeilingCategory) (programMonths adjustedBalanceDollars : Nat) : Prop :=
  verifiedEditionApplicability ∧ (adjustedBalanceDollars ≤ maximumDebtDollars category programMonths)

/-- A-13.3, r. 1, s. 60. -/
def fullExemptionInterruptionExtensionMatches
    (verifiedEditionApplicability : Prop) (interruptsFullTimeStudiesBecauseOfQualifyingEvent : Prop) (event : ExemptionExtensionEvent) (extensionMonths : Nat) : Prop :=
  verifiedEditionApplicability ∧ (interruptsFullTimeStudiesBecauseOfQualifyingEvent ∧
    extensionMonths = interruptionExtensionMonths event)

/-- A-13.3, r. 1, s. 61. -/
def continuedFullExemptionAvailable
    (verifiedEditionApplicability : Prop) (cooperativePlanTrainingContinues coveredSecondaryFullTimeStudiesContinue : Prop) : Prop :=
  verifiedEditionApplicability ∧ (cooperativePlanTrainingContinues ∨ coveredSecondaryFullTimeStudiesContinue)

/-- A-13.3, r. 1, s. 62. -/
def fullExemptionRestoredAfterResume
    (verifiedEditionApplicability : Prop) (interruptedFullTimeStudies resumedBeforeEndOfPartialExemption : Prop) (partialExemptionMonths renewalMonths : Nat) : Prop :=
  verifiedEditionApplicability ∧ (interruptedFullTimeStudies ∧
    resumedBeforeEndOfPartialExemption ∧ renewalMonths = partialExemptionMonths)

/-- A-13.3, r. 1, s. 63. -/
def technicalCollegeLoanRemissionMatches
    (verifiedEditionApplicability : Prop) (appliedToMinister qualifyingTechnicalDiploma annualBursaryReceived onTimeCompletionOfficiallyCertified : Prop) (guaranteedProgramLoans section54And55Cap remission : Int) : Prop :=
  verifiedEditionApplicability ∧ (appliedToMinister ∧
    qualifyingTechnicalDiploma ∧ annualBursaryReceived ∧ onTimeCompletionOfficiallyCertified ∧ 100 * remission = min (15 * guaranteedProgramLoans) (100 * section54And55Cap))

/-- A-13.3, r. 1, s. 64. -/
def undergraduateLoanRemissionMatches
    (verifiedEditionApplicability : Prop) (appliedToMinister qualifyingUndergraduateDegree annualBursaryReceived onTimeCompletionOfficiallyCertified : Prop) (qualifiedLoansIncludingAnyQualifiedAncillaryStudies section54And55Cap remission : Int) : Prop :=
  verifiedEditionApplicability ∧ (appliedToMinister ∧
    qualifyingUndergraduateDegree ∧ annualBursaryReceived ∧ onTimeCompletionOfficiallyCertified ∧ 100 * remission = min (15 * qualifiedLoansIncludingAnyQualifiedAncillaryStudies) (100 * section54And55Cap))

/-- A-13.3, r. 1, s. 65. -/
def remissionAppliedToGuaranteedDebt
    (verifiedEditionApplicability : Prop) (ministerPaidCreditorInstitution paymentAppliedToGuaranteedLoanRepayment : Prop) : Prop :=
  verifiedEditionApplicability ∧ (ministerPaidCreditorInstitution ∧ paymentAppliedToGuaranteedLoanRepayment)

/-- A-13.3, r. 1, s. 66. -/
def guaranteeCertificatePresentmentTimely
    (verifiedEditionApplicability : Prop) (guaranteeCertificatePresentedToFinancialInstitution byDecember29AfterIssueAllocationYear : Prop) : Prop :=
  verifiedEditionApplicability ∧ (guaranteeCertificatePresentedToFinancialInstitution ∧ byDecember29AfterIssueAllocationYear)

/-- A-13.3, r. 1, s. 67. -/
def studentLoanAgreementGate
    (verifiedEditionApplicability : Prop) (institutionAndStudentAgreementCoversMinisterSetDisbursements outstandingPriorStudentLoanDebt allSuchDebtAssignedToInstitution : Prop) : Prop :=
  verifiedEditionApplicability ∧ (institutionAndStudentAgreementCoversMinisterSetDisbursements ∧
    (outstandingPriorStudentLoanDebt → allSuchDebtAssignedToInstitution))

end QuebecLaw.StudentFinancialAssistance.Regulation051To075
