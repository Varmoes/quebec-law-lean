namespace QuebecLaw.Obligations

inductive DepositHandingOver where
  | actual
  | fictitious (depositaryAlreadyDetainsUnderAnotherTitle : Bool)
  | noneEstablished
  deriving Repr, DecidableEq

def DepositHandingOver.sufficientUnderArticle2281 (handingOver : DepositHandingOver) : Bool :=
  match handingOver with
  | .actual => true
  | .fictitious alreadyDetains => alreadyDetains
  | .noneEstablished => false

structure Article2280DepositFacts where
  contractExists : Bool
  movableProperty : Bool
  handingOver : DepositHandingOver
  depositaryUndertakesCustodyForCertainTime : Bool
  depositaryUndertakesRestorationToDepositor : Bool
  deriving Repr

def Article2280DepositFacts.meetsDepositDefinition (facts : Article2280DepositFacts) : Bool :=
  facts.contractExists && facts.movableProperty &&
    facts.handingOver.sufficientUnderArticle2281 &&
    facts.depositaryUndertakesCustodyForCertainTime && facts.depositaryUndertakesRestorationToDepositor

inductive Article2280TitleRule where
  | gratuitousDefault
  | onerousTitlePermittedByUsageOrAgreement
  deriving Repr, DecidableEq

def article2280TitleRule (usageOrAgreementPermitsOnerousTitle : Bool) : Article2280TitleRule :=
  if usageOrAgreementPermitsOnerousTitle then .onerousTitlePermittedByUsageOrAgreement
  else .gratuitousDefault

inductive Article2282DepositaryStatus where
  | minor
  | adultUnderTutorship
  | underProtectionMandate
  | outsideProtectedCategories
  deriving Repr, DecidableEq

inductive Article2282PropertyStatus where
  | remainsInDepositaryHands
  | restitutionInKindImpossible (propertyValueInCents enrichmentInCents : Nat)
  | other
  deriving Repr, DecidableEq

inductive Article2282Recourse where
  | mayRevendicateProperty
  | mayClaimValueUpToEnrichment (amountInCents : Nat)
  | noRecourseEstablishedUnderThisRule
  deriving Repr, DecidableEq

/-- Determines the respective recourses on classified facts about a protected depositary. -/
def article2282Recourse (depositary : Article2282DepositaryStatus)
    (property : Article2282PropertyStatus) : Article2282Recourse :=
  match depositary, property with
  | .outsideProtectedCategories, _ | _, .other => .noRecourseEstablishedUnderThisRule
  | _, .remainsInDepositaryHands => .mayRevendicateProperty
  | _, .restitutionInKindImpossible value enrichment =>
    .mayClaimValueUpToEnrichment (min value enrichment)

structure Article2283CustodyFacts where
  exercisedPrudenceAndDiligence : Bool
  usedProperty : Bool
  depositorPermittedUse : Bool
  deriving Repr

def Article2283CustodyFacts.meetsDuties (facts : Article2283CustodyFacts) : Bool :=
  facts.exercisedPrudenceAndDiligence && (!facts.usedProperty || facts.depositorPermittedUse)

theorem Article2283CustodyFacts.meetsDuties_iff (facts : Article2283CustodyFacts) :
    facts.meetsDuties = true ↔ facts.exercisedPrudenceAndDiligence = true ∧
      (facts.usedProperty = false ∨ facts.depositorPermittedUse = true) := by
  simp [meetsDuties]

inductive Article2284OwnershipProofTarget where
  | depositor
  | personToWhomPropertyMustBeRestored
  | other
  deriving Repr, DecidableEq

def Article2284OwnershipProofTarget.demandBarred (target : Article2284OwnershipProofTarget) : Bool :=
  match target with
  | .depositor | .personToWhomPropertyMustBeRestored => true
  | .other => false

inductive Article2285IssuedDocument where
  | receipt
  | otherDocumentEvidencingDeposit
  | otherDocumentGivingHolderWithdrawalRight
  | noneEstablished
  deriving Repr, DecidableEq

/-- The restitution demand triggers the duty even if an agreed term remains. -/
def article2285RestitutionDueOnDemand (depositorDemandedRestitution : Bool) : Bool :=
  depositorDemandedRestitution

def Article2285IssuedDocument.mayRequireReturn (document : Article2285IssuedDocument) : Bool :=
  match document with
  | .receipt | .otherDocumentEvidencingDeposit | .otherDocumentGivingHolderWithdrawalRight => true
  | .noneEstablished => false

inductive Article2286PropertyStatus where
  | originalPropertyAvailable
  | perishedBySuperiorForce (depositaryReceivedReplacement : Bool)
  | otherUnavailability
  deriving Repr, DecidableEq

inductive Article2286RestitutionObject where
  | samePropertyReceived
  | replacementReceivedForLoss
  deriving Repr, DecidableEq

def article2286RestitutionObject (property : Article2286PropertyStatus) :
    Option Article2286RestitutionObject :=
  match property with
  | .originalPropertyAvailable => some .samePropertyReceived
  | .perishedBySuperiorForce true => some .replacementReceivedForLoss
  | .perishedBySuperiorForce false | .otherUnavailability => none

structure Article2287Effect where
  mustRestoreFruitsOrRevenuesReceived : Bool
  owesInterestOnDepositedMoney : Bool
  deriving Repr, DecidableEq

def article2287Effect (fruitsOrRevenuesReceived moneyDeposited
    inDefaultForFailingToRestoreMoney : Bool) : Article2287Effect :=
  ⟨fruitsOrRevenuesReceived, moneyDeposited && inDefaultForFailingToRestoreMoney⟩

theorem article2287_interestRequiresDefault (fruits money : Bool) :
    (article2287Effect fruits money false).owesInterestOnDepositedMoney = false := by
  simp [article2287Effect]

end QuebecLaw.Obligations
