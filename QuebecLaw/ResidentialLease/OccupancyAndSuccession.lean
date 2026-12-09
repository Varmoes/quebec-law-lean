namespace QuebecLaw.ResidentialLease

inductive RelationshipToLessee where
  | marriedSpouse
  | civilUnionSpouse
  | parentalUnionSpouse
  | deFactoSpouse
  | relative
  | personConnectedByMarriageOrCivilUnion
  | other
  deriving Repr, DecidableEq

def RelationshipToLessee.qualifiesAfterCohabitation (relation : RelationshipToLessee)
    (livedTogetherAtLeastSixMonths : Bool) : Bool :=
  match relation with
  | .marriedSpouse | .civilUnionSpouse | .parentalUnionSpouse => true
  | .deFactoSpouse | .relative | .personConnectedByMarriageOrCivilUnion =>
    livedTogetherAtLeastSixMonths
  | .other => false

/-- Continued occupancy and notice within two months after cessation are assessed inputs. -/
def article1938OccupancyAfterCohabitation (relation : RelationshipToLessee)
    (livedTogetherAtLeastSixMonths continuesOccupancy notifiedLessorWithinTwoMonths : Bool) :
    Bool :=
  relation.qualifiesAfterCohabitation livedTogetherAtLeastSixMonths &&
    continuesOccupancy && notifiedLessorWithinTwoMonths

/-- Determine whether a co-resident acquires the lease after the lessee's death. -/
def article1938OccupancyAfterDeath (livedWithLesseeAtDeath continuesOccupancy
    notifiedLessorWithinTwoMonths : Bool) : Bool :=
  livedWithLesseeAtDeath && continuesOccupancy && notifiedLessorWithinTwoMonths

theorem article1938_occupancyAfterDeath_iff (lived continues notified : Bool) :
    article1938OccupancyAfterDeath lived continues notified = true ↔
      lived = true ∧ continues = true ∧ notified = true := by
  simp [article1938OccupancyAfterDeath, and_assoc]

inductive SuccessionRepresentative where
  | liquidator
  | heir
  deriving Repr, DecidableEq

def SuccessionRepresentative.mayAct (role : SuccessionRepresentative)
    (liquidatorExists : Bool) : Bool :=
  match role with
  | .liquidator => liquidatorExists
  | .heir => !liquidatorExists

inductive CoResidentStatusAfterDeath where
  | noCoResidentAtDeath
  | occupancyRightExercised
  | didNotExerciseByDeadline
  deriving Repr, DecidableEq

inductive SuccessionNoticeAnchor where
  | death
  | expiryOfCoResidentExercisePeriod
  deriving Repr, DecidableEq

structure SuccessionResiliationPeriod where
  noticeAnchor : SuccessionNoticeAnchor
  monthsToGiveNotice : Nat
  noticeLengthMonths : Nat
  deriving Repr, DecidableEq

/-- Select the applicable period under art. 1938 or 1939 for an authorized person. -/
def successionResiliationPeriod (representative : SuccessionRepresentative)
    (liquidatorExists : Bool) (status : CoResidentStatusAfterDeath) :
    Option SuccessionResiliationPeriod :=
  if representative.mayAct liquidatorExists then
    match status with
    | .noCoResidentAtDeath => some ⟨.death, 6, 2⟩
    | .occupancyRightExercised => none
    | .didNotExerciseByDeadline => some ⟨.expiryOfCoResidentExercisePeriod, 1, 1⟩
  else
    none

/--
After qualifying notice under art. 1939, an earlier effective date is possible
if the parties agree to one or the lessor re-leases during the notice period.
-/
def article1939EarlyResiliation (earlierDateAgreed dwellingReLeasedDuringNotice : Bool) :
    Bool :=
  earlierDateAgreed || dwellingReLeasedDuringNotice

theorem article1939_earlyResiliation_iff (agreed reLeased : Bool) :
    article1939EarlyResiliation agreed reLeased = true ↔ agreed = true ∨ reLeased = true := by
  simp [article1939EarlyResiliation]

/--
An allocated portion of a charge for personal services to the deceased lessee.
This covers charges in the rent or under a separate contract with the lessor.
Allocate any mixed-period charge before applying the rule.
-/
structure PersonalServiceCharge where
  amountInCents : Nat
  serviceProvidedDuringLesseeLifetime : Bool
  deriving Repr

/-- The personal-service portion payable by a person covered by art. 1938 or 1939. -/
def PersonalServiceCharge.payableInCents (charge : PersonalServiceCharge) : Nat :=
  if charge.serviceProvidedDuringLesseeLifetime then charge.amountInCents else 0

theorem PersonalServiceCharge.payable_eq_zero_of_outside_lifetime
    (charge : PersonalServiceCharge)
    (outsideLifetime : charge.serviceProvidedDuringLesseeLifetime = false) :
    charge.payableInCents = 0 := by
  simp [payableInCents, outsideLifetime]

end QuebecLaw.ResidentialLease
