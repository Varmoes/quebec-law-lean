namespace QuebecLaw.Obligations

inductive HypothecAlienatedPropertyScope where
  | universality
  | certainAndDeterminateProperty
  deriving Repr, DecidableEq

inductive HypothecOrdinaryAlienationResult where
  | replacementProperty
  | identifiableMonetaryProceeds
  | noAttachmentEstablished
  deriving Repr, DecidableEq

structure HypothecOrdinaryAlienationFacts where
  alienatedInOrdinaryCourseOfEnterprise : Bool
  scope : HypothecAlienatedPropertyScope
  replacementExists : Bool
  replacementOfSameNature : Bool
  noticeIdentifyingReplacementRegistered : Bool
  identifiableMonetaryProceeds : Bool
  deriving Repr

def HypothecOrdinaryAlienationFacts.article2674Attachment
    (facts : HypothecOrdinaryAlienationFacts) : HypothecOrdinaryAlienationResult :=
  if !facts.alienatedInOrdinaryCourseOfEnterprise then .noAttachmentEstablished
  else if facts.replacementExists then
    match facts.scope with
    | .universality =>
        if facts.replacementOfSameNature then .replacementProperty else .noAttachmentEstablished
    | .certainAndDeterminateProperty =>
        if facts.noticeIdentifyingReplacementRegistered then .replacementProperty
        else .noAttachmentEstablished
  else if facts.identifiableMonetaryProceeds then .identifiableMonetaryProceeds
  else .noAttachmentEstablished

/-- The reasonable period is assessed in light of the quantity and nature of the lost property. -/
def article2675UniversalityHypothecSubsists
    (lostHypothecatedProperty debtorOrGrantorReplacedWithinReasonableTime : Bool) : Bool :=
  lostHypothecatedProperty && debtorOrGrantorReplacedWithinReasonableTime

inductive HypothecSubsequentClaimSource where
  | saleOfGrantorsOtherPropertyByThirdPersonExercisingRights
  | insuranceOnGrantorsOtherProperty
  | other
  deriving Repr, DecidableEq

def article2676ExcludedFromUniversalityOfClaims : HypothecSubsequentClaimSource → Bool
  | .saleOfGrantorsOtherPropertyByThirdPersonExercisingRights
  | .insuranceOnGrantorsOtherProperty => true
  | .other => false

/-- Assumes identified shares in a legal person and qualifying replacement shares or securities. -/
def article2677SubsistenceAndPublication
    (qualifyingShareTransformation registrationRenewedOnReplacement : Bool) : Bool × Bool :=
  (qualifyingShareTransformation, qualifyingShareTransformation && registrationRenewedOnReplacement)

def article2677ObjectionBasedOnlyOnHypothecBarred (qualifyingShareTransformation : Bool) : Bool :=
  qualifyingShareTransformation

def article2678CourtMayAuthorize
    (codeCompliantTenderOrDeposit debtorWhoMadeItApplied : Bool) : Bool :=
  codeCompliantTenderOrDeposit && debtorWhoMadeItApplied

def article2678DebtorCannotWithdraw
    (reductionOfInitialAmountEnteredInAppropriateRegister : Bool) : Bool :=
  reductionOfInitialAmountEnteredInAppropriateRegister

inductive HypothecPartitionReceipt where
  | transferPrice
  | withdrawalOrFirstRefusalPayment
  | equalizingSum
  deriving Repr, DecidableEq

inductive HypothecPartitionAttachment where
  | retainedRightsSubjectToSuccessions
  | qualifyingPaymentAccordingToRank (receipt : HypothecPartitionReceipt)
  deriving Repr, DecidableEq

/-- Assumes partition or a qualifying act declaratory or attributive of ownership. -/
def article2679Attachment (grantorOrSuccessorRetainsRights : Bool)
    (qualifyingPayment : Option HypothecPartitionReceipt) : Option HypothecPartitionAttachment :=
  if grantorOrSuccessorRetainsRights then some .retainedRightsSubjectToSuccessions
  else qualifyingPayment.map HypothecPartitionAttachment.qualifyingPaymentAccordingToRank

inductive HypothecCollocationClaim where
  | indeterminate
  | unliquidated
  | suspendedByCondition
  | other
  deriving Repr, DecidableEq

def article2680CollocateAccordingToRank (claim : HypothecCollocationClaim)
    (distributionOrCollocationAmongSeveralHypothecaryCreditors
      civilProcedureConditionsMet : Bool) : Bool :=
  claim != .other && distributionOrCollocationAmongSeveralHypothecaryCreditors &&
    civilProcedureConditionsMet

/-- The capacity requirement is the same for the debtor and a third-person grantor. -/
def article2681ConventionalGrantorEligible (capacityToAlienateHypothecatedProperty : Bool) :
    Bool :=
  capacityToAlienateHypothecatedProperty

inductive HypothecGrantorTitleRestriction where
  | conditional
  | subjectToAnnulment
  | other
  deriving Repr, DecidableEq

def article2682SameRestrictionRequired (restriction : HypothecGrantorTitleRestriction) : Bool :=
  restriction != .other

/-- Applies to a natural person's movable hypothec without delivery. -/
def article2683PropertyEligible (operatesEnterprise hypothecChargesEnterpriseProperty
    roadVehicleOrMovableDesignatedByRegulation regulatoryConditionsMet : Bool) : Bool :=
  (operatesEnterprise && hypothecChargesEnterpriseProperty) ||
    (roadVehicleOrMovableDesignatedByRegulation && regulatoryConditionsMet)

def article2683ConsumerFormAndContentRequired (actAccessoryToConsumerContract : Bool) : Bool :=
  actAccessoryToConsumerContract

/-- Assumes a person, partnership or trustee and a hypothec on a universality. -/
def article2684EnterpriseGrantorEligible (operatesEnterprise : Bool) : Bool :=
  operatesEnterprise

inductive NonEnterpriseUniversalitySubject where
  | qualifyingFinancialAccountCreditBalanceClaims
  | statutorySecuritiesOrSecurityEntitlements
  | otherPropertyDesignatedByRegulation
  | other
  deriving Repr, DecidableEq

def article2684_1ExceptionPermitsGrant (naturalPersonDoesNotOperateEnterprise
    canEncumberPropertyWithoutDelivery : Bool) (subject : NonEnterpriseUniversalitySubject) :
    Bool :=
  naturalPersonDoesNotOperateEnterprise && canEncumberPropertyWithoutDelivery &&
    subject != .other

/-- Assumes a person, partnership or trustee and a movable represented by a bill of lading. -/
def article2685BillOfLadingHypothecGrantorEligible (operatesEnterprise : Bool) : Bool :=
  operatesEnterprise

/-- Assumes a person, partnership or trustee. -/
def article2686FloatingHypothecEligible (operatesEnterprise onEnterpriseProperty : Bool) :
    Bool :=
  operatesEnterprise && onEnterpriseProperty

end QuebecLaw.Obligations
