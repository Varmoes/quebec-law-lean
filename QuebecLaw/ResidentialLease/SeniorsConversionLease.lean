import QuebecLaw.ResidentialLease.RentFixingRestriction

namespace QuebecLaw.ResidentialLease

/-- Amounts refer to the same rental period. Costs are the portions of the old rent. -/
structure ConversionRentFacts where
  previousRentInCents : Nat
  discontinuedBenefitCostsInCents : List Nat
  permittedAdjustmentInCents : Int
  deriving Repr

/-- The adjustment is supplied after assessment under the rent-fixing regulations. -/
def ConversionRentFacts.requiredRentInCents (facts : ConversionRentFacts) : Int :=
  (facts.previousRentInCents : Int) -
    (facts.discontinuedBenefitCostsInCents.sum : Int) + facts.permittedAdjustmentInCents

def ConversionRentFacts.matchesRequiredRent (facts : ConversionRentFacts)
    (proposedRentInCents : Nat) : Bool :=
  decide ((proposedRentInCents : Int) = facts.requiredRentInCents)

theorem ConversionRentFacts.matchesRequiredRent_eq_true_iff (facts : ConversionRentFacts)
    (proposedRentInCents : Nat) :
    facts.matchesRequiredRent proposedRentInCents = true ↔
      (proposedRentInCents : Int) = (facts.previousRentInCents : Int) -
        (facts.discontinuedBenefitCostsInCents.sum : Int) + facts.permittedAdjustmentInCents := by
  simp [matchesRequiredRent, requiredRentInCents]

/-- Classified notice facts for the first lease after a qualifying conversion. -/
structure ConversionNoticeFacts where
  givenToNewLesseeAtLeaseConclusion : Bool
  statesPreviousRent : Bool
  identifiesAllDiscontinuedBenefits : Bool
  statesCostOfEachDiscontinuedBenefit : Bool
  deriving Repr

def ConversionNoticeFacts.checkArticle1955_1 (facts : ConversionNoticeFacts) : Bool :=
  facts.givenToNewLesseeAtLeaseConclusion && facts.statesPreviousRent &&
    facts.identifiesAllDiscontinuedBenefits && facts.statesCostOfEachDiscontinuedBenefit

theorem ConversionNoticeFacts.checkArticle1955_1_eq_true_iff (facts : ConversionNoticeFacts) :
    facts.checkArticle1955_1 = true ↔
      facts.givenToNewLesseeAtLeaseConclusion = true ∧ facts.statesPreviousRent = true ∧
        facts.identifiesAllDiscontinuedBenefits = true ∧
        facts.statesCostOfEachDiscontinuedBenefit = true := by
  simp [checkArticle1955_1, and_assoc]

inductive ConversionNoticeStatus where
  | receivedWithoutMisrepresentation
  | notReceived
  | receivedWithMisrepresentation
  deriving Repr, DecidableEq

inductive ConversionApplicationAnchor where
  | leaseConclusion
  | leaseBeginning
  | awarenessOfMisrepresentation
  deriving Repr, DecidableEq

structure ConversionApplicationPeriod where
  anchor : ConversionApplicationAnchor
  months : Nat
  deriving Repr, DecidableEq

/--
The relative filing period for a new lessee challenging the rent of the first
lease after a qualifying conversion. The caller classifies the notice.
-/
def article1955_1ApplicationPeriod (notice : ConversionNoticeStatus) :
    ConversionApplicationPeriod :=
  match notice with
  | .receivedWithoutMisrepresentation => ⟨.leaseConclusion, 1⟩
  | .notReceived => ⟨.leaseBeginning, 2⟩
  | .receivedWithMisrepresentation => ⟨.awarenessOfMisrepresentation, 2⟩

/-- The rent and notice requirements apply to the first lease after conversion. -/
def article1955_1AppliesToLease (conversion : SeniorsDwellingConversion)
    (firstLeaseAfterConversion : Bool) : Bool :=
  conversion.isArticle1955_1Conversion && firstLeaseAfterConversion

end QuebecLaw.ResidentialLease
