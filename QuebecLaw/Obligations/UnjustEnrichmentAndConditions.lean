namespace QuebecLaw.Obligations

/-- Assessed enrichment and correlative impoverishment are in the same monetary unit. -/
structure Article1493EnrichmentFacts where
  enrichedAtExpenseOfOther : Bool
  enrichment : Nat
  correlativeImpoverishment : Nat
  justifiedEnrichmentOrImpoverishment : Bool
  deriving Repr

/-- The article 1493 amount, subject to the persistence and valuation rules in art. 1495. -/
def Article1493EnrichmentFacts.indemnity (facts : Article1493EnrichmentFacts) : Nat :=
  if facts.enrichedAtExpenseOfOther && !facts.justifiedEnrichmentOrImpoverishment then
    min facts.enrichment facts.correlativeImpoverishment
  else
    0

theorem Article1493EnrichmentFacts.indemnity_le_enrichment
    (facts : Article1493EnrichmentFacts) : facts.indemnity ≤ facts.enrichment := by
  unfold indemnity
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- The causal connection between an assessed justification and the enrichment or impoverishment. -/
inductive Article1494Justification where
  | performanceOfObligation
  | impoverishedPartyDidNotExerciseAvailableRightAgainstEnrichedParty
  | actInImpoverishedPartysPersonalAndExclusiveInterest
  | actAtImpoverishedPartysRiskAndPeril
  | actWithConsistentLiberalIntention
  deriving Repr, DecidableEq

/-- Combine the assessed article 1494 routes without assuming that the law has no other grounds. -/
def article1494Justified (establishedGround : Option Article1494Justification) : Bool :=
  establishedGround.isSome

inductive EnrichmentValuationDate where
  | demand
  | whenEnrichedPartyBenefited
  deriving Repr, DecidableEq

/--
The day of demand is the ordinary valuation date for both sides. If the
circumstances indicate the enriched party's bad faith, the enrichment may
instead be valued when the enriched party benefited.
-/
def article1495MayUseEnrichmentValuationDate (date : EnrichmentValuationDate)
    (circumstancesIndicateBadFaith : Bool) : Bool :=
  match date with
  | .demand => true
  | .whenEnrichedPartyBenefited => circumstancesIndicateBadFaith

def article1495PersistenceRequirementMet (enrichmentExistsOnDayOfDemand : Bool) : Bool :=
  enrichmentExistsOnDayOfDemand

/--
Calculate the modeled indemnity only if enrichment persists at demand and
the chosen enrichment valuation date is allowed. The facts supply enrichment
at that date and impoverishment at demand.
-/
def Article1493EnrichmentFacts.indemnityAfterArticle1495 (facts : Article1493EnrichmentFacts)
    (enrichmentExistsOnDayOfDemand circumstancesIndicateBadFaith : Bool)
    (date : EnrichmentValuationDate) : Option Nat :=
  if article1495PersistenceRequirementMet enrichmentExistsOnDayOfDemand &&
      article1495MayUseEnrichmentValuationDate date circumstancesIndicateBadFaith then
    some facts.indemnity
  else none

structure Article1496ThirdPartyFacts where
  enrichmentDisposedOfGratuitously : Bool
  disposalIntendedToDefraudImpoverishedParty : Bool
  beneficiaryCouldHaveKnownOfImpoverishment : Bool
  deriving Repr

def Article1496ThirdPartyFacts.mayBringActionAgainstBeneficiary
    (facts : Article1496ThirdPartyFacts) : Bool :=
  facts.enrichmentDisposedOfGratuitously && !facts.disposalIntendedToDefraudImpoverishedParty &&
    facts.beneficiaryCouldHaveKnownOfImpoverishment

theorem Article1496ThirdPartyFacts.mayBringActionAgainstBeneficiary_iff
    (facts : Article1496ThirdPartyFacts) :
    facts.mayBringActionAgainstBeneficiary = true ↔
      facts.enrichmentDisposedOfGratuitously = true ∧
        facts.disposalIntendedToDefraudImpoverishedParty = false ∧
        facts.beneficiaryCouldHaveKnownOfImpoverishment = true := by
  simp [mayBringActionAgainstBeneficiary, and_assoc]

inductive ConditionalObligationMode where
  | suspendsBirth
  | qualifiesExtinction
  deriving Repr, DecidableEq

def article1497ConditionalMode (obligationMadeDependentOnEvent eventFutureAndUncertain : Bool)
    (mode : ConditionalObligationMode) : Option ConditionalObligationMode :=
  if obligationMadeDependentOnEvent && eventFutureAndUncertain then some mode else none

/-- Either birth or extinction may depend on an earlier event unknown to the parties. -/
def article1498ExcludesConditionalCharacter (eventAlreadyOccurredAtUndertaking
    occurrenceUnknownToParties : Bool) : Bool :=
  eventAlreadyOccurredAtUndertaking && occurrenceUnknownToParties

structure Article1499ConditionFacts where
  possible : Bool
  prohibitedByLaw : Bool
  contraryToPublicOrder : Bool
  deriving Repr

/-- Under art. 1499 both this condition and its dependent obligation are null. -/
def Article1499ConditionFacts.conditionAndDependentObligationNull
    (facts : Article1499ConditionFacts) : Bool :=
  !facts.possible || facts.prohibitedByLaw || facts.contraryToPublicOrder

/-- The sole-discretion test in the birth-dependent scope of art. 1500. -/
def article1500BirthDependentObligationNull (conditionAtDebtorsSoleDiscretion
    conditionConsistsOfDoingOrNotDoingSomething : Bool) : Bool :=
  conditionAtDebtorsSoleDiscretion && !conditionConsistsOfDoingOrNotDoingSomething

inductive ConditionProgress where
  | pending
  | fulfilled
  | failed
  deriving Repr, DecidableEq

inductive NoDeadlineConditionFacts where
  | notYetFulfilled
  | fulfilled
  | certainItWillNotBeFulfilled
  deriving Repr, DecidableEq

def article1501NoDeadlineProgress (facts : NoDeadlineConditionFacts) : ConditionProgress :=
  match facts with
  | .notYetFulfilled => .pending
  | .fulfilled => .fulfilled
  | .certainItWillNotBeFulfilled => .failed

inductive NonOccurrenceConditionDeadline where
  | noFixedTime
  | fixedTime (elapsed : Bool)
  deriving Repr, DecidableEq

inductive NonOccurrenceConditionEvent where
  | occurredInRelevantPeriod
  | hasNotOccurredInRelevantPeriod
  | certainNotToOccurInRelevantPeriod
  deriving Repr, DecidableEq

/-- For art. 1502, event evidence is assessed relative to the condition's stated period. -/
def article1502NonOccurrenceProgress (deadline : NonOccurrenceConditionDeadline)
    (event : NonOccurrenceConditionEvent) : ConditionProgress :=
  match event with
  | .occurredInRelevantPeriod => .failed
  | .certainNotToOccurInRelevantPeriod => .fulfilled
  | .hasNotOccurredInRelevantPeriod =>
    match deadline with
    | .fixedTime true => .fulfilled
    | .fixedTime false | .noFixedTime => .pending

theorem article1502_noFixedTime_fulfilled_iff (event : NonOccurrenceConditionEvent) :
    article1502NonOccurrenceProgress .noFixedTime event = .fulfilled ↔
      event = .certainNotToOccurInRelevantPeriod := by
  cases event <;> decide

end QuebecLaw.Obligations
