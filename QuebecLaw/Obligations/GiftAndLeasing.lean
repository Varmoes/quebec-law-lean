namespace QuebecLaw.Obligations

/-- Article 1841's default applies even to a gift by particular title. -/
def article1841DefaultMortisCausaRevocability (irrevocabilityStipulated : Bool) : Bool :=
  !irrevocabilityStipulated

structure Article1841GratuitousDispositionFacts where
  irrevocabilityStipulated : Bool
  doneeConsented : Bool
  allOtherInterestedPersonsConsented : Bool
  propertyOfLittleValueOrCustomaryPresent : Bool
  deriving Repr

/-- Applies to a gratuitous disposition inter vivos or by will. -/
def Article1841GratuitousDispositionFacts.allowedUnderArticle1841
    (facts : Article1841GratuitousDispositionFacts) : Bool :=
  !facts.irrevocabilityStipulated ||
    (facts.doneeConsented && facts.allOtherInterestedPersonsConsented) ||
    facts.propertyOfLittleValueOrCustomaryPresent

/-- Stipulating irrevocability does not divest the donor or restrict onerous alienation under this rule. -/
def article1841OnerousDispositionUnaffected : Bool := true

structure Article1842LeasingFacts where
  movablePropertyMadeAvailable : Bool
  fixedTerm : Bool
  consideration : Bool
  acquiredByLessorFromThirdPerson : Bool
  acquiredAtLesseeRequestAndAccordingToInstructions : Bool
  enterprisePurpose : Bool
  deriving Repr

def Article1842LeasingFacts.classifiesAsLeasing (facts : Article1842LeasingFacts) : Bool :=
  facts.movablePropertyMadeAvailable && facts.fixedTerm && facts.consideration &&
    facts.acquiredByLessorFromThirdPerson && facts.acquiredAtLesseeRequestAndAccordingToInstructions &&
    facts.enterprisePurpose

/-- Attachment to an immovable does not defeat retention of individuality. -/
def article1843RetainsMovableNature (leasingContractStillInForce propertyRetainsIndividuality :
    Bool) : Bool :=
  leasingContractStillInForce && propertyRetainsIndividuality

def article1844DisclosureDutyMet (leasingDisclosedInActOfPurchase : Bool) : Bool :=
  leasingDisclosedInActOfPurchase

inductive Article1845WarrantySource where
  | legalUnderSale
  | conventionalUnderSale
  | other
  deriving Repr, DecidableEq

/-- Direct warranty effect against the seller in favor of the lessee. -/
def Article1845WarrantySource.sellerDirectlyBound (warranty : Article1845WarrantySource) : Bool :=
  match warranty with
  | .legalUnderSale | .conventionalUnderSale => true
  | .other => false

/-- Includes losses due to superior force. -/
def article1846LesseeBearsRiskOfLoss (lesseeTookPossession : Bool) : Bool :=
  lesseeTookPossession

def article1846LesseeBearsMaintenanceOrRepairExpense (expenseIsMaintenanceOrRepair : Bool) :
    Bool :=
  expenseIsMaintenanceOrRepair

inductive Article1847OwnershipOpposability where
  | unpublishedNotOpposable
  | opposableFromContractDate
  | publishedWithoutRelationBackToContractDate
  deriving Repr, DecidableEq

/-- The day count refers to effective publication from the date of the leasing contract. -/
def article1847OwnershipOpposability (daysToPublication : Option Nat) :
    Article1847OwnershipOpposability :=
  match daysToPublication with
  | none => .unpublishedNotOpposable
  | some days =>
    if days ≤ 7 then .opposableFromContractDate else .publishedWithoutRelationBackToContractDate

def article1847OwnershipTransferOpposable (transferPublished : Bool) : Bool :=
  transferPublished

def article1848LesseeMayConsiderResolved (lessorInDefault nondeliveryWithinReasonableTimeAfterContract
    nondeliveryWithinTimeFixedInDemand : Bool) : Bool :=
  lessorInDefault &&
    (nondeliveryWithinReasonableTimeAfterContract || nondeliveryWithinTimeFixedInDemand)

/--
Treats the received prestations as an assessed monetary amount. The classified
reasonable deduction accounts for a benefit derived by the lessee and cannot
exceed the amount subject to restitution in this model.
-/
def article1849RestitutionAfterBenefitDeduction (leasingResolved lesseeDerivedBenefit : Bool)
    (receivedPrestationsValue reasonableBenefitAmount : Nat) : Option Nat :=
  if leasingResolved then
    some (if lesseeDerivedBenefit then receivedPrestationsValue - reasonableBenefitAmount
      else receivedPrestationsValue)
  else none

theorem article1849_deductionCannotIncreaseReturnedValue (resolved benefit : Bool)
    (received reasonable returned : Nat)
    (result : article1849RestitutionAfterBenefitDeduction resolved benefit received reasonable =
      some returned) : returned ≤ received := by
  cases resolved <;> cases benefit <;> simp [article1849RestitutionAfterBenefitDeduction] at result
  · exact result ▸ Nat.le_refl received
  · exact result ▸ Nat.sub_le _ _

/-- The option must be provided in the contract and duly exercised. -/
def article1850PropertyReturnRequired (leasingEnded validAcquisitionOptionExercised : Bool) :
    Bool :=
  leasingEnded && !validAcquisitionOptionExercised

end QuebecLaw.Obligations
