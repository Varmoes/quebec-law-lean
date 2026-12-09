namespace QuebecLaw.Obligations

/-- Each party must obtain an advantage in exchange for that party's obligation. -/
def article1381IsOnerous (eachPartyObtainsAdvantageInReturn : Bool) : Bool :=
  eachPartyObtainsAdvantageInReturn

def article1381IsGratuitous (onePartyObligatesItselfForOtherPartysBenefit
    thatPartyObtainsAdvantageInReturn : Bool) : Bool :=
  onePartyObligatesItselfForOtherPartysBenefit && !thatPartyObtainsAdvantageInReturn

inductive Article1382ContractType where
  | commutative
  | aleatory
  deriving Repr, DecidableEq

/-- The certainty and determinacy of the parties' obligations and advantages are assessed at formation. -/
def article1382ContractType (obligationsCertainAndDeterminate
    advantagesCertainAndDeterminate : Bool) : Article1382ContractType :=
  if obligationsCertainAndDeterminate && advantagesCertainAndDeterminate then .commutative
  else .aleatory

inductive Article1383PerformanceType where
  | instantaneous
  | successive
  deriving Repr, DecidableEq

/-- Classification follows the nature of performance required, not how performance happened. -/
def article1383PerformanceType (natureRequiresMultipleTimesOrContinuingPerformance : Bool) :
    Article1383PerformanceType :=
  if natureRequiresMultipleTimesOrContinuingPerformance then .successive else .instantaneous

inductive AcquisitionPurpose where
  | personal
  | family
  | domestic
  | other
  deriving Repr, DecidableEq

structure Article1384ConsumerContractFacts where
  coveredByConsumerProtectionLegislation : Bool
  acquiringPartyIsNaturalPerson : Bool
  obtainsPropertyOrServices : Bool
  purpose : AcquisitionPurpose
  otherPartyOffersPropertyOrServicesInItsEnterprise : Bool
  deriving Repr

def Article1384ConsumerContractFacts.isConsumerContract
    (facts : Article1384ConsumerContractFacts) : Bool :=
  facts.coveredByConsumerProtectionLegislation && facts.acquiringPartyIsNaturalPerson &&
    facts.obtainsPropertyOrServices && decide (facts.purpose ≠ .other) &&
    facts.otherPartyOffersPropertyOrServicesInItsEnterprise

inductive FormationFormStatus where
  | notRequired
  | satisfied
  | unsatisfied
  deriving Repr, DecidableEq

structure Article1385FormationFacts where
  consentsExchanged : Bool
  partiesHaveCapacity : Bool
  legallyRequiredForm : FormationFormStatus
  agreedSolemnForm : FormationFormStatus
  hasCause : Bool
  hasObject : Bool
  deriving Repr

/-- Checks the classified facts for art. 1385 without adjudicating the underlying requirements. -/
def Article1385FormationFacts.checkRequirements (facts : Article1385FormationFacts) : Bool :=
  facts.consentsExchanged && facts.partiesHaveCapacity &&
    decide (facts.legallyRequiredForm ≠ .unsatisfied) &&
    decide (facts.agreedSolemnForm ≠ .unsatisfied) && facts.hasCause && facts.hasObject

inductive AcceptanceManifestation where
  | express
  | tacit
  | none
  deriving Repr, DecidableEq

/-- The classified manifestation must accept the other party's offer. -/
def article1386ExchangesConsent (manifestation : AcceptanceManifestation)
    (acceptsOtherPartysOffer : Bool) : Bool :=
  decide (manifestation ≠ .none) && acceptsOtherPartysOffer

structure AcceptanceReceipt (Time Place : Type) where
  receivedAt : Time
  receivedIn : Place
  deriving Repr, DecidableEq

/--
The classified receipt of acceptance fixes the time and place under art. 1387.
The other formation requirements must also be met. Communication method and
reservations on secondary elements do not change this result.
-/
def article1387FormationEvent {Time Place : Type} (facts : Article1385FormationFacts)
    (offerorReceipt : Option (AcceptanceReceipt Time Place)) :
    Option (AcceptanceReceipt Time Place) :=
  if facts.checkRequirements then offerorReceipt else none

def article1388IsOffer (containsAllEssentialElements expressesWillingnessToBeBoundOnAcceptance :
    Bool) : Bool :=
  containsAllEssentialElements && expressesWillingnessToBeBoundOnAcceptance

inductive Article1389OfferOrigin where
  | initiatedContract
  | determinedContent
  | presentedLastEssentialElement (qualifyingCircumstances : Bool)
  | other
  deriving Repr, DecidableEq

/-- Identifies a possible offeror on assessed facts without ranking competing candidates. -/
def Article1389OfferOrigin.isSourceOfOffer (origin : Article1389OfferOrigin) : Bool :=
  match origin with
  | .initiatedContract | .determinedContent => true
  | .presentedLastEssentialElement qualifies => qualifies
  | .other => false

inductive OfferAcceptanceTerm where
  | noFixedTerm
  | fixedTermNotExpired
  | fixedTermExpired
  deriving Repr, DecidableEq

inductive Article1390RevocationStatus where
  | mayRevokeBeforeReceiptOfAcceptance
  | irrevocableBeforeExpiry
  | afterTermExpiry
  | acceptanceAlreadyReceived
  deriving Repr, DecidableEq

/--
Art. 1390 applies to offers to determinate and indeterminate persons.
The post-expiry result identifies the boundary of this provision's model.
-/
def article1390RevocationStatus (term : OfferAcceptanceTerm)
    (offerorAlreadyReceivedAcceptance : Bool) : Article1390RevocationStatus :=
  if offerorAlreadyReceivedAcceptance then .acceptanceAlreadyReceived
  else
    match term with
    | .noFixedTerm => .mayRevokeBeforeReceiptOfAcceptance
    | .fixedTermNotExpired => .irrevocableBeforeExpiry
    | .fixedTermExpired => .afterTermExpiry

theorem article1390_mayRevokeBeforeReceipt_iff (term : OfferAcceptanceTerm) (received : Bool) :
    article1390RevocationStatus term received = .mayRevokeBeforeReceiptOfAcceptance ↔
      term = .noFixedTerm ∧ received = false := by
  cases term <;> cases received <;> decide

end QuebecLaw.Obligations
