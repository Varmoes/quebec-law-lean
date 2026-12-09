import QuebecLaw.Obligations.CarriageOfProperty

namespace QuebecLaw.Obligations

example : article2040CarriageInProgress false false = false := rfl
example : article2040CarriageInProgress true false = true := rfl
example : article2040CarriageInProgress true true = false := rfl

private def completeBill : Article2041BillOfLadingFacts :=
  ⟨true, true, true, false, false, true, true, true, true, true, true, false, false⟩

example : completeBill.checkListedContents = true := rfl
example : Article2041BillOfLadingFacts.checkListedContents
    { completeBill with identifyingFreightPayerApplicable := true } = false := rfl
example : Article2041BillOfLadingFacts.checkListedContents
    { completeBill with
      identifyingFreightPayerApplicable := true
      namesFreightAndChargesPayer := true } = true := rfl
example : Article2041BillOfLadingFacts.checkListedContents
    { completeBill with propertyHasDangerousCharacteristics := true } = false := rfl
example : Article2041BillOfLadingFacts.checkListedContents
    { completeBill with
      propertyHasDangerousCharacteristics := true
      statesDangerousCharacteristics := true } = true := rfl

example : article2042CopiesDistributed true true true = true := rfl
example : article2042CopiesDistributed true true false = false := rfl
example : Article2042BillEvidenceSubject.apparentCondition.provedByBillOfLading true false =
    true := rfl
example : Article2042BillEvidenceSubject.quantity.provedByBillOfLading true true = false := rfl
example : Article2042BillEvidenceSubject.other.provedByBillOfLading true false = false := rfl

example : article2043BillNegotiable true false = true := rfl
example : article2043BillNegotiable false true = true := rfl
example : article2043BillNegotiable false false = false := rfl
example : article2043NegotiationEffective true true false true = true := rfl
example : article2043NegotiationEffective true false false true = false := rfl
example : article2043NegotiationEffective true false true true = true := rfl
example : article2043NegotiationEffective false true true true = false := rfl
example : article2043NegotiationEffective true true true false = false := rfl

example : Article2044Recipient.receiver.entitledToDelivery = true := rfl
example : Article2044Recipient.holderOfBillOfLading.entitledToDelivery = true := rfl
example : Article2044Recipient.other.entitledToDelivery = false := rfl
example : article2044HolderMustHandOverBill true = true := rfl

example : article2045ReceiverAcceptanceTrigger true false = true := rfl
example : article2045ReceiverAcceptanceTrigger false true = true := rfl
example : article2045ReceiverAcceptanceTrigger false false = false := rfl

example : article2046ArrivalAndRemovalNoticeRequired false = true := rfl
example : article2046ArrivalAndRemovalNoticeRequired true = false := rfl

example : Article2047DeliveryObstacle.receiverCannotBeFound.initialRoute false true =
    .notifyShipperWithoutDelayAndRequestInstructions := rfl
example : Article2047DeliveryObstacle.receiverRefusesOrNeglectsDelivery.initialRoute true true =
    .mayDisposeOfPerishablesWithoutNotice := rfl
example : Article2047DeliveryObstacle.otherInabilityWithoutCarrierFault.initialRoute true false =
    .notifyShipperWithoutDelayAndRequestInstructions := rfl
example : Article2047DeliveryObstacle.noQualifyingObstacle.initialRoute true true =
    .noRouteEstablishedUnderArticle2047 := rfl
example : article2047MayReturnOrDispose true true false = true := rfl
example : article2047MayReturnOrDispose true false false = false := rfl
example : article2047MayReturnOrDispose true true true = false := rfl
example : article2047MayReturnOrDispose false true false = false := rfl

example : article2048GratuitousDepositaryDutiesBegin true false = true := rfl
example : article2048GratuitousDepositaryDutiesBegin false true = true := rfl
example : article2048PreservationOrStoragePayer true false true = some .receiver := rfl
example : article2048PreservationOrStoragePayer false true false = some .shipper := rfl
example : article2048PreservationOrStoragePayer false false false = none := rfl

example : article2049CarrierMustMakeReparation true none = true := rfl
example : article2049CarrierMustMakeReparation false none = false := rfl
example : article2049CarrierMustMakeReparation true (some .superiorForce) = false := rfl
example : article2049CarrierMustMakeReparation true (some .inherentDefect) = false := rfl
example : article2049CarrierMustMakeReparation true (some .naturalShrinkage) = false := rfl

end QuebecLaw.Obligations
