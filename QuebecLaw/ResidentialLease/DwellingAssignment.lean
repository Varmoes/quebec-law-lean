import Std.Time

namespace QuebecLaw.ResidentialLease

/-- The reason for an effective refusal already classified under the applicable procedure. -/
inductive DwellingAssignmentRefusal where
  | noEffectiveRefusal
  | seriousReason
  | otherReason
  deriving Repr, DecidableEq

inductive Article1978_2Effect where
  | noResiliationUnderArticle1978_2
  | missingAssignmentDate
  | resiliatedOn (date : Std.Time.PlainDate)
  deriving Repr, DecidableEq

/--
The effect of refusal after the lessor is notified of a proposed assignment.
The proposed date is the one stated in the lessee's notice. Notice validity
and whether the refusal was effectively communicated are supplied facts.
-/
def article1978_2Effect (refusal : DwellingAssignmentRefusal)
    (assignmentDateStatedInNotice : Option Std.Time.PlainDate) : Article1978_2Effect :=
  match refusal with
  | .noEffectiveRefusal | .seriousReason => .noResiliationUnderArticle1978_2
  | .otherReason =>
    match assignmentDateStatedInNotice with
    | none => .missingAssignmentDate
    | some date => .resiliatedOn date

theorem article1978_2_resiliatedOn_iff (refusal : DwellingAssignmentRefusal)
    (statedDate : Option Std.Time.PlainDate) (date : Std.Time.PlainDate) :
    article1978_2Effect refusal statedDate = .resiliatedOn date ↔
      refusal = .otherReason ∧ statedDate = some date := by
  cases refusal <;> cases statedDate <;> simp [article1978_2Effect]

/-- Consideration includes money and other forms of value exacted for assignment. -/
def article1978_3MeetsConsiderationRule (lesseeExactsConsideration : Bool) : Bool :=
  !lesseeExactsConsideration

/-- All amounts use the same rental period and are allocated before the check. -/
structure Article1978_4SubleaseCharges where
  rentPaidToLessorInCents : Nat
  costOfServicesOfferedInCents : Nat
  reasonableLesseeOwnedMovableUseExpensesInCents : Nat
  deriving Repr

def Article1978_4SubleaseCharges.maximumDemandInCents
    (charges : Article1978_4SubleaseCharges) : Nat :=
  charges.rentPaidToLessorInCents + charges.costOfServicesOfferedInCents +
    charges.reasonableLesseeOwnedMovableUseExpensesInCents

/-- The amount demanded includes rent and any amounts for services and movable use. -/
def Article1978_4SubleaseCharges.checkDemand (charges : Article1978_4SubleaseCharges)
    (amountDemandedInCents : Nat) : Bool :=
  decide (amountDemandedInCents ≤ charges.maximumDemandInCents)

theorem Article1978_4SubleaseCharges.checkDemand_iff
    (charges : Article1978_4SubleaseCharges) (amountDemandedInCents : Nat) :
    charges.checkDemand amountDemandedInCents = true ↔
      amountDemandedInCents ≤
        charges.rentPaidToLessorInCents + charges.costOfServicesOfferedInCents +
          charges.reasonableLesseeOwnedMovableUseExpensesInCents := by
  simp [checkDemand, maximumDemandInCents]

end QuebecLaw.ResidentialLease
