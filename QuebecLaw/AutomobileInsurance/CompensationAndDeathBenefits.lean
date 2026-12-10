namespace QuebecLaw.AutomobileInsurance.CompensationAndDeathBenefits

/-- Section 40. Ordinary percentage reductions at ages 65–67. -/
def ordinaryAgeReductionPercent
    (ageAtAccident ageNow percent : Nat) : Prop :=
  ageAtAccident < 64 ∧ ((ageNow = 65 ∧ percent = 25) ∨ (ageNow = 66 ∧ percent = 50) ∨ (ageNow = 67 ∧ percent = 75))

/-- Section 41. Baseline exclusion for unemployed victims age 65 or older. -/
def olderUnemployedExclusion
    (ageAtAccident : Nat)
    (noEmploymentAtAccident : Prop) : Prop :=
  65 ≤ ageAtAccident ∧ noEmploymentAtAccident

/-- Section 42. First 180 days of entitlement despite section 41. -/
def olderVictimInitialEntitlement
    (ageAtAccident daysAfterAccident : Nat)
    (lostAvailableEmploymentDueToAccident lostCoveredEmploymentBenefitsDueToAccident : Prop) : Prop :=
  65 ≤ ageAtAccident ∧ 0 < daysAfterAccident ∧ daysAfterAccident ≤ 180 ∧ (lostAvailableEmploymentDueToAccident ∨ lostCoveredEmploymentBenefitsDueToAccident)

/-- Section 42.1. Gross basis alternatives for section 42 cases. -/
def initialCompensationBasis
    (wouldHaveEarnedEmploymentIncome wouldHaveReceivedCoveredEmploymentBenefits : Prop) : Prop :=
  wouldHaveEarnedEmploymentIncome ∨ wouldHaveReceivedCoveredEmploymentBenefits

/-- Section 44. Exclusion for regular pre-existing total employment inability. -/
def preExistingInabilityExclusion
    (regularlyUnableToWorkAnyEmploymentAtAccident reasonOtherThanAge : Prop) : Prop :=
  regularlyUnableToWorkAnyEmploymentAtAccident ∧ reasonOtherThanAge

/-- Section 45. Day 181 employment assessment and historical reference date. -/
def day181EmploymentDetermination
    (daysAfterAccident : Nat)
    (considersAccidentDateTrainingExperienceAndAbilities meetsRegulatoryStandards usuallyCouldWorkAtAccident : Prop) : Prop :=
  181 ≤ daysAfterAccident ∧ considersAccidentDateTrainingExperienceAndAbilities ∧ meetsRegulatoryStandards ∧ usuallyCouldWorkAtAccident

/-- Section 46. Later employment determination authority. -/
def laterEmploymentDetermination
    (thirdAccidentYearOrLater ableToWork accidentPreventsListedEmployment : Prop) : Prop :=
  thirdAccidentYearOrLater ∧ ableToWork ∧ accidentPreventsListedEmployment

/-- Section 47. Employment determination for covered students from scheduled study end. -/
def studentEmploymentDetermination
    (coveredStudent scheduledStudyEndReached ableToWork : Prop)
    (accidentPreventsWorkMeetingStatutoryIncomeThreshold : Prop) : Prop :=
  coveredStudent ∧ scheduledStudyEndReached ∧ ableToWork ∧ accidentPreventsWorkMeetingStatutoryIncomeThreshold

/-- Section 48. Determination factors and available employment. -/
def employmentSelectionCriteria
    (usesTrainingExperienceAndAbilitiesAtDecision considersApprovedRehabilitationIfApplicable employmentNormallyAvailableInHomeRegion : Prop)
    (usuallyAbleToPerform : Prop) : Prop :=
  usesTrainingExperienceAndAbilitiesAtDecision ∧ considersApprovedRehabilitationIfApplicable ∧ employmentNormallyAvailableInHomeRegion ∧ usuallyAbleToPerform

/-- Section 49. Enumerated cessation grounds. -/
def cessationGround
    (ableToPerformOriginalOrCounterfactualOrSection45Employment oneYearAfterAbleToPerformSection46Or47Employment currentGrossIncomeAtLeastOriginalBasis : Prop)
    (alternativeSectionOneEndReached victimDied : Prop) : Prop :=
  ableToPerformOriginalOrCounterfactualOrSection45Employment ∨ oneYearAfterAbleToPerformSection46Or47Employment ∨ currentGrossIncomeAtLeastOriginalBasis ∨ alternativeSectionOneEndReached ∨ victimDied

/-- Section 49.1. Continuation after qualifying examination until decision. -/
def paymentContinuesUntilDecision
    (coveredIndemnityLostUponSocieteRequiredExam eligibleUnder49Paragraph4Or50 noSocieteDecisionYet : Prop) : Prop :=
  coveredIndemnityLostUponSocieteRequiredExam ∧ ¬ eligibleUnder49Paragraph4Or50 ∧ noSocieteDecisionYet

/-- Section 50. Eligibility to continue indemnity after recovery with accident-related job loss. -/
def employmentLossContinuation
    (incapacityDays : Nat)
    (regularEmploymentAtAccident lostEmploymentDueToAccident abilityRecovered : Prop) : Prop :=
  regularEmploymentAtAccident ∧ lostEmploymentDueToAccident ∧ abilityRecovered ∧ 90 ≤ incapacityDays

/-- Section 51. Ninety percent annual net income formula. -/
def baseIndemnityRatio
    (compensationUnits annualNetIncomeUnits : Nat) : Prop :=
  10 * compensationUnits = 9 * annualNetIncomeUnits

/-- Section 52. Capped gross annual employment income less deductions. -/
def netIncomeCalculation
    (netIncomeUnits deductionsUnits grossIncomeUnits : Nat)
    (insurableMaximumUnits : Nat) : Prop :=
  netIncomeUnits + deductionsUnits = min grossIncomeUnits insurableMaximumUnits

/-- Section 53. Accident-date dependants for deductions. -/
def dependantCountDate
    (dependantCountTakenAtAccidentDate : Prop) : Prop :=
  dependantCountTakenAtAccidentDate

/-- Section 55. Difference after one-year continuation. -/
def reducedEmploymentIndemnity
    (newIndemnityUnits determinedEmploymentNetUnits formerIndemnityUnits : Nat)
    (newJobUnder46Or47 injuryLimitsGrossBelowOriginalBasis oneYearContinuationExpired : Prop) : Prop :=
  newJobUnder46Or47 ∧ injuryLimitsGrossBelowOriginalBasis ∧ oneYearContinuationExpired ∧ newIndemnityUnits + determinedEmploymentNetUnits = formerIndemnityUnits

/-- Section 56. Seventy-five percent reduction based on current net employment income. -/
def workingVictimReduction
    (reductionUnits employmentNetUnits : Nat)
    (employedAtLowerGrossIncome reducedUnder55 : Prop) : Prop :=
  employedAtLowerGrossIncome ∧ ¬ reducedUnder55 ∧ 4 * reductionUnits = 3 * employmentNetUnits

/-- Section 57. Continuity treatment for ordinary relapse within two years. -/
def ordinaryRelapseContinuity
    (catastrophicInjuriesUnder26Point2 withinTwoYearsOfApplicableReference : Prop) : Prop :=
  ¬ catastrophicInjuriesUnder26Point2 ∧ withinTwoYearsOfApplicableReference

/-- Section 57.1. Higher of continuity or relapse-earnings indemnity in catastrophic cases. -/
def catastrophicRelapseIndemnity
    (resultingIndemnityUnits continuityIndemnityUnits relapseEarningsIndemnityUnits : Nat)
    (catastrophicInjuriesUnder26Point2 relapse : Prop) : Prop :=
  catastrophicInjuriesUnder26Point2 ∧ relapse ∧ resultingIndemnityUnits = max continuityIndemnityUnits relapseEarningsIndemnityUnits

/-- Section 57.2. Income floor beginning 12 months after relapse causing catastrophic injury. -/
def catastrophicRelapseIncomeFloor
    (monthsSinceRelapse annualGrossBasisUnits annualStatCanWageBenchmarkUnits : Nat)
    (relapseCausesCatastrophicInjury : Prop) : Prop :=
  relapseCausesCatastrophicInjury ∧ 12 ≤ monthsSinceRelapse ∧ annualGrossBasisUnits ≥ annualStatCanWageBenchmarkUnits

/-- Section 58. Excludes those amounts from section 57 first-paragraph indemnity. -/
def excludedRelapseIndemnities
    (isSection55Indemnity isSection56Indemnity : Prop) : Prop :=
  isSection55Indemnity ∨ isSection56Indemnity

/-- Section 59. Greater eligible benefit without combining. -/
def secondAccidentNonCumulation
    (payableUnits existingIndemnityUnits secondIndemnityUnits : Nat)
    (coveredExistingIndemnityAndNewClaim : Prop) : Prop :=
  coveredExistingIndemnityAndNewClaim ∧ payableUnits = max existingIndemnityUnits secondIndemnityUnits

/-- Section 60. Severe and prolonged disability definition for death benefits. -/
def seriousAndProlongedDisability
    (regularlyUnableToPursueSubstantiallyGainfulOccupation likelyDeathOrIndefiniteDuration : Prop) : Prop :=
  regularlyUnableToPursueSubstantiallyGainfulOccupation ∧ likelyDeathOrIndefiniteDuration

/-- Section 61. Deemed dependant of unemployed victim. -/
def deemedDependant
    (victimUnemployedAtAccident wouldHaveBeenDependentHadVictimBeenEmployed : Prop) : Prop :=
  victimUnemployedAtAccident ∧ wouldHaveBeenDependentHadVictimBeenEmployed

/-- Section 62. Reimbursement conditions and 15-hour limit. -/
def psychologyCareReimbursement
    (hoursOfTreatment : Nat)
    (deathDueToAccident sections7To11Satisfied entitledToLumpSumDeathBenefit : Prop)
    (treatmentExpensesIncurred : Prop) : Prop :=
  deathDueToAccident ∧ sections7To11Satisfied ∧ entitledToLumpSumDeathBenefit ∧ treatmentExpensesIncurred ∧ hoursOfTreatment ≤ 15

/-- Section 54. Ceiling to the next multiple of 500 dollars for the specified
earnings ratio, with input earnings totals in the same units. -/
def maximumInsurableEarnings (year referenceAverageTotal baselineAverageTotal : Nat) : Option Nat :=
  if year < 1989 then none
  else if year = 1989 then some 38000
  else if baselineAverageTotal = 0 then none
  else
    let scaledNumerator := 38000 * referenceAverageTotal
    let scaledDenominator := 500 * baselineAverageTotal
    some (500 * ((scaledNumerator + scaledDenominator - 1) / scaledDenominator))

inductive ContinuationDuration where
  | days (count : Nat)
  | oneYear
  deriving DecidableEq

/-- Section 50. The caller computes the calendar-year comparisons independently. -/
def employmentLossContinuationDuration (incapacityDays : Nat)
    (moreThanOneCalendarYear moreThanTwoCalendarYears : Bool) : Option ContinuationDuration :=
  if incapacityDays < 90 then none
  else if incapacityDays ≤ 180 then some (.days 30)
  else if moreThanTwoCalendarYears then some .oneYear
  else if moreThanOneCalendarYear then some (.days 180)
  else some (.days 90)

end QuebecLaw.AutomobileInsurance.CompensationAndDeathBenefits
