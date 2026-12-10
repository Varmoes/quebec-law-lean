/-! Partial model of Automobile Insurance Act income replacement.
Dates compared in predicates are ordered civil date keys. Monetary amounts use a
consistent unit for variable gross-income inputs and whole dollars for fixed awards. -/
namespace QuebecLaw.AutomobileInsurance.IncomeReplacement

inductive EmploymentIncome where
  | salaried (gross : Nat)
  | selfEmployed (actualOrCounterfactual prescribed : Nat)
  | multiple (grossFromEachLostEmployment : List Nat)

def EmploymentIncome.grossBasis : EmploymentIncome → Nat
  | .salaried gross => gross
  | .selfEmployed actualOrCounterfactual prescribed => max actualOrCounterfactual prescribed
  | .multiple earnings => earnings.sum

/-- Sections 21 and 26. This is the entitlement gate after assignment. -/
def determinedEmploymentIndemnityEligible
    (employmentDeterminedUnder45 unableToHoldBecauseOfAccident : Prop) : Prop :=
  employmentDeterminedUnder45 ∧ unableToHoldBecauseOfAccident

def withinFirst180Days (day : Nat) : Prop := 1 ≤ day ∧ day ≤ 180

/-- Sections 24 and 37. Use during a period where each entitlement applies. -/
def nonCumulativeIndemnity (first second : Nat) : Nat := max first second

inductive UnemployedBasis where
  | counterfactualEmployment (gross : Nat)
  | lostBenefits (amount : Nat)

def UnemployedBasis.amount : UnemployedBasis → Nat
  | .counterfactualEmployment gross => gross
  | .lostBenefits amount => amount

def catastrophicAdjustedGrossBasis (otherwiseApplicable annualBenchmark : Nat) : Nat :=
  max otherwiseApplicable annualBenchmark

/-- Section 27. Each event is evaluated as of the proposed attendance date. -/
def deemedFullTime
    (admittedFullTimeAtQualifyingInstitution completedTerminalTerm abandoned
      noLongerMeetsContinuationRequirements : Prop) : Prop :=
  admittedFullTimeAtQualifyingInstitution ∧
    ¬ (completedTerminalTerm ∨ abandoned ∨ noLongerMeetsContinuationRequirements)

inductive OlderStudentLevel where
  | secondary | postSecondary

def OlderStudentLevel.delayAmountDollars : OlderStudentLevel → Nat → Nat
  | .secondary, years => 5500 * years
  | .postSecondary, terms => min 11000 (5500 * terms)

inductive YoungerStudentLevel where
  | elementary | secondary

def YoungerStudentLevel.delayAmountDollars : YoungerStudentLevel → Nat → Nat
  | .elementary, years => 3000 * years
  | .secondary, years => 5500 * years

/-- Sections 33 and 39, second paragraphs. The base eligibility predicate also applies. -/
def earlyEndStudyPaymentPeriod (date actualEnd scheduledEnd : Nat) : Prop :=
  actualEnd ≤ date ∧ date < scheduledEnd

/-- Sections 33 and 39. If the dates are equal, the base entitlement is represented
separately and the computation method remains unresolved in this model. -/
def resumptionIncomeReplacementPeriod (date actualEnd scheduledEnd : Nat) : Prop :=
  (actualEnd < scheduledEnd ∧ scheduledEnd ≤ date) ∨
    (scheduledEnd < actualEnd ∧ actualEnd ≤ date)

/-- Section 34. Kindergarten is represented as grade zero. -/
def elementaryGrade (grade : Nat) : Prop := grade ≤ 6

/-- Section 20. Gross income by employment type plus eligible benefits lost. -/
def temporaryWorkerGrossBasis
    (income : EmploymentIncome) (lostEligibleBenefits : Nat) : Nat :=
  income.grossBasis + lostEligibleBenefits

/-- Section 21. Day 181 employment determination, one job even with multiple temporary or part-time employments. An auxiliary rule captures entitlement if unable to work in the assigned job. -/
def temporaryWorkerDeterminationRequired
    (daysAfterAccident : Nat) (entitledToSection80CareIndemnity : Prop) : Prop :=
  181 ≤ daysAfterAccident ∧ ¬ entitledToSection80CareIndemnity

/-- Section 21, fourth paragraph. Multiple qualifying employments yield a single
determined employment when the assignment requirement applies. -/
def temporaryWorkerAssignmentCountCompliant
    (determinationRequired multipleTemporaryOrPartTimeJobsAtAccident : Prop)
    (numberAssigned : Nat) : Prop :=
  determinationRequired → multipleTemporaryOrPartTimeJobsAtAccident → numberAssigned = 1

/-- Section 23. Age and full-time student exclusions. -/
def unemployedSubdivisionApplies
    (ageAtAccident : Nat) (fullTimeSecondaryOrPostSecondary : Prop) : Prop :=
  16 ≤ ageAtAccident ∧ ¬ fullTimeSecondaryOrPostSecondary

/-- Section 24. First 180 days, either causal loss and higher payment during overlap. -/
def unemployedIndemnityEligible
    (daysAfterAccident : Nat) (unemployedAndAbleToWorkAtAccident availableWorkLostBecauseOfAccident eligibleBenefitsLostBecauseOfAccident : Prop) : Prop :=
  withinFirst180Days daysAfterAccident ∧ unemployedAndAbleToWorkAtAccident ∧ (availableWorkLostBecauseOfAccident ∨ eligibleBenefitsLostBecauseOfAccident)

/-- Section 25. Counterfactual job income or qualifying benefits deemed gross income. -/
def unemployedGrossBasis
    (basis : UnemployedBasis) : Nat :=
  basis.amount

/-- Section 26. Day 181 determination and shared entitlement and section 21 income basis. -/
def unemployedDeterminationRequired
    (daysAfterAccident : Nat) (entitledToSection80CareIndemnity : Prop) : Prop :=
  temporaryWorkerDeterminationRequired daysAfterAccident entitledToSection80CareIndemnity

/-- Section 26.1. Age and full-time student exclusions. -/
def catastrophicSubdivisionApplies
    (ageAtAccident : Nat) (fullTimeSecondaryOrPostSecondary : Prop) : Prop :=
  unemployedSubdivisionApplies ageAtAccident fullTimeSecondaryOrPostSecondary

/-- Section 26.2. 12-month entitlement gate and minimum gross income. -/
def catastrophicFloorApplies
    (date monthTwelveAnniversary : Nat) (qualifyingCatastrophicInjuryOrSequelae accidentCaused entitledAtMonthTwelveUnderDivision : Prop) : Prop :=
  monthTwelveAnniversary ≤ date ∧ qualifyingCatastrophicInjuryOrSequelae ∧ accidentCaused ∧ entitledAtMonthTwelveUnderDivision

/-- Section 27. Current studies and presumed full-time attendance until the first terminating event. -/
def currentStudies
    (admittedOnAccidentDate secondaryOrPostSecondaryProgram : Prop) : Prop :=
  admittedOnAccidentDate ∧ secondaryOrPostSecondaryProgram

/-- Section 28. Study-delay payment before scheduled completion for qualifying students age 16 or older. -/
def olderStudentDelayIndemnityEligible
    (ageAtAccident date scheduledCompletion : Nat) (fullTimeSecondaryOrPostSecondary accidentPreventedCurrentStudies studiesDelayed : Prop) : Prop :=
  16 ≤ ageAtAccident ∧ date < scheduledCompletion ∧ fullTimeSecondaryOrPostSecondary ∧ accidentPreventedCurrentStudies ∧ studiesDelayed

/-- Section 29. $5,500 per missed year or term, with $11,000 annual post-secondary cap. -/
def olderStudentDelayAmountDollars
    (level : OlderStudentLevel) (missedUnitsInYear : Nat) : Nat :=
  level.delayAmountDollars missedUnitsInYear

/-- Section 29.1. Benefit-loss payment up to scheduled completion, with hypothetical benefits deemed gross income. -/
def olderStudentBenefitLossEligible
    (date scheduledCompletion : Nat) (entitledToBenefitsAtAccident accidentCausedContinuingLoss : Prop) : Prop :=
  date ≤ scheduledCompletion ∧ entitledToBenefitsAtAccident ∧ accidentCausedContinuingLoss

/-- Section 30. Additional payment while actual or counterfactual work is available and accident prevents it, subject to completion cutoff. -/
def olderStudentEmploymentLossEligible
    (date scheduledCompletion : Nat) (availableEmploymentLostBecauseOfAccident : Prop) : Prop :=
  date ≤ scheduledCompletion ∧ availableEmploymentLostBecauseOfAccident

/-- Section 31. Salary, higher self-employed basis, or combined lost-job gross income. -/
def studentEmploymentGrossBasis
    (income : EmploymentIncome) : Nat :=
  income.grossBasis

/-- Section 32. Post-scheduled completion indemnity if both incapacities persist. -/
def afterScheduledCompletionEligible
    (date scheduledCompletion : Nat) (accidentPreventsStudies accidentPreventsAllEmployment : Prop) : Prop :=
  scheduledCompletion < date ∧ accidentPreventsStudies ∧ accidentPreventsAllEmployment

/-- Section 33. Entitlement after finishing or leaving studies. Separate timing and section 29 amount helpers support early completion. -/
def afterOlderStudentResumptionEligible
    (date actualEnd : Nat) (resumedStudies accidentPreventsAllEmployment : Prop) : Prop :=
  actualEnd ≤ date ∧ resumedStudies ∧ accidentPreventsAllEmployment

/-- Section 34. July 1 to June 30 school year and kindergarten through grade 6 elementary level. -/
def schoolYearStartAndEnd
    (startingYear : Nat) : (Nat × Nat × Nat) × (Nat × Nat × Nat) :=
  ((startingYear, 7, 1), (startingYear + 1, 6, 30))

/-- Section 35. Under-16 study-delay indemnity and cessation at age-16 school-year end. -/
def youngerStudentDelayEligible
    (ageAtAccident date schoolYearEndAt16 : Nat) (accidentPreventsStudies studiesDelayed : Prop) : Prop :=
  ageAtAccident < 16 ∧ date < schoolYearEndAt16 ∧ accidentPreventsStudies ∧ studiesDelayed

/-- Section 36. $3,000 or $5,500 per missed school year, depending on level. -/
def youngerStudentDelayAmountDollars
    (level : YoungerStudentLevel) (years : Nat) : Nat :=
  level.delayAmountDollars years

/-- Section 36.1. Benefit-loss payment capped at age-16 school-year end, with qualifying benefits deemed gross income. -/
def youngerStudentBenefitLossEligible
    (date schoolYearEndAt16 : Nat) (entitledToBenefitsAtAccident accidentCausedContinuingLoss : Prop) : Prop :=
  date ≤ schoolYearEndAt16 ∧ entitledToBenefitsAtAccident ∧ accidentCausedContinuingLoss

/-- Section 37. Actual or counterfactual employment loss up to cutoff, with section 31 basis and higher-only rule during overlap with section 39. -/
def youngerStudentEmploymentLossEligible
    (date schoolYearEndAt16 : Nat) (availableEmploymentLostBecauseOfAccident : Prop) : Prop :=
  date ≤ schoolYearEndAt16 ∧ availableEmploymentLostBecauseOfAccident

/-- Section 38. Entitlement from age-16 school-year end if both incapacities persist. -/
def afterAge16SchoolYearEligible
    (date schoolYearEndAt16 : Nat) (accidentPreventsStudies accidentPreventsAllEmployment : Prop) : Prop :=
  schoolYearEndAt16 ≤ date ∧ accidentPreventsStudies ∧ accidentPreventsAllEmployment

/-- Section 39. Entitlement from studies' end. Separate timing and section 36 amount helpers support early completion. -/
def afterYoungerStudentResumptionEligible
    (date actualEnd : Nat) (resumedStudies accidentPreventsAllEmployment : Prop) : Prop :=
  actualEnd ≤ date ∧ resumedStudies ∧ accidentPreventsAllEmployment

end QuebecLaw.AutomobileInsurance.IncomeReplacement
