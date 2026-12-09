namespace QuebecLaw.ResidentialLease

/-- Article 1956 routes low-rental housing to the rules specific to that lease. -/
def article1956RequiresSpecificProcedure (dwellingInLowRentalHousing : Bool) : Bool :=
  dwellingInLowRentalHousing

inductive RepossessionBeneficiary where
  | lessor
  | firstDegreeAscendant
  | firstDegreeDescendant
  | otherRelativeOrConnectedPerson (lessorIsMainSupport : Bool)
  | spouseAfterQualifyingSeparation (lessorRemainsMainSupport : Bool)
  | other
  deriving Repr, DecidableEq

/-- The owner-lessor and proposed-resident requirements in art. 1957. -/
def article1957MeetsBeneficiaryRequirement (lessorOwnsDwelling : Bool)
    (beneficiary : RepossessionBeneficiary) : Bool :=
  lessorOwnsDwelling && match beneficiary with
    | .lessor | .firstDegreeAscendant | .firstDegreeDescendant => true
    | .otherRelativeOrConnectedPerson mainSupport => mainSupport
    | .spouseAfterQualifyingSeparation mainSupport => mainSupport
    | .other => false

inductive RepossessionOwnership where
  | soleOwner
  | undividedShareWithSpouseAsOnlyOtherOwner
  | otherUndividedShare
  deriving Repr, DecidableEq

/-- The restriction on owners of undivided shares under art. 1958. -/
def RepossessionOwnership.satisfiesArticle1958 (ownership : RepossessionOwnership) : Bool :=
  match ownership with
  | .soleOwner | .undividedShareWithSpouseAsOnlyOtherOwner => true
  | .otherUndividedShare => false

inductive EvictionPurpose where
  | subdivision
  | substantialEnlargement
  | changeOfDestination
  | other
  deriving Repr, DecidableEq

/-- Classifies statutory grounds under art. 1959. Other restrictions still apply. -/
def EvictionPurpose.isArticle1959Ground (purpose : EvictionPurpose) : Bool :=
  match purpose with
  | .subdivision | .substantialEnlargement | .changeOfDestination => true
  | .other => false

structure SeniorOccupantFacts where
  ageInCompletedYears : Nat
  occupancyInCompletedYears : Nat
  income : Int
  lowRentalIncomeMaximum : Nat
  deriving Repr

def SeniorOccupantFacts.protectedUnderArticle1959_1 (facts : SeniorOccupantFacts) : Bool :=
  decide (65 ≤ facts.ageInCompletedYears ∧ 10 ≤ facts.occupancyInCompletedYears ∧
    4 * facts.income ≤ 5 * (facts.lowRentalIncomeMaximum : Int))

theorem SeniorOccupantFacts.protectedUnderArticle1959_1_iff (facts : SeniorOccupantFacts) :
    facts.protectedUnderArticle1959_1 = true ↔
      65 ≤ facts.ageInCompletedYears ∧ 10 ≤ facts.occupancyInCompletedYears ∧
        4 * facts.income ≤ 5 * (facts.lowRentalIncomeMaximum : Int) := by
  simp [protectedUnderArticle1959_1]

inductive Article1959_1Action where
  | eviction
  | repossessForLessor (lessorAge : Nat)
  | repossessForBeneficiary (beneficiaryAge : Nat) (lessorAge : Nat)
      (lessorOwnerOccupantInSameImmovable : Bool)
  deriving Repr, DecidableEq

private def Article1959_1Action.hasRepossessionException (action : Article1959_1Action) :
    Bool :=
  match action with
  | .eviction => false
  | .repossessForLessor lessorAge => decide (65 ≤ lessorAge)
  | .repossessForBeneficiary beneficiaryAge lessorAge ownerOccupant =>
    decide (65 ≤ beneficiaryAge) || (ownerOccupant && decide (65 ≤ lessorAge))

/--
Whether art. 1959.1 bars the particular action. Supply the applicable
income maximum under the low-rental housing allocation rules for each person.
-/
def article1959_1Bars (action : Article1959_1Action) (lessee : SeniorOccupantFacts)
    (spouse : Option SeniorOccupantFacts) : Bool :=
  (lessee.protectedUnderArticle1959_1 ||
    (spouse.map SeniorOccupantFacts.protectedUnderArticle1959_1).getD false) &&
    !action.hasRepossessionException

theorem article1959_1_evictionBar_iff (lessee : SeniorOccupantFacts)
    (spouse : Option SeniorOccupantFacts) :
    article1959_1Bars .eviction lessee spouse = true ↔
      lessee.protectedUnderArticle1959_1 = true ∨
        (spouse.map SeniorOccupantFacts.protectedUnderArticle1959_1).getD false = true := by
  simp [article1959_1Bars, Article1959_1Action.hasRepossessionException]

end QuebecLaw.ResidentialLease
