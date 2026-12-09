namespace QuebecLaw.Successions

inductive NotarialWillInitialReadingAttendance where
  | notaryAndTestatorAlone
  | inPresenceOfWitnessChosenByTestator
  | other
  deriving Repr, DecidableEq

/-- The ordinary execution requirements, subject to the special formalities
for particular wills. Initial reading and later declaration are separate. -/
def article717OrdinaryExecutionRequirementsMet
    (notaryReadWillToTestator : Bool) (readingAttendance : NotarialWillInitialReadingAttendance)
    (testatorDeclaredLastWishesInPresenceOfWitness
      allRequiredSignaturesMadeInEachOthersPresence : Bool) : Bool :=
  notaryReadWillToTestator && readingAttendance != .other &&
    testatorDeclaredLastWishesInPresenceOfWitness && allRequiredSignaturesMadeInEachOthersPresence

def article718OrdinaryFormalitiesPresumed
    (lawsGoverningNotarialProfessionDisplacePresumption : Bool) : Bool :=
  !lawsGoverningNotarialProfessionDisplacePresumption

def article718SpecialFormalitiesReasonStatedIfRequired
    (specialFormalitiesApply reasonMentionedInAct : Bool) : Bool :=
  !specialFormalitiesApply || reasonMentionedInAct

def article719DeclarationSubstitutesForTestatorSignature
    (testatorCannotSign willContainsTestatorsDeclarationOfInability
      notaryReadDeclarationToTestatorBeforeTwoWitnesses : Bool) : Bool :=
  testatorCannotSign && willContainsTestatorsDeclarationOfInability &&
    notaryReadDeclarationToTestatorBeforeTwoWitnesses

def article720BlindTestatorReadingRequirementsMet
    (notaryReadWillToTestatorBeforeTwoWitnesses
      willContainsNotarysDeclarationOfReadingBeforeWitnesses declarationAlsoRead : Bool) : Bool :=
  notaryReadWillToTestatorBeforeTwoWitnesses &&
    willContainsNotarysDeclarationOfReadingBeforeWitnesses && declarationAlsoRead

inductive Article721DeclarationReading where
  | testatorAbleToSpeak (testatorReadDeclarationAloudBeforeNotaryAndWitness : Bool)
  | testatorUnableToSpeak (notaryReadDeclarationToTestatorBeforeWitness : Bool)
  deriving Repr, DecidableEq

def article721DeafTestatorReadingRequirementsMet
    (testatorReadWillInPresenceOfNotary : Bool) (readingAttendance : NotarialWillInitialReadingAttendance)
    (willReadAloudIfTestatorCouldDoSo statedReadingParticipantsInWill : Bool)
    (declarationReading : Article721DeclarationReading) : Bool :=
  testatorReadWillInPresenceOfNotary && readingAttendance != .other &&
    willReadAloudIfTestatorCouldDoSo && statedReadingParticipantsInWill &&
    match declarationReading with
    | .testatorAbleToSpeak read | .testatorUnableToSpeak read => read

def article722WritingRequirementMet
    (testatorUnableToExpressWishesAloud gaveWishesToNotaryInWriting : Bool) : Bool :=
  !testatorUnableToExpressWishesAloud || gaveWishesToNotaryInWriting

inductive NotarialWillRelationship where
  | spouse
  | relatedOrConnectedInDirectLine (degree : Nat)
  | relatedOrConnectedInCollateralLine (degree : Nat)
  | unrelated
  deriving Repr, DecidableEq

/-- The French wording places the third-degree limit after collateral
relationship. The model can also apply that limit to the direct line to
represent a possible reading of the English wording. -/
def NotarialWillRelationship.disqualified
    (directLineAlsoLimitedToThirdDegree : Bool) : NotarialWillRelationship → Bool
  | .spouse => true
  | .relatedOrConnectedInDirectLine degree =>
    !directLineAlsoLimitedToThirdDegree || decide (degree ≤ 3)
  | .relatedOrConnectedInCollateralLine degree => decide (degree ≤ 3)
  | .unrelated => false

structure Article722_1InterpreterFacts where
  deafTestatorCannotSpeakReadOrWriteAndOtherRoutesUnavailable : Bool
  conveyedWishesToNotaryBySignLanguageInterpreter : Bool
  affirmedTranslatedWillByInterpreterBeforeNotaryAndWitness : Bool
  interpreterChosenByTestatorAndQualifiedBeforeCourts : Bool
  interpreterRelationship : NotarialWillRelationship
  priorWrittenOathBeforeNotaryTestatorAndWitness : Bool
  oathPromisesImpartialityAccuracyAndConfidentiality : Bool
  originalOathAttached : Bool
  deriving Repr

def Article722_1InterpreterFacts.requirementsMet (facts : Article722_1InterpreterFacts)
    (directLineAlsoLimitedToThirdDegree : Bool) : Bool :=
  facts.deafTestatorCannotSpeakReadOrWriteAndOtherRoutesUnavailable &&
    facts.conveyedWishesToNotaryBySignLanguageInterpreter &&
    facts.affirmedTranslatedWillByInterpreterBeforeNotaryAndWitness &&
    facts.interpreterChosenByTestatorAndQualifiedBeforeCourts &&
    !facts.interpreterRelationship.disqualified directLineAlsoLimitedToThirdDegree &&
    facts.priorWrittenOathBeforeNotaryTestatorAndWitness &&
    facts.oathPromisesImpartialityAccuracyAndConfidentiality && facts.originalOathAttached

def article723NotaryEligibleAsToRelationship (directLineAlsoLimitedToThirdDegree : Bool)
    (relationship : NotarialWillRelationship) : Bool :=
  !relationship.disqualified directLineAlsoLimitedToThirdDegree

def article724OfficiatingNotaryMayBeDesignatedLiquidator (officeFulfilledGratuitously : Bool) :
    Bool :=
  officeFulfilledGratuitously

def article725WitnessEligible (ofFullAge employedByOfficiatingNotary witnessIsNotary : Bool) :
    Bool :=
  ofFullAge && (!employedByOfficiatingNotary || witnessIsNotary)

def article725WitnessIdentificationRequirementMet (namedInWill describedInWill : Bool) :
    Bool :=
  namedInWill && describedInWill

end QuebecLaw.Successions
