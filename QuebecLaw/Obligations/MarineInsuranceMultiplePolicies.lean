import QuebecLaw.Obligations.LiabilityInsurance
import QuebecLaw.Obligations.MarineInsuranceAverageAndIndemnity

namespace QuebecLaw.Obligations

/-- Qualifying policies were effected by or on behalf of the insured. The aggregate covers the overlapping slice. -/
def article2621OverInsuredByDoubleInsurance
    (qualifyingPolicyCount aggregateSumsInsured recoverableIndemnity : Nat)
    (sameAdventureAndOverlappingInterest : Bool) : Bool :=
  sameAdventureAndOverlappingInterest && decide (2 ≤ qualifyingPolicyCount) &&
    decide (recoverableIndemnity < aggregateSumsInsured)

/-- Double insurance permits the insured to choose the order of claims. -/
def article2622MayChoosePaymentOrder (overInsuredByDoubleInsurance : Bool) : Bool :=
  overInsuredByDoubleInsurance

def article2622ReceiptsWithinLimit (totalReceipts recoverableIndemnity : Nat) : Bool :=
  decide (totalReceipts ≤ recoverableIndemnity)

inductive MarineInsuranceCreditBasis where
  | contractValuation (amount : Nat)
  | fullInsurableValue (amount : Nat)
  deriving Repr, DecidableEq

/-- This is the remaining valuation basis after credit, before other claim limits. -/
def article2623BasisAfterCredit (basis : MarineInsuranceCreditBasis)
    (receivedUnderOtherContracts : Nat) : Nat :=
  match basis with
  | .contractValuation amount | .fullInsurableValue amount => amount - receivedUnderOtherContracts

def article2624ExcessHeldForInsurers (totalReceived recoverableIndemnity : Nat) : Nat :=
  totalReceived - recoverableIndemnity

/-- Exact, unreduced contribution share for a recoverable loss under double insurance.
Inputs are statutory contribution weights under the respective contracts. The other-insurer
total excludes this insurer. -/
def article2625ContributionShare (recoverableLoss thisInsurerLiability otherInsurersLiability : Nat) :
    Option MarineIndemnityFraction :=
  let totalLiability := thisInsurerLiability + otherInsurersLiability
  if totalLiability == 0 || totalLiability < recoverableLoss then none
  else some ⟨recoverableLoss * thisInsurerLiability, totalLiability⟩

/-- Numerical test for payment beyond the allocated share. -/
def article2625RecourseForExcess (payment : Nat)
    (share : MarineIndemnityFraction) : Bool :=
  decide (0 < share.denominator) && decide (share.numerator < payment * share.denominator)

def article2626SelfInsuredBalance (valuationBasis sumInsured : Nat) : Nat :=
  valuationBasis - sumInsured

def article2627MutualMarineInsurance (participants : Nat)
    (agreeToMutuallyInsureMarineLosses : Bool) : Bool :=
  agreeToMutuallyInsureMarineLosses && decide (2 ≤ participants)

/-- Section rules continue to apply to a mutual contract except those relating to premium. -/
def article2627SectionRuleApplies (mutualMarineContract ruleRelatesToPremium : Bool) : Bool :=
  mutualMarineContract && !ruleRelatesToPremium

/-- The replacement for a premium is a qualifying arrangement agreed upon by the parties. -/
def article2627MaySubstitutePremiumArrangement (mutualMarineContract arrangementAgreed : Bool) :
    Bool :=
  mutualMarineContract && arrangementAgreed

/-- A classified deviation from the incorporated rules of articles 2500–2502. -/
def article2628StipulationNull (inconsistentWithIncorporatedRules : Bool) : Bool :=
  inconsistentWithIncorporatedRules

def article2628DirectActionTargets (injuredThirdPerson : Bool) :
    List Article2501DirectActionTarget :=
  article2501AvailableDirectActionTargets injuredThirdPerson

end QuebecLaw.Obligations
