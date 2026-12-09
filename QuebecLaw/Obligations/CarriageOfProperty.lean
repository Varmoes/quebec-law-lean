namespace QuebecLaw.Obligations

/-- Carriage runs from acceptance into charge for carriage until delivery. -/
def article2040CarriageInProgress (carrierTookChargeForCarriage deliveryCompleted : Bool) :
    Bool :=
  carrierTookChargeForCarriage && !deliveryCompleted

structure Article2041BillOfLadingFacts where
  written : Bool
  evidencesCarriageOfPropertyContract : Bool
  namesShipperReceiverAndCarrier : Bool
  identifyingFreightPayerApplicable : Bool
  namesFreightAndChargesPayer : Bool
  statesPlaceAndDateOfReceiptIntoCharge : Bool
  statesOriginAndDestination : Bool
  statesFreight : Bool
  statesNatureOfProperty : Bool
  statesQuantityVolumeOrWeight : Bool
  statesApparentCondition : Bool
  propertyHasDangerousCharacteristics : Bool
  statesDangerousCharacteristics : Bool
  deriving Repr

def Article2041BillOfLadingFacts.checkListedContents (facts : Article2041BillOfLadingFacts) :
    Bool :=
  facts.written && facts.evidencesCarriageOfPropertyContract &&
    facts.namesShipperReceiverAndCarrier &&
    (!facts.identifyingFreightPayerApplicable || facts.namesFreightAndChargesPayer) &&
    facts.statesPlaceAndDateOfReceiptIntoCharge && facts.statesOriginAndDestination &&
    facts.statesFreight && facts.statesNatureOfProperty && facts.statesQuantityVolumeOrWeight &&
    facts.statesApparentCondition &&
    (!facts.propertyHasDangerousCharacteristics || facts.statesDangerousCharacteristics)

def article2042CopiesDistributed (carrierKeepsCopy shipperReceivesCopy
    separateCopyAccompaniesProperty : Bool) : Bool :=
  carrierKeepsCopy && shipperReceivesCopy && separateCopyAccompaniesProperty

inductive Article2042BillEvidenceSubject where
  | receiptIntoCarriersCharge
  | nature
  | quantity
  | apparentCondition
  | other
  deriving Repr, DecidableEq

/-- The bill is proof of the enumerated fact absent contrary evidence on that fact. -/
def Article2042BillEvidenceSubject.provedByBillOfLading (subject : Article2042BillEvidenceSubject)
    (hasBillOfLading contraryEvidence : Bool) : Bool :=
  hasBillOfLading && decide (subject ≠ .other) && !contraryEvidence

def article2043BillNegotiable (lawMakesNegotiable contractMakesNegotiable : Bool) : Bool :=
  lawMakesNegotiable || contractMakesNegotiable

def article2043NegotiationEffective (negotiable madeToBearer endorsed delivered : Bool) :
    Bool :=
  negotiable && delivered && (madeToBearer || endorsed)

inductive Article2044Recipient where
  | receiver
  | holderOfBillOfLading
  | other
  deriving Repr, DecidableEq

def Article2044Recipient.entitledToDelivery (recipient : Article2044Recipient) : Bool :=
  decide (recipient ≠ .other)

/-- A holder demanding delivery must give the bill of lading to the carrier. -/
def article2044HolderMustHandOverBill (holderDemandsDelivery : Bool) : Bool :=
  holderDemandsDelivery

/-- The receiver assumes the contract's rights and obligations, subject to the shipper's rights. -/
def article2045ReceiverAcceptanceTrigger (receiverAcceptedProperty receiverAcceptedContract :
    Bool) : Bool :=
  receiverAcceptedProperty || receiverAcceptedContract

/-- Required notice covers both the property's arrival and the time allowed for removal. -/
def article2046ArrivalAndRemovalNoticeRequired (deliveredToReceiversResidenceOrPremises :
    Bool) : Bool :=
  !deliveredToReceiversResidenceOrPremises

inductive Article2047DeliveryObstacle where
  | receiverCannotBeFound
  | receiverRefusesOrNeglectsDelivery
  | otherInabilityWithoutCarrierFault
  | noQualifyingObstacle
  deriving Repr, DecidableEq

inductive Article2047InitialRoute where
  | notifyShipperWithoutDelayAndRequestInstructions
  | mayDisposeOfPerishablesWithoutNotice
  | noRouteEstablishedUnderArticle2047
  deriving Repr, DecidableEq

def Article2047DeliveryObstacle.initialRoute (obstacle : Article2047DeliveryObstacle)
    (emergency propertyPerishable : Bool) : Article2047InitialRoute :=
  match obstacle with
  | .noQualifyingObstacle => .noRouteEstablishedUnderArticle2047
  | _ =>
    if emergency && propertyPerishable then .mayDisposeOfPerishablesWithoutNotice
    else .notifyShipperWithoutDelayAndRequestInstructions

/--
For a qualifying delivery obstacle with no instructions by expiry of the
notification period, the carrier may
return the property at the shipper's expense or dispose of it under the Book
Four rules for entrusted and forgotten property.
-/
def article2047MayReturnOrDispose (shipperNotified fifteenDayPeriodFromNotificationElapsed
    receivedInstructionsWithinPeriod : Bool) : Bool :=
  shipperNotified && fifteenDayPeriodFromNotificationElapsed && !receivedInstructionsWithinPeriod

def article2048GratuitousDepositaryDutiesBegin (removalTimeExpired shipperNotified : Bool) :
    Bool :=
  removalTimeExpired || shipperNotified

inductive Article2048StoragePayer where
  | receiver
  | shipper
  deriving Repr, DecidableEq

/-- This payer route applies to reasonable remuneration for preservation or storage. -/
def article2048PreservationOrStoragePayer (removalTimeExpired shipperNotified receiverAvailableAsPayer :
    Bool) : Option Article2048StoragePayer :=
  if article2048GratuitousDepositaryDutiesBegin removalTimeExpired shipperNotified then
    some (if receiverAvailableAsPayer then .receiver else .shipper)
  else none

inductive Article2049ProvenCauseOfLoss where
  | superiorForce
  | inherentDefect
  | naturalShrinkage
  deriving Repr, DecidableEq

/-- The carrier owes carriage to destination and may rebut the reparation rule by proving a cause. -/
def article2049CarrierMustMakeReparation (injuryResultsFromCarriage : Bool)
    (carrierProvedCause : Option Article2049ProvenCauseOfLoss) : Bool :=
  injuryResultsFromCarriage && !carrierProvedCause.isSome

end QuebecLaw.Obligations
