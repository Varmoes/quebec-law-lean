namespace QuebecLaw.Obligations

inductive MaritimeCargoStowage where
  | liveAnimals
  | deckCargo
  | deckContainerOnFittedShip
  | other
  deriving Repr, DecidableEq

/-- A similar insurance clause is classified with assignments of insurance benefit. -/
def article2070ClauseIsNull (cargo : MaritimeCargoStowage)
    (exemptsCarrierOrShipOwner assignsInsuranceBenefitToCarrier : Bool) : Bool :=
  match cargo with
  | .liveAnimals | .deckCargo => false
  | .deckContainerOnFittedShip | .other =>
      exemptsCarrierOrShipOwner || assignsInsuranceBenefitToCarrier

/-- Custody-period liability under this article, subject to other statutory defences. -/
def article2071Liability (lossDuringCustody causedByUnseaworthiness provedDueDiligence : Bool) :
    Bool :=
  lossDuringCustody && !(causedByUnseaworthiness && provedDueDiligence)

inductive MaritimeCarrierLossCause where
  | qualifyingNavigationFault
  | fire (causedByCarrierActOmissionOrFault : Bool)
  | superiorForce
  | ownerOrShipperFault
  | inherentDefectOrShrinkage
  | rescueAttemptOrDeviation
  | other
  deriving Repr, DecidableEq

def article2072CarrierDefence : MaritimeCarrierLossCause → Bool
  | .fire causedByCarrier => !causedByCarrier
  | .other => false
  | _ => true

def article2073FaultBarsShipperExemption
    (injuryToCarrierOrShipDamage causedByShipperOrSubordinateFault : Bool) : Bool :=
  injuryToCarrierOrShipDamage && causedByShipperOrSubordinateFault

structure MaritimeCarrierLimitFacts where
  regulatedLimit : Nat
  agreedLimit : Nat
  carrierFraud : Bool
  natureAndValueDeclaredBeforeShipment : Bool
  declarationAttachedToBillOfLading : Bool
  deriving Repr

def MaritimeCarrierLimitFacts.qualifyingDeclaration (facts : MaritimeCarrierLimitFacts) : Bool :=
  facts.natureAndValueDeclaredBeforeShipment && facts.declarationAttachedToBillOfLading

/-- none indicates a statutory ground to exceed the limit. -/
def article2074CarrierLimit (facts : MaritimeCarrierLimitFacts) : Option Nat :=
  if facts.carrierFraud || facts.qualifyingDeclaration then none
  else some (max facts.regulatedLimit facts.agreedLimit)

def article2074DeclarationBinds
    (facts : MaritimeCarrierLimitFacts) (carrierProvedContrary : Bool) : Bool :=
  facts.qualifyingDeclaration && !carrierProvedContrary

def article2075FreightExcluded (lostAtSeaPeril lostThroughNegligentUnseaworthiness : Bool) :
    Bool :=
  lostAtSeaPeril || lostThroughNegligentUnseaworthiness

def article2076DisposalAndShipperLiability
    (dangerousCargo carrierWouldHaveRefusedHadItKnown : Bool) : Bool :=
  dangerousCargo && carrierWouldHaveRefusedHadItKnown

inductive MaritimeKnownDangerousCargoResult where
  | noDisposalRuleEstablished
  | disposalPermittedWithoutLiabilitySubjectToGeneralAverage
  deriving Repr, DecidableEq

def article2077KnownDangerousCargo
    (dangerousCargo knowinglyAccepted becomesDangerToShipOrCargo : Bool) :
    MaritimeKnownDangerousCargoResult :=
  if dangerousCargo && knowinglyAccepted && becomesDangerToShipOrCargo then
    .disposalPermittedWithoutLiabilitySubjectToGeneralAverage
  else .noDisposalRuleEstablished

def article2078ResolvedWithoutDamages
    (sailingPreventedOrDelayedBySuperiorForce carriageCannotProceedUsefullyAndWithoutRisk : Bool) :
    Bool :=
  sailingPreventedOrDelayedBySuperiorForce && carriageCannotProceedUsefullyAndWithoutRisk

inductive MaritimePrescriptionStart where
  | actualDelivery
  | scheduledDelivery
  deriving Repr, DecidableEq

def article2079Prescription (totalLoss : Bool) : MaritimePrescriptionStart × Nat :=
  (if totalLoss then .scheduledDelivery else .actualDelivery, 1)

end QuebecLaw.Obligations
