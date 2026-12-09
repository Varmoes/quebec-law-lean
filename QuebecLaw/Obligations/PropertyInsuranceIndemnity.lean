import QuebecLaw.Obligations.InsuranceRepresentations

namespace QuebecLaw.Obligations

inductive Article2490ValuationMethod where
  | ordinaryValuation
  | policyValuationFormula
  deriving Repr, DecidableEq

def article2490ValuationMethod (policyContainsSpecialFormula : Bool) :
    Article2490ValuationMethod :=
  if policyContainsSpecialFormula then .policyValuationFormula else .ordinaryValuation

inductive Article2491PolicyValuation where
  | unvalued
  | valued (agreedValue : Nat)
  deriving Repr, DecidableEq

inductive Article2491ValueEvidence where
  | coverageAmountDoesNotProveValue
  | agreedValueConclusiveBetweenInsurerAndInsured (value : Nat)
  deriving Repr, DecidableEq

def Article2491PolicyValuation.valueEvidence (policyValuation : Article2491PolicyValuation) :
    Article2491ValueEvidence :=
  match policyValuation with
  | .unvalued => .coverageAmountDoesNotProveValue
  | .valued value => .agreedValueConclusiveBetweenInsurerAndInsured value

structure Article2492OverinsuranceEffect where
  validCoverage : Nat
  mayChargeNewPremiumForExcess : Bool
  premiumsPaidOrDueRemainEarned : Bool
  deriving Repr, DecidableEq

/-- The rule applies to excess coverage agreed without fraud. -/
def article2492OverinsuranceEffect (contractMadeWithoutFraud : Bool)
    (coverage propertyValue : Nat) : Option Article2492OverinsuranceEffect :=
  if contractMadeWithoutFraud && decide (propertyValue < coverage) then
    some ⟨propertyValue, false, true⟩
  else none

inductive Article2493Loss where
  | total
  | partialLoss (assessedLoss : Nat)
  deriving Repr, DecidableEq

/-- The insurer may not reject the risk solely because the property is underinsured. -/
def article2493UnderinsuranceAlonePermitsRefusal : Bool :=
  false

/-- Coverage, value and partial loss are assessed in a common unit. -/
def article2493Indemnity (coverage propertyValue : Nat) (loss : Article2493Loss) :
    Option DamageInsuranceIndemnityFraction :=
  if coverage < propertyValue then
    some (match loss with
      | .total => ⟨coverage, 1⟩
      | .partialLoss assessedLoss => ⟨assessedLoss * coverage, propertyValue⟩)
  else none

inductive Article2494ReservedRemedy where
  | repair
  | rebuild
  | replace
  deriving Repr, DecidableEq

/-- The insurer exercising a reserved remedy may salvage and take over the property. -/
def article2494MaySalvageAndRecoverProperty (exercisedReservedRemedy : Option Article2494ReservedRemedy)
    (respectsPriorAndHypothecaryCreditorsRights : Bool) : Bool :=
  exercisedReservedRemedy.isSome && respectsPriorAndHypothecaryCreditorsRights

def article2495MayAbandonDamagedProperty (agreementPermitsAbandonment : Bool) :
    Bool :=
  agreementPermitsAbandonment

structure Article2495CooperationFacts where
  facilitatesSalvage : Bool
  facilitatesInspection : Bool
  permitsInsurerAndRepresentativesToVisitAndExamine : Bool
  deriving Repr

def Article2495CooperationFacts.complies (facts : Article2495CooperationFacts) :
    Bool :=
  facts.facilitatesSalvage && facts.facilitatesInspection &&
    facts.permitsInsurerAndRepresentativesToVisitAndExamine

structure Article2496ChoiceFacts where
  severalInsurersUnderSeveralPolicies : Bool
  noFraud : Bool
  sameInterestAndRisk : Bool
  aggregateIndemnityIfPoliciesPerformedSeparately : Nat
  lossIncurred : Nat
  deriving Repr

def Article2496ChoiceFacts.insuredMayChooseInsurers (facts : Article2496ChoiceFacts) :
    Bool :=
  facts.severalInsurersUnderSeveralPolicies && facts.noFraud && facts.sameInterestAndRisk &&
    decide (facts.lossIncurred < facts.aggregateIndemnityIfPoliciesPerformedSeparately)

/-- Tests the ceiling on a qualifying claim against a chosen insurer. -/
def article2496WithinChosenInsurersLiability (amountClaimed amountContractedByInsurer : Nat) :
    Bool :=
  decide (amountClaimed ≤ amountContractedByInsurer)

def article2496SuspensionClauseInopposable (clauseSuspendsPerformanceBecauseOfMultipleInsurance :
    Bool) : Bool :=
  clauseSuspendsPerformanceBecauseOfMultipleInsurance

def article2496SpecificCoverageIsPrimary (coverageSpecific : Bool) : Bool :=
  coverageSpecific

/-- The routine checks the ordinary pro rata branch, where no other allocation applies. -/
def article2496ProportionalContribution (ordinaryProRataApplies : Bool)
    (indemnity thisInsurersCoverage totalCoverage : Nat) : Option DamageInsuranceIndemnityFraction :=
  if ordinaryProRataApplies && decide (0 < totalCoverage) then
    some ⟨indemnity * thisInsurersCoverage, totalCoverage⟩
  else none

structure Article2497CreditorFacts where
  priorCreditorOrHypothecHolderOnDamagedProperty : Bool
  creditorGaveNotice : Bool
  creditorFurnishedProof : Bool
  deriving Repr

/-- Neither express delegation nor a conforming policy stipulation is required. -/
def Article2497CreditorFacts.eligibleForIndemnityAtRank (facts : Article2497CreditorFacts) :
    Bool :=
  facts.priorCreditorOrHypothecHolderOnDamagedProperty && facts.creditorGaveNotice &&
    facts.creditorFurnishedProof

/-- For a qualified claimant at an assessed rank, assuming no unresolved claims at that rank. -/
def article2497AllocableAtAssessedRank (indemnity amountOwed alreadyAllocatedToHigherRankingClaims :
    Nat) : Nat :=
  min amountOwed (indemnity - alreadyAllocatedToHigherRankingClaims)

def article2497PriorPaymentDischargesInsurer (paidInGoodFaith paidBeforeCreditorsNotice : Bool) :
    Bool :=
  paidInGoodFaith && paidBeforeCreditorsNotice

end QuebecLaw.Obligations
