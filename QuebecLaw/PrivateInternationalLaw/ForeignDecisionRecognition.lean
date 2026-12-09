namespace QuebecLaw.PrivateInternationalLaw

inductive Article3155ParallelDispute where
  | quebecDecision
  | pendingInQuebecFirstSeized
  | thirdStateDecisionRecognizableInQuebec
  deriving Repr, DecidableEq

inductive Article3155RefusalGround where
  | lackOfInternationalJurisdiction
  | ordinaryRecourseOrNotFinalOrNotEnforceable
  | fundamentalProceduralBreach
  | parallelDispute (kind : Article3155ParallelDispute)
  | manifestInternationalPublicOrderConflict
  | foreignTaxObligations
  deriving Repr, DecidableEq

structure Article3155DecisionFacts where
  foreignAuthorityHadJurisdictionUnderTitle : Bool
  subjectToOrdinaryRecourseAtOrigin : Bool
  finalAtOrigin : Bool
  enforceableAtOrigin : Bool
  breachedFundamentalProcedure : Bool
  samePartiesFactsAndSubjectDispute : Option Article3155ParallelDispute
  outcomeManifestlyContraryToInternationalPublicOrder : Bool
  enforcesForeignTaxObligations : Bool
  deriving Repr

/-- The default rule concerns decisions rendered outside Québec. Special rules
for default decisions and reciprocal tax enforcement are assessed separately. -/
def Article3155DecisionFacts.refusalGrounds (facts : Article3155DecisionFacts) :
    List Article3155RefusalGround :=
  (if facts.foreignAuthorityHadJurisdictionUnderTitle then [] else
    [.lackOfInternationalJurisdiction]) ++
  (if facts.subjectToOrdinaryRecourseAtOrigin || !facts.finalAtOrigin || !facts.enforceableAtOrigin
    then [.ordinaryRecourseOrNotFinalOrNotEnforceable] else []) ++
  (if facts.breachedFundamentalProcedure then [.fundamentalProceduralBreach] else []) ++
  (match facts.samePartiesFactsAndSubjectDispute with
    | none => []
    | some kind => [.parallelDispute kind]) ++
  (if facts.outcomeManifestlyContraryToInternationalPublicOrder
    then [.manifestInternationalPublicOrderConflict] else []) ++
  (if facts.enforcesForeignTaxObligations then [.foreignTaxObligations] else [])

inductive Article3156DefaultDecisionEffect where
  | ruleInapplicable
  | mustRefuseForUnprovenService
  | mayRefuseForInabilityToLearnOfActOrDefend
  | noDefaultGroundForRefusal
  deriving Repr, DecidableEq

/-- The plaintiff must prove service under the law of the place of decision.
The defaulting party bears the burden concerning knowledge and defence time. -/
def article3156DefaultDecisionEffect
    (defaultDecision plaintiffProvedDueServiceUnderLawOfPlaceOfDecision
      defaultingPartyProvedUnableToLearnOfActOrInsufficientDefenceTime : Bool) :
    Article3156DefaultDecisionEffect :=
  if !defaultDecision then .ruleInapplicable
  else if !plaintiffProvedDueServiceUnderLawOfPlaceOfDecision then .mustRefuseForUnprovenService
  else if defaultingPartyProvedUnableToLearnOfActOrInsufficientDefenceTime then
    .mayRefuseForInabilityToLearnOfActOrDefend
  else .noDefaultGroundForRefusal

def article3157DifferentLawAloneCannotJustifyRefusal
    (originalAuthorityAppliedDifferentLaw differenceIsSoleGround : Bool) : Bool :=
  originalAuthorityAppliedDifferentLaw && differenceIsSoleGround

def article3158ReviewConfinedToTitleRequirements
    (authorityOnlyVerifiedTitleRequirements consideredMerits : Bool) : Bool :=
  authorityOnlyVerifiedTitleRequirements && !consideredMerits

/-- Other applicable recognition or enforcement requirements are assessed
for the requested part separately. -/
def article3159PartialRecognitionOrEnforcementAvailable
    (requestedDispositionSeverable applicableRequirementsMetForDisposition : Bool) : Bool :=
  requestedDispositionSeverable && applicableRequirementsMetForDisposition

inductive Article3160SupportPaymentTiming where
  | due
  | toBecomeDue
  deriving Repr, DecidableEq

def article3160SupportPaymentWithinRecognitionScope (foreignDecisionAwardsPeriodicSupport : Bool)
    (_paymentTiming : Article3160SupportPaymentTiming) : Bool :=
  foreignDecisionAwardsPeriodicSupport

/-- Supply the prevailing exchange rate on the date enforceability began at
the place of rendition, not the date of the Québec proceeding. -/
def article3161ExchangeRateDate (enforceableAtOriginOn : Date) : Date :=
  enforceableAtOriginOn

structure ForeignJudgmentConversionAmount where
  canadianNumerator : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/-- Exact Canadian amount before rounding. Rate is Canadian units per unit
of foreign currency, expressed as a positive fraction. -/
def article3161CanadianAmount
    (foreignAmount canadianRateNumerator rateDenominator : Nat) :
    Option ForeignJudgmentConversionAmount :=
  if canadianRateNumerator == 0 || rateDenominator == 0 then none
  else some ⟨foreignAmount * canadianRateNumerator, rateDenominator⟩

def article3161RenditionAuthorityLawGovernsInterest (convertedToCanadianCurrency : Bool) : Bool :=
  !convertedToCanadianCurrency

/-- Reciprocal recognition and enforcement of Québec tax obligations triggers
the distinct article 3162 rule. -/
def article3162ReciprocalTaxRecognitionAndEnforcement
    (obligationUnderForeignStatesTaxLaws foreignStateRecognizesAndEnforcesQuebecTaxObligations :
      Bool) : Bool :=
  obligationUnderForeignStatesTaxLaws && foreignStateRecognizesAndEnforcesQuebecTaxObligations

def article3163ForeignSettlementRecognitionRequirementsMet
    (settlementEnforceableAtOrigin judicialDecisionConditionsApplicableToSettlementMet : Bool) :
    Bool :=
  settlementEnforceableAtOrigin && judicialDecisionConditionsApplicableToSettlementMet

end QuebecLaw.PrivateInternationalLaw
