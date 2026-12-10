namespace QuebecLaw.AutomobileInsurance.LifetimeIncomeReplacement

inductive ReferenceDate
  | birthday (age : Nat)
  | accidentAnniversary (years : Nat)
  deriving DecidableEq

structure Timing where
  baseAmountDate : ReferenceDate
  paymentsStart : ReferenceDate
  deriving DecidableEq

/-- Section 1 prescribes two different dates for the base amount and commencement. -/
def timingForAgeAtAccident (completedYears : Nat) : Option Timing :=
  if completedYears < 64 then some ⟨.birthday 67, .birthday 68⟩
  else if completedYears == 64 then some ⟨.accidentAnniversary 3, .accidentAnniversary 4⟩
  else none

inductive DayReading
  | distinctEligibleCategories
  | literalEnglishConjunction

structure DayFacts where
  dateYYYYMMDD : Nat
  insideAgeWindow : Bool
  receivedIndemnityStillPayableAtReferenceDate : Bool
  suspendedUnder83_29 : Bool
  receivedWithoutEntitlement : Bool

def eligibleDay (reading : DayReading) (day : DayFacts) : Bool :=
  day.insideAgeWindow && !day.receivedWithoutEntitlement &&
    (match reading with
     | .distinctEligibleCategories =>
       day.receivedIndemnityStillPayableAtReferenceDate || day.suspendedUnder83_29
     | .literalEnglishConjunction =>
       day.receivedIndemnityStillPayableAtReferenceDate && day.suspendedUnder83_29)

/-- The input has one reconciled record per day. -/
def qualifyingDayCount (reading : DayReading) (days : List DayFacts) : Nat :=
  min 14610 (((days.filter (eligibleDay reading)).map (·.dateYYYYMMDD)).eraseDups.length)

/-- Sections 1 and 3. The base amount is in cents after any section 55 reduction
    and before the other reductions mentioned in section 1. -/
def computedIndemnityCents (baseAmountCents qualifyingDays : Nat) : Nat :=
  let numerator := 2 * baseAmountCents * min qualifyingDays 14610
  let denominator := 5 * 14610
  (2 * numerator + denominator) / (2 * denominator)

structure AccidentIndemnity where
  baseAmountCents : Nat
  qualifyingDays : Nat

/-- Section 2 requires independent computation and rounding for each indemnity. -/
def computeEachIndemnity (accidents : List AccidentIndemnity) : List Nat :=
  accidents.map fun accident => computedIndemnityCents accident.baseAmountCents accident.qualifyingDays

end QuebecLaw.AutomobileInsurance.LifetimeIncomeReplacement
