namespace QuebecLaw.TransportAct.ForestTransportContracts

/-- Section 1. The text permits cross-cutting, limbing and barking before transport. -/
def regulationApplies (timberFromStateDomainForest otherProcessingPerformed : Prop) : Prop :=
  timberFromStateDomainForest ∧ ¬ otherProcessingPerformed

/-- Sections 2 to 4. Similarity to the prescribed form and inclusion of its minimum
    terms depend on verifying the applicable Schedule A and contract. -/
def contractMeetsFormalRequirements (minimumModelTermsIncluded writtenOnSimilarForm
    signedByParties : Prop) : Prop :=
  minimumModelTermsIncluded ∧ writtenOnSimilarForm ∧ signedByParties

/-- Schedule 12. Fees may be supplied by reference to the contract. Arrival details
    must be supplied at unloading. The material's value is excluded. -/
structure BillOfLading where
  identifiesShipperReceiverCarrier : Prop
  statesFeesPaymentResponsibilityAndPeriodOrReferencesContract : Prop
  statesPlaceDateAndTimeOfAssumingResponsibility : Prop
  statesLoadingAndUnloadingPoints : Prop
  describesMaterial : Prop
  materialHazardous : Prop
  identifiesHazard : Prop
  statesNonNegotiability : Prop
  arrivalDetailsSuppliedAtUnloading : Prop
  statesMaterialValue : Prop

def meetsBillOfLadingRequirements (bill : BillOfLading) : Prop :=
  bill.identifiesShipperReceiverCarrier ∧
    bill.statesFeesPaymentResponsibilityAndPeriodOrReferencesContract ∧
    bill.statesPlaceDateAndTimeOfAssumingResponsibility ∧
    bill.statesLoadingAndUnloadingPoints ∧ bill.describesMaterial ∧
    (bill.materialHazardous → bill.identifiesHazard) ∧ bill.statesNonNegotiability ∧
    bill.arrivalDetailsSuppliedAtUnloading ∧ ¬ bill.statesMaterialValue

end QuebecLaw.TransportAct.ForestTransportContracts
