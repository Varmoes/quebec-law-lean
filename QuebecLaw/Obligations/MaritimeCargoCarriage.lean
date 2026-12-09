namespace QuebecLaw.Obligations

inductive Article2060CarriageStage where
  | beforeReceiptIntoCharge
  | receiptThroughDelivery
  | afterDelivery
  deriving Repr, DecidableEq

/-- The middle stage runs from receipt into the carrier's charge until delivery. -/
def Article2060CarriageStage.withinCarriage (stage : Article2060CarriageStage) : Bool :=
  match stage with
  | .receiptThroughDelivery => true
  | .beforeReceiptIntoCharge | .afterDelivery => false

def article2061ShipperOwesFreight : Bool := true

/-- The receiver's duty is additional to the shipper's when both statutory conditions are met. -/
def article2061ReceiverAlsoOwesFreight (receiverTookDelivery freightPayableOnArrival : Bool) :
    Bool :=
  receiverTookDelivery && freightPayableOnArrival

structure Article2062CargoPresentation where
  atRequiredPlace : Bool
  atRequiredTime : Bool
  deriving Repr

/-- Place and time are classified from the applicable agreement or loading-port custom. -/
def Article2062CargoPresentation.complies (facts : Article2062CargoPresentation) : Bool :=
  facts.atRequiredPlace && facts.atRequiredTime

def Article2062CargoPresentation.indemnity (facts : Article2062CargoPresentation)
    (carriersInjury agreedFreight : Nat) : Nat :=
  if facts.complies then 0 else min carriersInjury agreedFreight

theorem Article2062CargoPresentation.indemnity_le_freight (facts : Article2062CargoPresentation)
    (injury freight : Nat) : facts.indemnity injury freight ≤ freight := by
  unfold indemnity
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

structure Article2063DueDiligence where
  timelyDiligenceForSeaworthiness : Bool
  timelyDiligenceForManningEquippingAndSupplying : Bool
  timelyDiligenceForFitAndSafeCargoSpaces : Bool
  deriving Repr

/-- Diligence is assessed at and where appropriate before the start of the voyage. -/
def Article2063DueDiligence.complies (facts : Article2063DueDiligence) : Bool :=
  facts.timelyDiligenceForSeaworthiness && facts.timelyDiligenceForManningEquippingAndSupplying &&
    facts.timelyDiligenceForFitAndSafeCargoSpaces

structure Article2064CargoHandling where
  loadingAppropriate : Bool
  handlingAppropriate : Bool
  stowingAppropriate : Bool
  carryingAppropriate : Bool
  custodyAppropriate : Bool
  dischargingAppropriate : Bool
  deriving Repr

def Article2064CargoHandling.complies (facts : Article2064CargoHandling) : Bool :=
  facts.loadingAppropriate && facts.handlingAppropriate && facts.stowingAppropriate &&
    facts.carryingAppropriate && facts.custodyAppropriate && facts.dischargingAppropriate

inductive Article2064ShipperConsent where
  | established
  | presumedFromSuitableContainerShip
  | notEstablished
  deriving Repr, DecidableEq

def article2064Consent (actualConsent containerLoaded shipFitForContainerCarriage
    presumptionRebutted : Bool) : Article2064ShipperConsent :=
  if actualConsent then .established
  else if containerLoaded && shipFitForContainerCarriage && !presumptionRebutted then
    .presumedFromSuitableContainerShip
  else .notEstablished

/-- The specific deck-stowage rule is separate from the general cargo-handling duty. -/
def article2064DeckStowageIsFault (stowedOnDeck qualifyingCoastingTrade
    rulesOrCustomPermit : Bool) (consent : Article2064ShipperConsent) : Bool :=
  stowedOnDeck && !qualifyingCoastingTrade && !rulesOrCustomPermit &&
    decide (consent = .notEstablished)

def article2065CarrierMustIssueBill (shipperRequested : Bool) : Bool :=
  shipperRequested

structure Article2065BillOfLadingFacts where
  basedOnShipperDeclarations : Bool
  containsUsualParticulars : Bool
  clearlyIdentifiesCargo : Bool
  includesApplicableLeadingMarks : Bool
  includesRelevantInformation : Bool
  deriving Repr

/-- Assumes the classified particulars are required after lawful refusals are considered. -/
def Article2065BillOfLadingFacts.complies (facts : Article2065BillOfLadingFacts) : Bool :=
  facts.basedOnShipperDeclarations && facts.containsUsualParticulars &&
    facts.clearlyIdentifiesCargo && facts.includesApplicableLeadingMarks &&
    facts.includesRelevantInformation

def article2065MayRefuseParticular (seriousReasonToDoubtAccuracy
    noMeansOfChecking : Bool) : Bool :=
  seriousReasonToDoubtAccuracy || noMeansOfChecking

def article2066ClaimAgainstShipper (targetIsShipper declarationsInaccurateAtShipment
    inaccuracyCausedCarrierInjury : Bool) : Bool :=
  targetIsShipper && declarationsInaccurateAtShipment && inaccuracyCausedCarrierInjury

def article2067CarrierNotLiableForLoss (shipperKnowinglyMisstatedNature
    shipperKnowinglyMisstatedValue : Bool) : Bool :=
  shipperKnowinglyMisstatedNature || shipperKnowinglyMisstatedValue

inductive Article2068LossNoticeTiming where
  | byRemoval
  | afterRemoval (elapsedDays : Nat)
  | notGiven
  deriving Repr, DecidableEq

/-- The recipient is the carrier or the carrier's representative at the discharge port. -/
def article2068NoticePreventsPresumption (writtenLossNoticeToQualifiedRecipient
    lossNotApparent : Bool) (timing : Article2068LossNoticeTiming) : Bool :=
  writtenLossNoticeToQualifiedRecipient &&
    match timing with
    | .byRemoval => true
    | .afterRemoval days => lossNotApparent && decide (days ≤ 3)
    | .notGiven => false

inductive Article2068DeliveryPresumption where
  | conditionIndicatedInBillOfLading
  | conditionAtShipment
  deriving Repr, DecidableEq

def article2068DeliveryPresumption (removedByReceiver validLossNotice
    conditionIndicatedInBill : Bool) : Option Article2068DeliveryPresumption :=
  if removedByReceiver && !validLossNotice then
    some (if conditionIndicatedInBill then .conditionIndicatedInBillOfLading else .conditionAtShipment)
  else none

/-- Either the carrier or the receiver may require a condition statement at removal. -/
def article2068MayRequireConditionStatement (atRemoval : Bool) : Bool :=
  atRemoval

/-- Carrier and receiver must each facilitate inspection and tallying by the other. -/
def article2069MutualInspectionDuty (lossActual lossApprehended : Bool) : Bool :=
  lossActual || lossApprehended

end QuebecLaw.Obligations
