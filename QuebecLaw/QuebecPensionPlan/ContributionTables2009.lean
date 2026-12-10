namespace QuebecLaw.QuebecPensionPlan.ContributionTables2009

inductive Period where
  | annual52 | annual26 | annual24 | annual12 | hour | day

def Period.code : Period → String
  | .annual52 => "52"
  | .annual26 => "26"
  | .annual24 => "24"
  | .annual12 => "12"
  | .hour => "hour"
  | .day => "day"

private def bands : List String :=
  ((include_str "../../inventory/2026-12-08/r-9-2009-deduction-bands.csv").splitOn "\n").drop 1

private def matchingDeduction (period : String) (amount : Nat) (line : String) : Option Nat := do
  let [key, lower, upper, deduction] := line.splitOn "," | none
  if key != period then
    none
  else
    let lo ← lower.toNat?
    let hi ← upper.toNat?
    if lo ≤ amount && amount ≤ hi then deduction.toNat? else none

/-- The printed band for the specified pay period or rate. Amounts are in cents.
    Absence means that the published table supplies no matching numeric band. -/
def deductionCents (period : Period) (amount : Nat) : Option Nat :=
  bands.findSome? (matchingDeduction period.code amount)

/-- Table B's numeric deduction per unit, multiplied by the number of paid units.
    The applicable interpretation of the printed calculation instruction must be established. -/
def nonContinuousDeductionCents (hourly : Bool) (rate paidUnits : Nat) : Option Nat :=
  (deductionCents (if hourly then .hour else .day) rate).map (· * paidUnits)

/-- Applying a Table A band to a payroll event requires verified edition and period. -/
def tableAAmount (editionApplies employerAndPeriodVerified : Prop)
    (period : Period) (amount deduction : Nat) : Prop :=
  editionApplies ∧ employerAndPeriodVerified ∧
    (period = .annual52 ∨ period = .annual26 ∨ period = .annual24 ∨ period = .annual12) ∧
    deductionCents period amount = some deduction

end QuebecLaw.QuebecPensionPlan.ContributionTables2009
