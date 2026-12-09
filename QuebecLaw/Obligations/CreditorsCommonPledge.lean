import QuebecLaw.Obligations.CivilLiabilityLimitsAndManagement

namespace QuebecLaw.Obligations

/-- The general pledge attaches to debtor property, subject to the applicable exclusions. -/
def article2644CommonPledgeBaseline (propertyBelongsToDebtor : Bool) : Bool :=
  propertyBelongsToDebtor

inductive Article2645PropertyAgreement where
  | noLimitingAgreement
  | limitedToDesignatedProperty (propertyDesignated : Bool)
  deriving Repr, DecidableEq

structure Article2645PropertyFacts where
  debtorPersonallyBound : Bool
  propertyBelongsToDebtor : Bool
  exemptFromSeizure : Bool
  partOfSeparatePatrimonyPermittedByLaw : Bool
  creditorAgreement : Article2645PropertyAgreement
  deriving Repr

/-- The general rule applies to both movable and immovable, present and future debtor property. -/
def Article2645PropertyFacts.availableForPerformance (facts : Article2645PropertyFacts) :
    Bool :=
  facts.debtorPersonallyBound && facts.propertyBelongsToDebtor && !facts.exemptFromSeizure &&
    !facts.partOfSeparatePatrimonyPermittedByLaw &&
    match facts.creditorAgreement with
    | .noLimitingAgreement => true
    | .limitedToDesignatedProperty designated => designated

/-- The rule is a route to judicial proceedings rather than authorization to seize personally. -/
def article2646MaySeekJudicialSeizureAndSale (qualifyingClaimAgainstDebtor propertyBelongsToDebtor : Bool) :
    Bool :=
  qualifyingClaimAgainstDebtor && propertyBelongsToDebtor

/--
The default fraction for concurrent creditors when no preference affects the
distribution. The amount available to satisfy the claims is capped at their
total; distributions after fees, deductions and priorities are assessed separately.
-/
def article2646ProportionalDistribution (creditorsClaimTogether preferenceAffectsDistribution :
    Bool) (availableSaleProceeds claimAmount : Nat) (otherClaimAmounts : List Nat) :
    Option LiabilityFraction :=
  let total := claimAmount + otherClaimAmounts.sum
  if creditorsClaimTogether && !preferenceAffectsDistribution && decide (0 < total) then
    some ⟨min availableSaleProceeds total * claimAmount, total⟩
  else none

inductive Article2647PreferenceBasis where
  | priorClaim
  | hypothec
  | other
  deriving Repr, DecidableEq

def Article2647PreferenceBasis.isLegalCauseOfPreference (basis : Article2647PreferenceBasis) :
    Bool :=
  decide (basis ≠ .other)

inductive Article2648CodeExemption where
  | exemptUnderCode
  | validlyExcludedFromSeizureUnderCode
  | none
  deriving Repr, DecidableEq

/-- Applies to the property or portion being assessed, within procedural limits. -/
def article2648BarsSeizure (codeExemption : Article2648CodeExemption)
    (withinApplicableProceduralLimit : Bool) : Bool :=
  decide (codeExemption ≠ .none) && withinApplicableProceduralLimit

structure Article2649StipulationFacts where
  stipulatedInGratuitousAct : Bool
  temporary : Bool
  seriousAndLegitimateInterest : Bool
  publishedInAppropriateRegister : Bool
  deriving Repr

def Article2649StipulationFacts.conditionsForEffectMet (facts : Article2649StipulationFacts) :
    Bool :=
  facts.stipulatedInGratuitousAct && facts.temporary && facts.seriousAndLegitimateInterest

def Article2649StipulationFacts.opposableToThirdPersons (facts : Article2649StipulationFacts) :
    Bool :=
  facts.conditionsForEffectMet && facts.publishedInAppropriateRegister

/-- Even an otherwise effective stipulation yields to the Code to the extent seizure is permitted. -/
def Article2649StipulationFacts.blocksSeizure (facts : Article2649StipulationFacts)
    (claimantThirdPerson codePermitsSeizureOfAssessedPropertyOrPortion : Bool) : Bool :=
  (if claimantThirdPerson then facts.opposableToThirdPersons else facts.conditionsForEffectMet) &&
    !codePermitsSeizureOfAssessedPropertyOrPortion

end QuebecLaw.Obligations
