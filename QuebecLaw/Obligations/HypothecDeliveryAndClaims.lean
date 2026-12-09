namespace QuebecLaw.Obligations

inductive HypothecDeliveringAct where
  | physicalDeliveryToCreditor
  | continuedPhysicalHoldingOfItemAlreadyHeld (grantorConsents : Bool)
  | other
  deriving Repr, DecidableEq

/-- Assumes the act is performed to secure the creditor's claim. -/
def article2702DeliveryConstitutesHypothec : HypothecDeliveringAct → Bool
  | .physicalDeliveryToCreditor => true
  | .continuedPhysicalHoldingOfItemAlreadyHeld consents => consents
  | .other => false

def article2703PublishedByHolding (creditorHoldingIsContinuous : Bool) : Bool :=
  creditorHoldingIsContinuous

inductive HypothecTemporaryHandoverPurpose where
  | evaluation
  | repair
  | transformation
  | improvement
  | other
  deriving Repr, DecidableEq

inductive HypothecHoldingInterruption where
  | thirdPersonPreventedHolding (creditorConsented : Bool)
  | temporaryHandoverToGrantorOrThirdPerson (purpose : HypothecTemporaryHandoverPurpose)
  | other
  deriving Repr, DecidableEq

def article2704HoldingDeemedContinuous : HypothecHoldingInterruption → Bool
  | .thirdPersonPreventedHolding consented => !consented
  | .temporaryHandoverToGrantorOrThirdPerson purpose => purpose != .other
  | .other => false

def article2705ThirdPersonHoldingPublishes
    (grantorConsented thirdPersonHoldsForCreditor thirdPersonReceivedWrittenEvidence : Bool) : Bool :=
  grantorConsented && thirdPersonHoldsForCreditor && thirdPersonReceivedWrittenEvidence

def article2706MayRevendicate
    (preventedFromHolding preventionDueToOtherCreditorsHypothecaryRightsOrExecution : Bool) :
    Bool :=
  preventedFromHolding && !preventionDueToOtherCreditorsHypothecaryRightsOrExecution

def article2707MayPublishLaterByRegistration
    (movableHypothecGrantedWithDelivery publicationNotInterrupted : Bool) : Bool :=
  movableHypothecGrantedWithDelivery && publicationNotInterrupted

inductive HypothecArticle2708Property where
  | representedByBillOfLadingOrOtherNegotiableInstrument
  | claim
  | other
  deriving Repr, DecidableEq

/-- Opposability against the grantor's creditors. An elapsed-day value represents
actual remittance after performance, including the same day. -/
def article2708OpposableFromPerformance (property : HypothecArticle2708Property)
    (creditorPerformed : Bool) (elapsedDaysToRemittance : Option Nat) : Bool :=
  property != .other && creditorPerformed &&
    (elapsedDaysToRemittance.any fun days => decide (days ≤ 10))

inductive HypothecNegotiationMode where
  | endorsementAndDelivery
  | deliveryAlone
  deriving Repr, DecidableEq

def article2709Remitted (mode : HypothecNegotiationMode)
    (endorsed delivered : Bool) : Bool :=
  delivered && (mode == .deliveryAlone || endorsed)

inductive HypothecClaimDeliveryMode where
  | withDelivery
  | withoutDelivery
  deriving Repr, DecidableEq

/-- Both modes require opposability under the assignment-of-claims rules
before enforcing against the debtor of a hypothecated claim. -/
def article2710ClaimDebtorOpposabilityMet (_mode : HypothecClaimDeliveryMode)
    (opposableAsAssignmentOfClaims : Bool) : Bool :=
  opposableAsAssignmentOfClaims

end QuebecLaw.Obligations
