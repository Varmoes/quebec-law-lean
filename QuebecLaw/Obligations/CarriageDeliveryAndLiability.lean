namespace QuebecLaw.Obligations

inductive CarriageDeliveryStatus where
  | delivered
  | notDelivered
  deriving Repr, DecidableEq

inductive CarrierDamagesPrescriptionAnchor where
  | actualDeliveryDate
  | expectedDeliveryDate
  deriving Repr, DecidableEq

def CarriageDeliveryStatus.article2050PrescriptionAnchor (status : CarriageDeliveryStatus) :
    CarrierDamagesPrescriptionAnchor :=
  match status with
  | .delivered => .actualDeliveryDate
  | .notDelivered => .expectedDeliveryDate

inductive CarrierClaimNoticeWindow where
  | sixtyDaysAfterDelivery
  | nineMonthsAfterShipment
  deriving Repr, DecidableEq

/-- Apparent and latent loss share the same window following actual delivery. -/
def CarriageDeliveryStatus.article2050ClaimNoticeWindow (status : CarriageDeliveryStatus) :
    CarrierClaimNoticeWindow :=
  match status with
  | .delivered => .sixtyDaysAfterDelivery
  | .notDelivered => .nineMonthsAfterShipment

/-- The notice condition is independent of whether prescription has run. -/
def article2050ClaimNoticeRequirementMet (priorWrittenClaimNoticeGivenInWindow
    actionBroughtInSameWindow : Bool) : Bool :=
  priorWrittenClaimNoticeGivenInWindow || actionBroughtInSameWindow

inductive SuccessiveOrCombinedCarrierRole where
  | contractingCarrier
  | lastCarrier
  | otherCarrier
  deriving Repr, DecidableEq

def SuccessiveOrCombinedCarrierRole.mayBeSuedUnderArticle2051
    (role : SuccessiveOrCombinedCarrierRole) : Bool :=
  match role with
  | .contractingCarrier | .lastCarrier => true
  | .otherCarrier => false

/-- The fallback is the property's value at the place and time of shipment. -/
def article2052CarrierLossValueCap (declaredValue : Option Nat)
    (shipmentPlaceAndTimeValue : Nat) : Nat :=
  declaredValue.getD shipmentPlaceAndTimeValue

inductive Article2053SpecialPropertyKind where
  | documents
  | money
  | propertyOfGreatValue
  deriving Repr, DecidableEq

/-- The carrier is under no duty to carry the specified class of property. -/
def Article2053SpecialPropertyKind.carrierRequiredToCarry (_kind : Article2053SpecialPropertyKind) :
    Bool :=
  false

/-- Determines only whether article 2053's declaration condition bars liability for loss. -/
def article2053LiabilityNotExcludedByDeclarationRule (carrierAgreedToCarrySpecialProperty
    natureOrValueDeclared deceitMisstatesNatureOrInflatesValue : Bool) : Bool :=
  carrierAgreedToCarrySpecialProperty && natureOrValueDeclared && !deceitMisstatesNatureOrInflatesValue

theorem article2053_deceitExcludesLiability (agreed declared : Bool) :
    article2053LiabilityNotExcludedByDeclarationRule agreed declared true = false := by
  simp [article2053LiabilityNotExcludedByDeclarationRule]

/-- The qualifying shipper bears applicable storage charges and the property's risks. -/
def article2054ShipperBearsStorageAndRisks (entrustedDangerousProperty
    exactNatureDisclosedBeforeEntrusting : Bool) : Bool :=
  entrustedDangerousProperty && !exactNatureDisclosedBeforeEntrusting

def article2054ShipperMustIndemnifyCarrier (entrustedDangerousProperty
    exactNatureDisclosedBeforeEntrusting carrierInjuredByCarriage : Bool) : Bool :=
  article2054ShipperBearsStorageAndRisks entrustedDangerousProperty
    exactNatureDisclosedBeforeEntrusting && carrierInjuredByCarriage

inductive CarriagePropertyOrDeclarationCause where
  | inherentPropertyDefect
  | omittedDeclaration
  | deficientDeclaration
  | inaccurateDeclaration
  deriving Repr, DecidableEq

def article2055ShipperMustRepairCarrierInjury
    (qualifyingCauseOfCarriersInjury : Option CarriagePropertyOrDeclarationCause) :
    Bool :=
  qualifyingCauseOfCarriersInjury.isSome

/-- The carrier's liability to an injured third person is subject to recourse against the shipper. -/
def article2055CarrierRemainsLiableToThirdPerson
    (qualifyingCauseOfThirdPersonsInjury : Option CarriagePropertyOrDeclarationCause) :
    Bool :=
  qualifyingCauseOfThirdPersonsInjury.isSome

def article2056ChargesPayableBeforeDelivery (contraryBillOfLadingStipulation : Bool) : Bool :=
  !contraryBillOfLadingStipulation

/-- The carrier may ask for the price it could have charged for the actual carriage. -/
def article2056MayClaimPriceForActualCarriage (propertyNatureDiffersFromContract
    actualValueExceedsDeclaredValue : Bool) : Bool :=
  propertyNatureDiffersFromContract || actualValueExceedsDeclaredValue

/-- A condition on delivery only; this does not negate separate grounds for retention. -/
def article2057DeliveryPaymentRequirementMet (pricePayableOnDelivery paymentReceived : Bool) :
    Bool :=
  !pricePayableOnDelivery || paymentReceived

def article2057ShipperPaysCharges (contraryInstructionsOnBillOfLading : Bool) : Bool :=
  !contraryInstructionsOnBillOfLading

def article2058CarrierMayRetainProperty (unpaidFreight unpaidCarriageCharges
    unpaidReasonableStorageCharges : Bool) : Bool :=
  unpaidFreight || unpaidCarriageCharges || unpaidReasonableStorageCharges

/-- Failure to demand charges allocated by the shipper to the receiver bars recovery from the shipper. -/
def article2058LosesClaimAgainstShipper (receiverOwesByShippersInstructions
    carrierDemandedPayment : Bool) : Bool :=
  receiverOwesByShippersInstructions && !carrierDemandedPayment

def article2059SpecialWaterCarriageRulesApply (carriageOfPropertyByWater
    departurePortInQuebec destinationPortInQuebec partiesAgreedOtherwise : Bool) : Bool :=
  carriageOfPropertyByWater && departurePortInQuebec && destinationPortInQuebec &&
    !partiesAgreedOtherwise

end QuebecLaw.Obligations
