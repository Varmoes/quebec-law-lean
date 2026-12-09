import Std.Time

namespace QuebecLaw.ResidentialLease

/-- The clearance duty arises on resiliation or when the lessee vacates. -/
def article1978ClearanceRequired (leaseResiliated lesseeVacated : Bool) : Bool :=
  leaseResiliated || lesseeVacated

inductive RemainingMovableOwnership where
  | lessor
  | other
  deriving Repr, DecidableEq

/-- Whether the dwelling is clear of movable effects other than the lessor's. -/
def article1978IsCleared (remainingEffects : List RemainingMovableOwnership) : Bool :=
  remainingEffects.all (fun owner => decide (owner = .lessor))

theorem article1978_isCleared_iff (remainingEffects : List RemainingMovableOwnership) :
    article1978IsCleared remainingEffects = true ↔
      ∀ owner ∈ remainingEffects, owner = .lessor := by
  simp [article1978IsCleared, List.all_eq_true]

/--
Identifies when the Book on Property rules apply to effects left by the lessee.
The conditions for any particular method of disposal are assessed under those rules.
-/
def article1978RoutesToForgottenPropertyRules
    (leaseEnded lesseeAbandoned lesseeLeftEffects : Bool) : Bool :=
  (leaseEnded || lesseeAbandoned) && lesseeLeftEffects

inductive Article1978_1Assessment where
  | outsideDwellingLease
  | statesDateFixedByLessee
  | missingOrDifferentDate
  deriving Repr, DecidableEq

/-- The additional date requirement for an article 1870 notice assigning a dwelling lease. -/
def article1978_1CheckAssignmentDate (dwellingLease : Bool)
    (dateFixedByLessee : Std.Time.PlainDate) (dateStated : Option Std.Time.PlainDate) :
    Article1978_1Assessment :=
  if !dwellingLease then .outsideDwellingLease
  else if dateStated = some dateFixedByLessee then .statesDateFixedByLessee
  else .missingOrDifferentDate

theorem article1978_1_hasRequiredDate_iff (dwellingLease : Bool)
    (fixedDate : Std.Time.PlainDate) (statedDate : Option Std.Time.PlainDate) :
    article1978_1CheckAssignmentDate dwellingLease fixedDate statedDate =
      .statesDateFixedByLessee ↔ dwellingLease = true ∧ statedDate = some fixedDate := by
  cases dwellingLease <;> simp [article1978_1CheckAssignmentDate]

end QuebecLaw.ResidentialLease
