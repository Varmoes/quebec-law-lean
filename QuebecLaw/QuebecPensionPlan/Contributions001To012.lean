import Std

namespace QuebecLaw.QuebecPensionPlan.Contributions001To012

/-- The regulation and source version must apply to the verified payroll event. -/
structure Applicability where
  verifiedEdition : Prop
  verifiedPayrollEvent : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedEdition ∧ a.verifiedPayrollEvent

/-- Section 1. Non-continuous employment under the regulation's ordinary definitions. -/
def nonContinuousEmployment (a : Applicability) (payPeriodDays : Nat)
    (employerOperatesBusiness employerHasFullTimeEmployee
      normallyWorksSameKindInTurnForMultipleEmployers : Prop) : Prop :=
  a.verified ∧ (employerOperatesBusiness ∨ employerHasFullTimeEmployee) ∧
    (payPeriodDays < 7 ∨ normallyWorksSameKindInTurnForMultipleEmployers)

/-- Section 2. Continuous employment exemption, before the floor and truncation.
Use regular pay periods per year or eligible irregular-period days in the current year. -/
def continuousExemption (a : Applicability) (yearlyExemptionCents : Nat)
    (regularPayPeriods : Option Nat) (irregularDays numerator denominator : Nat) : Prop :=
  a.verified ∧ 0 < denominator ∧
    match regularPayPeriods with
    | some periods => 0 < periods ∧ numerator * periods = yearlyExemptionCents * denominator
    | none => 365 * numerator = yearlyExemptionCents * irregularDays * denominator

/-- Section 3. Continuous-employment exemption cannot fall below the prescribed fraction. -/
def continuousExemptionFloor (a : Applicability)
    (yearlyExemption numerator denominator : Nat) (hasRegularPayPeriod : Bool) : Prop :=
  a.verified ∧ 0 < denominator ∧ yearlyExemption * denominator ≤
    numerator * (if hasRegularPayPeriod then 53 else 52)

/-- Section 4. Non-continuous exemption before cent truncation, in verified whole units. -/
def nonContinuousExemption (a : Applicability)
    (yearlyExemptionCents paidUnits numerator denominator : Nat) (paidHourly : Bool) : Prop :=
  a.verified ∧ 0 < denominator ∧
    numerator * (if paidHourly then 2000 else 240) =
      yearlyExemptionCents * paidUnits * denominator

/-- Section 5. Discard the fraction of a cent of the exemption. -/
def truncatedExemption (a : Applicability) (numerator denominator cents : Nat) : Prop :=
  a.verified ∧ 0 < denominator ∧ cents = numerator / denominator

/-- Sections 6 and 8. The archived employee rates in thousandths of a percent. -/
def combinedRate (year : Nat) : Option Nat :=
  if year < 1987 then none
  else if year ≤ 1996 then some (1900 + 100 * (year - 1987))
  else if year = 1997 then some 3000
  else if year = 1998 then some 3200
  else if year ≤ 2002 then some (3500 + 400 * (year - 1999))
  else if year ≤ 2011 then some 4950
  else if year ≤ 2017 then some (5025 + 75 * (year - 2012))
  else if year = 2018 then some 5400
  else if year = 2019 then some 5550
  else if year = 2020 then some 5700
  else if year = 2021 then some 5900
  else if year = 2022 then some 6150
  else some 6400

/-- Section 6. Exact pre-rounding amount under the rate method, with exemption counted once. -/
def combinedDeduction (a : Applicability)
    (year eligibleWagesCents exemptionCents numerator denominator : Nat)
    (exemptionCountedOnce : Prop) : Prop :=
  a.verified ∧ exemptionCountedOnce ∧ 0 < denominator ∧
    ∃ rate, combinedRate year = some rate ∧
      100000 * numerator = rate * (eligibleWagesCents - exemptionCents) * denominator

def roundedHalfUp (numerator denominator cents : Nat) : Prop :=
  0 < denominator ∧ cents = (2 * numerator + denominator) / (2 * denominator)

/-- Section 7. Half-cent and larger fractions round up for the rate method. -/
def roundCombinedDeduction (a : Applicability) (numerator denominator cents : Nat) : Prop :=
  a.verified ∧ roundedHalfUp numerator denominator cents

/-- Section 7.1. A positive amount of wages above exemption gives a minimum one-cent result. -/
def combinedMinimum (a : Applicability) (eligibleWages exemption deduction : Nat) : Prop :=
  a.verified ∧ (exemption < eligibleWages → 1 ≤ deduction)

/-- Section 8. Compare against verified annual maximum and aggregate prior deductions.
The annual maximum is supplied in common units after independently verified calculation. -/
def combinedDeductionCeiling (a : Applicability)
    (annualMaximum previousApplicableDeductions currentDeduction : Nat) : Prop :=
  a.verified ∧ currentDeduction ≤ annualMaximum - previousApplicableDeductions

/-- Section 8.1. Four percent of new salary above the greater of prior salary and annual threshold. -/
def secondAdditionalDeduction (a : Applicability)
    (year currentWages priorWages maximumPensionable numerator denominator : Nat) : Prop :=
  a.verified ∧ 2023 < year ∧ 0 < denominator ∧
    100 * numerator = 4 * (priorWages + currentWages - max priorWages maximumPensionable) *
      denominator

/-- Section 8.2. Half-up cent rounding for second additional contribution. -/
def roundSecondAdditionalDeduction (a : Applicability)
    (numerator denominator cents : Nat) : Prop :=
  a.verified ∧ roundedHalfUp numerator denominator cents

/-- Section 8.3. Ordinary second additional ceiling using an exact 4% annual maximum.
The bound uses an independently verified weighted aggregate of prior deductions in cents. -/
def secondAdditionalCeiling (a : Applicability)
    (year additionalMaxEarnings priorDeductions currentDeduction : Nat) : Prop :=
  a.verified ∧ 2023 < year ∧
    100 * currentDeduction ≤ 4 * additionalMaxEarnings - 100 * priorDeductions

end QuebecLaw.QuebecPensionPlan.Contributions001To012
