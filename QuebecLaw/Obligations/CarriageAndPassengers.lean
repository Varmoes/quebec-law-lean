import QuebecLaw.Obligations.SimulationAndCivilLiability

namespace QuebecLaw.Obligations

structure Article2030ContractFacts where
  contractExists : Bool
  carrierPrincipallyUndertakesMovementOfPersonOrPropertyBetweenPlaces : Bool
  passengerShipperOrReceiverUndertakesPriceAtAgreedTime : Bool
  deriving Repr

def Article2030ContractFacts.meetsCarriageDefinition (facts : Article2030ContractFacts) :
    Bool :=
  facts.contractExists &&
    facts.carrierPrincipallyUndertakesMovementOfPersonOrPropertyBetweenPlaces &&
    facts.passengerShipperOrReceiverUndertakesPriceAtAgreedTime

inductive Article2031Modes where
  | sameMode
  | differentModes
  | notClassified
  deriving Repr, DecidableEq

inductive Article2031Sequence where
  | successive
  | combined
  deriving Repr, DecidableEq

def article2031Sequence (severalCarriersInSuccession : Bool) (modes : Article2031Modes) :
    Option Article2031Sequence :=
  if severalCarriersInSuccession then
    match modes with
    | .sameMode => some .successive
    | .differentModes => some .combined
    | .notClassified => none
  else
    none

inductive Article2032Scope where
  | gratuitousCarriageOutsideChapterPrudenceAndDiligenceOnly
  | noExclusionUnderArticle2032
  deriving Repr, DecidableEq

def article2032Scope (gratuitous carrierOffersPublicServiceInOrdinaryEnterpriseActivities :
    Bool) : Article2032Scope :=
  if gratuitous && !carrierOffersPublicServiceInOrdinaryEnterpriseActivities then
    .gratuitousCarriageOutsideChapterPrudenceAndDiligenceOnly
  else .noExclusionUnderArticle2032

/-- Applies to a qualifying request for carriage of a person or property. -/
def article2033PublicCarrierMustCarry (carrierOffersServicesToPublic
    seriousGroundForRefusal : Bool) : Bool :=
  carrierOffersServicesToPublic && !seriousGroundForRefusal

/-- Applies to instructions to a passenger, shipper or receiver. -/
def article2033MustFollowInstruction (instructionGivenInAccordanceWithLaw : Bool) : Bool :=
  instructionGivenInAccordanceWithLaw

def article2034LiabilityRestrictionComplies (withinLegalExtent conditionsSetByLawMet : Bool) :
    Bool :=
  withinLegalExtent && conditionsSetByLawMet

def article2034MustMakeReparationForDelay (delayCausedInjury
    carrierProvedDelayWasDueToSuperiorForce : Bool) : Bool :=
  delayCausedInjury && !carrierProvedDelayWasDueToSuperiorForce

structure Article2035Effect where
  substituteDeemedPartyToContract : Bool
  shipperDischargedByPaymentToOneCarrier : Bool
  deriving Repr, DecidableEq

def article2035Effect (carrierEntrustedAllOrPartOfObligationToAnotherCarrier
    shipperPaidTransportPriceToOneCarrier : Bool) : Article2035Effect :=
  ⟨carrierEntrustedAllOrPartOfObligationToAnotherCarrier,
    carrierEntrustedAllOrPartOfObligationToAnotherCarrier && shipperPaidTransportPriceToOneCarrier⟩

inductive Article2036PassengerOperation where
  | carriageItself
  | embarking
  | disembarking
  | other
  deriving Repr, DecidableEq

def Article2036PassengerOperation.withinCarriageOfPersons
    (operation : Article2036PassengerOperation) : Bool :=
  match operation with
  | .carriageItself | .embarking | .disembarking => true
  | .other => false

def article2037SafeArrivalDutySatisfied (conveyedToDestination arrivedSafeAndSound : Bool) :
    Bool :=
  conveyedToDestination && arrivedSafeAndSound

inductive Article2037InjuryCause where
  | provenSuperiorForce
  | provenPassengerHealth
  | provenPassengerFault
  | carrierHealth
  | subordinateHealth
  | conditionOrWorkingOfVehicle
  | noProvedDefense
  deriving Repr, DecidableEq

/-- Evaluates one classified cause or the absence of a proved defense for a passenger injury. -/
def article2037CarrierMustMakeReparation (passengerInjury : Option CivilInjuryKind)
    (cause : Article2037InjuryCause) : Bool :=
  passengerInjury.isSome &&
    match cause with
    | .provenSuperiorForce | .provenPassengerHealth | .provenPassengerFault => false
    | .carrierHealth | .subordinateHealth | .conditionOrWorkingOfVehicle |
      .noProvedDefense => true

inductive Article2038Custody where
  | entrustedToCarrier (carrierProvedSuperiorForceInherentDefectOrPassengerFault : Bool)
  | remainedInPassengerCare (passengerProvedCarrierFault : Bool)
  | outsideGivenCustodyCases
  deriving Repr, DecidableEq

structure Article2038PropertyFacts where
  lossEstablished : Bool
  documentsMoneyOrOtherHighValueProperty : Bool
  natureOrValueDeclared : Bool
  carrierAgreedAfterDeclaration : Bool
  deriving Repr

/-- Applies the custody rule and the separate limit for documents, money and high-value effects. -/
def Article2038PropertyFacts.carrierLiableForLoss (facts : Article2038PropertyFacts)
    (custody : Article2038Custody) : Bool :=
  let custodyRuleSupportsLiability := match custody with
    | .entrustedToCarrier defenseProved => !defenseProved
    | .remainedInPassengerCare faultProved => faultProved
    | .outsideGivenCustodyCases => false
  let highValueLimitMet := !facts.documentsMoneyOrOtherHighValueProperty ||
    (facts.natureOrValueDeclared && facts.carrierAgreedAfterDeclaration)
  facts.lossEstablished && custodyRuleSupportsLiability && highValueLimitMet

theorem Article2038PropertyFacts.noLiabilityForUnacceptedValuables
    (facts : Article2038PropertyFacts) (custody : Article2038Custody)
    (valuable : facts.documentsMoneyOrOtherHighValueProperty = true)
    (unaccepted : facts.carrierAgreedAfterDeclaration = false) :
    facts.carrierLiableForLoss custody = false := by
  simp [carrierLiableForLoss, valuable, unaccepted]

/--
Allocates responsibility for a passenger injury in successive or combined
carriage by segment unless a carrier expressly assumed whole-journey
liability. The applicable defenses are evaluated separately.
-/
def article2039ResponsibleCarrier {Carrier : Type} (sequence : Option Article2031Sequence)
    (passengerInjuryOccurred : Bool) (carrierOnInjuryLeg
      carrierExpresslyAssumingLiabilityForEntireJourney : Option Carrier) : Option Carrier :=
  if sequence.isSome && passengerInjuryOccurred then
    carrierExpresslyAssumingLiabilityForEntireJourney.or carrierOnInjuryLeg
  else
    none

end QuebecLaw.Obligations
