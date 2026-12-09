namespace QuebecLaw.ResidentialLease

/-- The three paths to low-rental housing status under art. 1984. -/
structure Article1984DwellingFacts where
  inLowRentalHousingOwnedOrAdministeredBySHQOrSubsidizedLegalPerson : Bool
  inOtherBuildingAndRentFixedUnderSHQBylaws : Bool
  shqAgreedToContributeToRent : Bool
  lesseeSelectedByAssociationConstitutedForPurposeUnderSHQAct : Bool
  deriving Repr

def Article1984DwellingFacts.isLowRentalHousing (facts : Article1984DwellingFacts) : Bool :=
  facts.inLowRentalHousingOwnedOrAdministeredBySHQOrSubsidizedLegalPerson ||
    facts.inOtherBuildingAndRentFixedUnderSHQBylaws || facts.shqAgreedToContributeToRent

/-- The association exception concerns the register and eligibility list provisions. -/
def Article1984DwellingFacts.registerAndListRulesApply (facts : Article1984DwellingFacts) :
    Bool :=
  facts.isLowRentalHousing &&
    !(facts.shqAgreedToContributeToRent &&
      facts.lesseeSelectedByAssociationConstitutedForPurposeUnderSHQAct)

theorem Article1984DwellingFacts.noRegisterOrListRulesForQualifyingAssociation
    (facts : Article1984DwellingFacts) (contribution : facts.shqAgreedToContributeToRent = true)
    (association : facts.lesseeSelectedByAssociationConstitutedForPurposeUnderSHQAct = true) :
    facts.registerAndListRulesApply = false := by
  simp [registerAndListRulesApply, contribution, association]

structure Article1985AdministrationFacts where
  registerUpToDateInAccordanceWithBylaws : Bool
  eligibilityListUpToDateInAccordanceWithBylaws : Bool
  dwellingVacant : Bool
  offeredToListedPersonInAccordanceWithBylaws : Bool
  deriving Repr

/-- Checks art. 1985 duties where the register and eligibility list provisions apply. -/
def Article1985AdministrationFacts.checkDuties (facts : Article1985AdministrationFacts) :
    Bool :=
  facts.registerUpToDateInAccordanceWithBylaws &&
    facts.eligibilityListUpToDateInAccordanceWithBylaws &&
    (!facts.dwellingVacant || facts.offeredToListedPersonInAccordanceWithBylaws)

inductive Article1986ReviewGround where
  | refusedApplicationEntry
  | refusedEligibilityListing
  | removedFromEligibilityList
  | listedInWrongCategoryOrSubcategory
  deriving Repr, DecidableEq

inductive Article1986ReviewAnchor where
  | refusal
  | decision
  deriving Repr, DecidableEq

inductive Article1986ReviewOrder where
  | enterApplication
  | listPerson
  | relistPerson
  | reclassifyPerson
  deriving Repr, DecidableEq

/-- The applicant has one month from the applicable reference event. -/
def Article1986ReviewGround.reviewAnchor (ground : Article1986ReviewGround) :
    Article1986ReviewAnchor :=
  match ground with
  | .refusedApplicationEntry | .refusedEligibilityListing => .refusal
  | .removedFromEligibilityList | .listedInWrongCategoryOrSubcategory => .decision

/-- The potential order to correct the challenged decision. The lessor bears the burden. -/
def Article1986ReviewGround.potentialOrder (ground : Article1986ReviewGround) :
    Article1986ReviewOrder :=
  match ground with
  | .refusedApplicationEntry => .enterApplication
  | .refusedEligibilityListing => .listPerson
  | .removedFromEligibilityList => .relistPerson
  | .listedInWrongCategoryOrSubcategory => .reclassifyPerson

/-- A person entitled to the allocated dwelling has one month from the misallocation. -/
def article1987MayApplyForReview (applicantWasEntitled allocationWasToAnotherPerson
    appliesWithinMonthOfAllocation : Bool) : Bool :=
  applicantWasEntitled && allocationWasToAnotherPerson && appliesWithinMonthOfAllocation

inductive Article1987HousingOrder where
  | houseInEntitledCategory
  | allocateNextVacancyInEntitledCategory
  deriving Repr, DecidableEq

/-- The lessor has the burden of establishing compliance with the by-laws. -/
def article1987PotentialHousingOrder (lessorEstablishedCompliance vacancyInEntitledCategory : Bool) :
    Option Article1987HousingOrder :=
  if lessorEstablishedCompliance then none
  else if vacancyInEntitledCategory then some .houseInEntitledCategory
  else some .allocateNextVacancyInEntitledCategory

def article1987MayOrderUrgentEquivalentHousing (lessorEstablishedCompliance urgent : Bool) :
    Bool :=
  !lessorEstablishedCompliance && urgent

/-- The lessor covers excess rent for an equivalent dwelling ordered under art. 1987. -/
def article1987ExcessRentInCents (equivalentDwellingRent entitledDwellingRent : Nat) : Nat :=
  equivalentDwellingRent - entitledDwellingRent

end QuebecLaw.ResidentialLease
