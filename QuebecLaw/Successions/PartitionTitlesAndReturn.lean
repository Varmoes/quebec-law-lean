namespace QuebecLaw.Successions

inductive PartitionTitleDepositarySelection where
  | chosenByHeirs
  | drawingOfLots
  deriving DecidableEq

/-- Article 865. The common titles are delivered after partition. -/
def partitionTitleDepositarySelection (heirsAgree : Bool) : PartitionTitleDepositarySelection :=
  if heirsAgree then .chosenByHeirs else .drawingOfLots

def depositaryMustAllowUseOfCommonTitle
    (commonTitleHeld requestByCopartitioner : Bool) : Bool :=
  commonTitleHeld && requestByCopartitioner

/-- Article 866. -/
def heirMayObtainTitleCopyAtCommonExpense
    (atPartition heirRequests heirRetainsRightsInProperty : Bool) : Bool :=
  atPartition && heirRequests && heirRetainsRightsInProperty

/-- Article 867. The renunciation concerns the succession being partitioned. -/
def coheirMustReturnGiftOrLegacy
    (coheir receivedFromDeceasedByGiftOrWill expressDutyToReturn renouncedSuccession : Bool) :
    Bool :=
  coheir && receivedFromDeceasedByGiftOrWill && expressDutyToReturn && !renouncedSuccession

/-- Article 868. The represented person's return is added to the representative's own.
    Renunciation of the represented person's succession does not affect this rule. -/
def representativeTotalReturnValue (ownReturn representedPersonsReturn : Nat) : Nat :=
  ownReturn + representedPersonsReturn

inductive PartitionReturnRecipient where
  | coheir
  | particularLegatee
  | successionCreditor
  | other

/-- Article 869. Recipient capacities are classified for the claim at issue. -/
def partitionReturnOwedToRecipient
    (returnToDonorOrTestatorSuccession returningPartyIsCoheir : Bool)
    (recipient : PartitionReturnRecipient) : Bool :=
  returnToDonorOrTestatorSuccession && returningPartyIsCoheir && match recipient with
    | .coheir => true
    | _ => false

inductive PartitionReturnMethod where
  | takingLess
  | inKind

/-- Article 870. The relevant real right must have been charged by the heir. -/
def heirMayElectReturnInKind (heirStillOwnsProperty heirChargedPropertyWithRealRight : Bool) :
    Bool :=
  heirStillOwnsProperty && !heirChargedPropertyWithRealRight

def mandatoryReturnInKindStipulationEffective : Bool := false

inductive TakingLessPreTakingMethod where
  | sameKindAndQualityProperty
  | cashPayment
  | otherEquivalentProperty

/-- Article 871. The fallback method is an election of the returning heir. -/
def preTakingMethodPermitted
    (method : TakingLessPreTakingMethod) (sameKindAndQualityAvailable equivalentValue : Bool) :
    Bool :=
  equivalentValue && match method with
    | .sameKindAndQualityProperty => sameKindAndQualityAvailable
    | .cashPayment | .otherEquivalentProperty => !sameKindAndQualityAvailable

/-- Article 872. Where the cash value fits within the lot, imputation leaves this amount. -/
def imputeReturnedCashValueToLot (lotValue returnedCashValue : Nat) : Option Nat :=
  if returnedCashValue ≤ lotValue then some (lotValue - returnedCashValue) else none

inductive PartitionPropertySource where
  | giftReturnedByTakingLess (alienatedBeforePartition : Bool)
  | bequeathedProperty
  | otherPropertyRemainingInSuccession

inductive PartitionValuationEvent where
  | partition
  | alienation
  | instrumentStipulation
  deriving DecidableEq

/-- Article 873. The gift-specific alienation rule follows the French text.
    At partition, both condition and value refer to that date. -/
def partitionValuationEvent
    (source : PartitionPropertySource) (contraryGiftOrWillStipulation : Bool) :
    PartitionValuationEvent :=
  if contraryGiftOrWillStipulation then .instrumentStipulation
  else match source with
    | .giftReturnedByTakingLess true => .alienation
    | _ => .partition

/-- Article 874. Both taking less and return in kind use the same adjustments.
    Negative intermediate or final amounts are represented without truncation. -/
def adjustedPartitionReturnValue
    (_method : PartitionReturnMethod)
    (baseValue increaseFromExpensesOrPersonalInitiative necessaryExpenses
      decreaseFromHeirsActsOrOmissions : Nat) : Int :=
  (baseValue : Int) - increaseFromExpensesOrPersonalInitiative - necessaryExpenses +
    decreaseFromHeirsActsOrOmissions

/-- Article 875. -/
def heirMayRetainPropertyDueInKind
    (propertyDueInKind amountsOwedNotReimbursed : Bool) : Bool :=
  propertyDueInKind && amountsOwedNotReimbursed

inductive PartitionReturnLossCause where
  | actOrOmissionOfHeir
  | superiorForce

/-- Article 876. Independent of the duty to return an indemnity. -/
def lossLeavesDutyToReturnPropertyValue : PartitionReturnLossCause → Bool
  | .actOrOmissionOfHeir => true
  | .superiorForce => false

def heirMustReturnLossIndemnity (_cause : PartitionReturnLossCause) (indemnityPaid : Bool) :
    Bool :=
  indemnityPaid

/-- Article 877. The holder's right is preserved and the returning heir bears the
    resulting obligation in partition. -/
def chargedPropertyReturnInKindMeetsArticle877
    (copartitionersAgreed realRightPreserved obligationAllocatedToReturningHeir : Bool) : Bool :=
  copartitionersAgreed && realRightPreserved && obligationAllocatedToReturningHeir

inductive PartitionReturnAccrual where
  | fruitsAndRevenuesSinceOpening
  | interestSinceOpening
  deriving DecidableEq

/-- Article 878. -/
def partitionReturnAccrual : PartitionReturnMethod → PartitionReturnAccrual
  | .inKind => .fruitsAndRevenuesSinceOpening
  | .takingLess => .interestSinceOpening

inductive PartitionReturnDebtSource where
  | owedToDeceased
  | owedToCopartitionersByReasonOfIndivision
  | other

/-- Article 879. Maturity at partition is not a prerequisite. -/
def heirMustReturnDebtAtPartition
    (source : PartitionReturnDebtSource) (heirComesToPartition releasedAtOpeningByTestator : Bool) :
    Bool :=
  heirComesToPartition && !releasedAtOpeningByTestator && match source with
    | .other => false
    | _ => true

/-- Article 880. An excess remains payable on the debt's existing terms. -/
def debtOutstandingAfterHereditaryShare (debtPrincipalAndInterest hereditaryShareValue : Nat) :
    Nat :=
  debtPrincipalAndInterest - hereditaryShareValue

structure PartitionDebtCompensation where
  balanceDueFromHeir : Nat
  excessClaimHeldByHeir : Nat

/-- Article 881. The heir's own qualifying claim need not be exigible at partition. -/
def compensatePartitionDebtAndHeirClaim (debt heirClaim : Nat) : PartitionDebtCompensation :=
  ⟨debt - heirClaim, heirClaim - debt⟩

end QuebecLaw.Successions
