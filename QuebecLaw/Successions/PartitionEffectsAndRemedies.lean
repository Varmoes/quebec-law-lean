namespace QuebecLaw.Successions

inductive ReturnByTakingLess where
  | pretakingByCoheirs
  | imputationToHeirsShare

def article882ReturnOpposableToPersonalCreditors (_method : ReturnByTakingLess)
    (heirBoundToMakeReturn returnMadeByTakingLess : Bool) : Bool :=
  heirBoundToMakeReturn && returnMadeByTakingLess

def article883InterestStarts (deathDay debtIncurredDay : Nat) : Nat :=
  max deathDay debtIncurredDay

def article883ReturnValue (capital interestAtPartition : Nat) : Nat :=
  capital + interestAtPartition

inductive PartitionExtent where
  | partialPartition
  | complete

inductive DeclaratoryOwnership where
  | ownedAloneAndDirectlyFromDeath
  | neverOwned
  deriving DecidableEq

/-- Evaluate against the property covered by the partition or allotment in
question. Property still awaiting distribution must be assessed separately. -/
def article884Ownership (_extent : PartitionExtent) (allottedToCopartitioner : Bool) :
    DeclaratoryOwnership :=
  if allottedToCopartitioner then .ownedAloneAndDirectlyFromDeath else .neverOwned

def article885ActEquivalentToPartition (objectIsEndingIndivisionBetweenCopartitioners : Bool) :
    Bool :=
  objectIsEndingIndivisionBetweenCopartitioners

inductive UndividedHeirDisposition where
  | actByHeir
  | realRightGrantedByHeir

def article886DispositionInopposable (_disposition : UndividedHeirDisposition)
    (propertyNotAllottedToActingHeir otherUndividedHeirConsented
      administrationOrSuccessorRelationsRulePermitsOpposability : Bool) : Bool :=
  propertyNotAllottedToActingHeir && !otherUndividedHeirConsented &&
    !administrationOrSuccessorRelationsRulePermitsOpposability

def article887ActRetainsEffect (validlyMadeDuringIndivisionResultingFromDeath : Bool) : Bool :=
  validlyMadeDuringIndivisionResultingFromDeath

def article887RecipientDeemedToHaveActed
    (actRetainsEffect concernsPropertyDevolvingToRecipient : Bool) : Bool :=
  actRetainsEffect && concernsPropertyDevolvingToRecipient

inductive ClaimAffectedByDeclaratoryEffect where
  | claimAgainstThirdPerson
  | assignmentByCoheirDuringIndivision
  | seizureInThirdPersonsHandsByCoheirCreditor

def article888DeclaratoryEffectApplies (_category : ClaimAffectedByDeclaratoryEffect) : Bool :=
  true

def article888AllotmentOpposableToDebtor (assignmentOpposabilityRulesSatisfied : Bool) : Bool :=
  assignmentOpposabilityRulesSatisfied

inductive PartitionWarrantyGround where
  | disturbance
  | eviction

def article889WarrantyGround : PartitionWarrantyGround → Bool → Bool → Bool
  | .disturbance, causeBeforePartition, _ => causeBeforePartition
  | .eviction, causeBeforePartition, causedByWarrantorsPersonalActOrOmission =>
    causeBeforePartition || causedByWarrantorsPersonalActOrOmission

def article890InsolvencyAsEviction (claimDevolvedToCopartitioner insolvencyBeforePartition : Bool) :
    Bool :=
  claimDevolvedToCopartitioner && insolvencyBeforePartition

def article891WarrantyRemains (evictionExceptedByPartitionStipulation
    evictedThroughOwnFault : Bool) : Bool :=
  !evictionExceptedByPartitionStipulation && !evictedThroughOwnFault

/-- Amounts use a common unit. A ratio is checked by cross-multiplication,
leaving legally applicable rounding to the caller. -/
def article892PersonalIndemnityProportion
    (lossAsValuedOnPartitionDay shareNumerator shareDenominator indemnity : Nat) : Bool :=
  decide (0 < shareDenominator ∧ shareNumerator ≤ shareDenominator ∧
    indemnity * shareDenominator = lossAsValuedOnPartitionDay * shareNumerator)

def article893ParticipatesInRedistribution
    (isWarrantee isCopartitioner solvent : Bool) : Bool :=
  isWarrantee || (isCopartitioner && solvent)

def article893RedistributionProportion
    (insolventCopartitionersUnpaidAmount participantsTotalWeight
      recipientWeight amountAllocated : Nat) : Bool :=
  decide (0 < participantsTotalWeight ∧ recipientWeight ≤ participantsTotalWeight ∧
    amountAllocated * participantsTotalWeight =
      insolventCopartitionersUnpaidAmount * recipientWeight)

inductive WarrantyPrescriptionGround where
  | eviction (evictionDay : Nat)
  | disturbance (discoveryDay : Nat)
  | successionDebtorInsolvency (partitionDay : Nat)

def article894PrescriptionStartingDay : WarrantyPrescriptionGround → Nat
  | .eviction day | .disturbance day | .successionDebtorInsolvency day => day

/-- The deadline is the legally computed three-year cutoff for the governing
starting day, with procedural and prescription rules handled separately. -/
def article894WarrantyActionWithinDeadline (filingDay deadline : Nat) : Bool :=
  decide (filingDay ≤ deadline)

def article895PartitionMayBeAnnulled (_extent : PartitionExtent)
    (contractNullityGroundEstablished : Bool) : Bool :=
  contractNullityGroundEstablished

def article895SupplementOrCorrectionMayReplaceAnnulment
    (benefitsCopartitioners : Bool) : Bool :=
  benefitsCopartitioners

def article896OmissionAloneDoesNotGroundNullity (onlyOmissionOfUndividedProperty : Bool) : Bool :=
  onlyOmissionOfUndividedProperty

def article896SupplementAvailable (undividedPropertyOmitted : Bool) : Bool :=
  undividedPropertyOmitted

def article897ValuationForLesion (propertyValueAtPartition : Nat) : Nat :=
  propertyValueAtPartition

inductive PartitionSupplementMedium where
  | money
  | inKind

def article898DefendantMayEndNullityAction (_medium : PartitionSupplementMedium)
    (actionSeeksNullity defendantOfferedAndDeliveredRequiredSupplementToPlaintiff : Bool) : Bool :=
  actionSeeksNullity && defendantOfferedAndDeliveredRequiredSupplementToPlaintiff

end QuebecLaw.Successions
