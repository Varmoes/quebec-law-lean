namespace QuebecLaw.Successions

def article726HolographFormMet (testatorWroteEntireWill testatorSigned
    withoutTechnicalMeans : Bool) : Bool :=
  testatorWroteEntireWill && testatorSigned && withoutTechnicalMeans

inductive WitnessedWillSignature where
  | testatorSignedAtEnd
  | testatorAcknowledgedEarlierSignature
  | thirdPersonSignedInTestatorsPresenceOnInstructions
  | other
  deriving Repr, DecidableEq

structure WitnessedWillExecutionFacts where
  writtenByTestatorOrThirdPerson : Bool
  declaredWillBeforeTwoAdultWitnesses : Bool
  signature : WitnessedWillSignature
  witnessesSignedForthwithInTestatorsPresence : Bool
  deriving Repr

/-- Formalities in article 727 do not require disclosure of the will's contents. -/
def WitnessedWillExecutionFacts.article727RequirementsMet (facts : WitnessedWillExecutionFacts) :
    Bool :=
  facts.writtenByTestatorOrThirdPerson && facts.declaredWillBeforeTwoAdultWitnesses &&
    facts.signature != .other && facts.witnessesSignedForthwithInTestatorsPresence

def article728PageRequirementsMet (writtenByThirdPersonOrTechnicalMeans
    allRequiredPagesInitialledOrSignedByTestatorAndWitnesses
    notarialWillInvalidAsSuchWithOtherWitnessedFormalitiesMet : Bool) : Bool :=
  !writtenByThirdPersonOrTechnicalMeans ||
    allRequiredPagesInitialledOrSignedByTestatorAndWitnesses ||
    notarialWillInvalidAsSuchWithOtherWitnessedFormalitiesMet

structure UnreadableWillExecutionFacts where
  testatorUnableToRead : Bool
  oneWitnessReadWillBeforeOtherWitness : Bool
  declaredDocumentIsWillBeforeSameWitnesses : Bool
  signature : WitnessedWillSignature
  witnessesSignedForthwithInTestatorsPresence : Bool
  deriving Repr

def UnreadableWillExecutionFacts.article729RequirementsMet (facts : UnreadableWillExecutionFacts) :
    Bool :=
  facts.testatorUnableToRead && facts.oneWitnessReadWillBeforeOtherWitness &&
    facts.declaredDocumentIsWillBeforeSameWitnesses &&
    (facts.signature == .testatorSignedAtEnd ||
      facts.signature == .thirdPersonSignedInTestatorsPresenceOnInstructions) &&
    facts.witnessesSignedForthwithInTestatorsPresence

/-- Checks the special written declaration, alongside other applicable execution formalities. -/
def article730WrittenDeclarationMeetsRequirements
    (unableToSpeak ableToWrite personallyWroteWithoutTechnicalMeansInWitnessesPresence : Bool) :
    Bool :=
  unableToSpeak && ableToWrite && personallyWroteWithoutTechnicalMeansInWitnessesPresence

inductive SignLanguageInterpreterTestatorRelation where
  | spouse
  | directLineRelativeOrAffine
  | collateralRelativeOrAffine (degree : Nat)
  | other
  deriving Repr, DecidableEq

def article730_1InterpreterRelationDisqualifies : SignLanguageInterpreterTestatorRelation → Bool
  | .spouse | .directLineRelativeOrAffine => true
  | .collateralRelativeOrAffine degree => decide (degree ≤ 3)
  | .other => false

structure InterpretedWitnessedWillFacts where
  deafTestatorUnableToSpeakReadOrWriteCannotUseOtherRoute : Bool
  instructedDrafterThroughSignLanguageInterpreter : Bool
  declaredTranslatedDocumentToBeWillThroughInterpreterBeforeWitnesses : Bool
  canApplySignatureOrPersonalMark : Bool
  appliedSignatureOrPersonalMarkAtEnd : Bool
  thirdPersonSignedInPresenceAndOnInstructions : Bool
  witnessesSignedImmediatelyInTestatorsPresence : Bool
  interpreterChosenByTestatorAndQualifiedBeforeCourts : Bool
  interpretersRelationshipToTestator : SignLanguageInterpreterTestatorRelation
  interpreterSworeQualifyingWrittenOathBeforeDrafterTestatorAndWitnesses : Bool
  originalOathAttached : Bool
  deriving Repr

def InterpretedWitnessedWillFacts.article730_1RequirementsMet
    (facts : InterpretedWitnessedWillFacts) : Bool :=
  facts.deafTestatorUnableToSpeakReadOrWriteCannotUseOtherRoute &&
    facts.instructedDrafterThroughSignLanguageInterpreter &&
    facts.declaredTranslatedDocumentToBeWillThroughInterpreterBeforeWitnesses &&
    (if facts.canApplySignatureOrPersonalMark then facts.appliedSignatureOrPersonalMarkAtEnd
      else facts.thirdPersonSignedInPresenceAndOnInstructions) &&
    facts.witnessesSignedImmediatelyInTestatorsPresence &&
    facts.interpreterChosenByTestatorAndQualifiedBeforeCourts &&
    !article730_1InterpreterRelationDisqualifies facts.interpretersRelationshipToTestator &&
    facts.interpreterSworeQualifyingWrittenOathBeforeDrafterTestatorAndWitnesses &&
    facts.originalOathAttached

/-- The three kinds of legacy in article 731. -/
inductive TestamentaryLegacyKind where
  | universal
  | generalTitle
  | particularTitle
  deriving Repr, DecidableEq

inductive GeneralTitlePropertyCategory where
  | immovables
  | movables
  | privateProperty
  | communityProperty
  | acquests
  | corporealProperty
  | incorporealProperty
  deriving Repr, DecidableEq

inductive LegacyDispositionScope where
  | entireSuccession
  | ownershipOfAliquotShareOfSuccession
  | dismembermentOfOwnershipOfWholeOrAliquotShareOfSuccession
  | ownershipOrDismembermentOfWholeOrAliquotShareOfCategory
      (category : GeneralTitlePropertyCategory)
  | other
  deriving Repr, DecidableEq

/-- Classifies the underlying grant under articles 732–734.
Particular items excluded from it do not alter this classification under article 735. -/
def articles732To735LegacyKind : LegacyDispositionScope → TestamentaryLegacyKind
  | .entireSuccession => .universal
  | .ownershipOfAliquotShareOfSuccession
  | .dismembermentOfOwnershipOfWholeOrAliquotShareOfSuccession
  | .ownershipOrDismembermentOfWholeOrAliquotShareOfCategory _ => .generalTitle
  | .other => .particularTitle

end QuebecLaw.Successions
