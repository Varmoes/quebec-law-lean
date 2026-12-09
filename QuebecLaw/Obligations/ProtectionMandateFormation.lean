namespace QuebecLaw.Obligations

inductive ProtectionMandateForm where
  | notarialActEnMinute
  | witnessedActSatisfyingArticle2167
  | other
  deriving Repr, DecidableEq

def article2166Formation (ofFullAge anticipatesPersonalOrPropertyIncapacity madeJointly : Bool)
    (form : ProtectionMandateForm) : Bool :=
  ofFullAge && anticipatesPersonalOrPropertyIncapacity && !madeJointly && form != .other

structure ProtectionMandateActivationFacts where
  incapacityOccurred : Bool
  medicalReportAscertainsIncapacity : Bool
  psychosocialReportAscertainsIncapacity : Bool
  designatedMandataryApplied : Bool
  courtHomologated : Bool
  deriving Repr

def ProtectionMandateActivationFacts.article2166MayPerform
    (facts : ProtectionMandateActivationFacts) : Bool :=
  facts.incapacityOccurred && facts.medicalReportAscertainsIncapacity &&
    facts.psychosocialReportAscertainsIncapacity && facts.designatedMandataryApplied &&
    facts.courtHomologated

def article2166_1MedicalDirectivePrevails (conflictingMedicalCareWishes : Bool) : Bool :=
  conflictingMedicalCareWishes

def article2166_1AccountsSpecified (recipientNamed : Bool) (intervalYears : Nat) : Bool :=
  recipientNamed && decide (0 < intervalYears ∧ intervalYears ≤ 3)

inductive ProtectionAccountRecipientStatus where
  | missing
  | unableToAct
  | ableToAct
  deriving Repr, DecidableEq

def article2166_1CourtMayDesignate (currentRecipient : ProtectionAccountRecipientStatus) : Bool :=
  currentRecipient != .ableToAct

inductive ProtectionMandatorSignature where
  | signedAtEnd
  | priorSignatureAcknowledged
  | thirdPersonSignedInPresenceAndOnInstructions
  | other
  deriving Repr, DecidableEq

structure WitnessedProtectionMandateFacts where
  declaresNatureBeforeTwoDisinterestedWitnessesAbleToAssessCapacity : Bool
  signature : ProtectionMandatorSignature
  bothWitnessesSignedImmediatelyInPresence : Bool
  deriving Repr

def WitnessedProtectionMandateFacts.article2167MeetsModeledFormalities
    (facts : WitnessedProtectionMandateFacts) : Bool :=
  facts.declaresNatureBeforeTwoDisinterestedWitnessesAbleToAssessCapacity &&
    facts.signature != .other && facts.bothWitnessesSignedImmediatelyInPresence

def article2167_1InterimOrderPermitted
    (proceedingsUnderway requestImminent actionNeededToPreventSeriousInjury
      courtConsidersOrderNecessaryForStatutoryPurpose : Bool) : Bool :=
  courtConsidersOrderNecessaryForStatutoryPurpose &&
    (proceedingsUnderway || (requestImminent && actionNeededToPreventSeriousInjury))

def article2167_1ExistingAdministrationContinues
    (existingAdministrationAct courtRevokedForSeriousReason : Bool) : Bool :=
  existingAdministrationAct && !courtRevokedForSeriousReason

structure ProtectionMandateDecisionFacts where
  servesMandatorInterest : Bool
  respectsRights : Bool
  safeguardsAutonomy : Bool
  considersWishesAndPreferences : Bool
  notificationPossible : Bool
  notifiedWithoutDelay : Bool
  deriving Repr

def ProtectionMandateDecisionFacts.article2167_2MeetsModeledDuties
    (facts : ProtectionMandateDecisionFacts) : Bool :=
  facts.servesMandatorInterest && facts.respectsRights && facts.safeguardsAutonomy &&
    facts.considersWishesAndPreferences && (!facts.notificationPossible || facts.notifiedWithoutDelay)

structure ProtectionMandateInvolvementFacts where
  consideredConditionNeedsFacultiesAndCircumstances : Bool
  maintainingRelationshipPossible : Bool
  maintainedRelationship : Bool
  involvementPossible : Bool
  involvedInDecisions : Bool
  informingPossible : Bool
  keptInformed : Bool
  deriving Repr

def ProtectionMandateInvolvementFacts.article2167_3MeetsModeledDuties
    (facts : ProtectionMandateInvolvementFacts) : Bool :=
  facts.consideredConditionNeedsFacultiesAndCircumstances &&
    (!facts.maintainingRelationshipPossible || facts.maintainedRelationship) &&
    (!facts.involvementPossible || facts.involvedInDecisions) &&
    (!facts.informingPossible || facts.keptInformed)

/-- Each duration is measured from homologation and is assessed using the applicable deadline rules. -/
def article2167_4InventoryTimely
    (daysToInventory daysToTransmitToDesignatedRecipient : Nat) : Bool :=
  decide (daysToInventory ≤ daysToTransmitToDesignatedRecipient ∧
    daysToTransmitToDesignatedRecipient ≤ 60)

def article2167_5SuccessorInventoryExempt
    (continuesAnotherMandatarysAdministration priorAccountRendered
      mandateRequiresInventory : Bool) : Bool :=
  continuesAnotherMandatarysAdministration && priorAccountRendered && !mandateRequiresInventory

end QuebecLaw.Obligations
