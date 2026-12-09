namespace QuebecLaw.Property

inductive Article911PropertyRole where
  | owner
  | holderOfOtherRealRight
  | possessor
  | detainerOfPropertyOfOthers
  | administratorOfPropertyOfOthers
  | trusteeOfPropertyAppropriatedToPurpose
  deriving Repr, DecidableEq

/-- Recognizes the listed legal roles. Ownership or another real right may
be held individually or with others. -/
def article911RecognizesRole (_role : Article911PropertyRole) : Bool :=
  true

def article912MaySeekJudicialRecognition (holdsOwnershipOrOtherRealRight : Bool) : Bool :=
  holdsOwnershipOrOtherRealRight

def article913CommonUseRulesApply (thingInappropriableAndCommonToAll : Bool) : Bool :=
  thingInappropriableAndCommonToAll

def article913WaterOrAirMayBeAppropriated
    (waterOrAir notIntendedForPublicUtility collectedAndPlacedInReceptacles : Bool) : Bool :=
  waterOrAir && notIntendedForPublicUtility && collectedAndPlacedInReceptacles

def article914MayAppropriateByOccupation
    (thingOwnerlessAndSubjectToNoRight tookByOccupation intendedToBecomeOwner : Bool) : Bool :=
  thingOwnerlessAndSubjectToNoRight && tookByOccupation && intendedToBecomeOwner

inductive Article915PropertyAllocation where
  | belongsToPerson
  | belongsToState
  | appropriatedToPurpose
  deriving Repr, DecidableEq

def article915RecognizesAllocation (_allocation : Article915PropertyAllocation) : Bool :=
  true

inductive Article916AcquisitionMode where
  | contract
  | succession
  | occupation
  | prescription
  | accession
  | otherModeProvidedByLaw
  deriving Repr, DecidableEq

inductive Article916PropertyClassification where
  | stateProperty (acquiredBySuccessionVacancyOrConfiscation mingledWithOtherStateProperty : Bool)
  | publicInterestLegalPersonPropertyAppropriatedToPublicUtility
  | otherProperty
  deriving Repr, DecidableEq

/-- Determines the statutory bar under this article, without deciding whether
the claimed acquisition meets its other legal requirements. -/
def article916PrivateAcquisitionBarApplies (category : Article916PropertyClassification)
    (mode : Article916AcquisitionMode) : Bool :=
  match category with
  | .publicInterestLegalPersonPropertyAppropriatedToPublicUtility => true
  | .otherProperty => false
  | .stateProperty exceptionalSource mingled =>
    match mode with
    | .occupation | .prescription | .accession => !exceptionalSource || mingled
    | .contract | .succession | .otherModeProvidedByLaw => false

inductive Article917ConfiscatedPropertyOwner where
  | state
  | lawfullyAuthorizedPublicInterestLegalPerson
  deriving Repr, DecidableEq

def article917OwnerUponConfiscation
    (confiscatedUnderLaw authorizedPublicInterestLegalPersonTakesInThisCase : Bool) :
    Option Article917ConfiscatedPropertyOwner :=
  if confiscatedUnderLaw then some (
    if authorizedPublicInterestLegalPersonTakesInThisCase then .lawfullyAuthorizedPublicInterestLegalPerson
    else .state)
  else none

/-- Qualifying territory belongs to the State and its original titles are presumed. -/
def article918PartOfStateDomain
    (partOfTerritory ownedByNaturalOrLegalPerson transferredToTrustPatrimony : Bool) : Bool :=
  partOfTerritory && !ownedByNaturalOrLegalPerson && !transferredToTrustPatrimony

inductive Article919WaterBody where
  | lake
  | watercourse
  deriving Repr, DecidableEq

inductive Article919NavigationStatus where
  | navigableAndFloatable
  | neitherNavigableNorFloatable
  | otherCase
  deriving Repr, DecidableEq

inductive Article919StateAlienationTime where
  | beforeFebruaryNinth1918
  | afterFebruaryNinth1918
  | noQualifyingAlienationTimeEstablished
  deriving Repr, DecidableEq

inductive Article919BedOwnershipRule where
  | stateToHighWaterLine
  | carriedWithRiparianLandAtAlienation
  | lawOrConcessionControls
  | notDeterminedUnderModeledBranches
  deriving Repr, DecidableEq

/-- The earlier alienation branch expressly refers to watercourses.
The law or concession can displace the default rules. -/
def article919BedOwnershipRule (body : Article919WaterBody) (navigation : Article919NavigationStatus)
    (borderingLandAlienationTime : Article919StateAlienationTime)
    (lawOrConcessionProvidesOtherwise : Bool) : Article919BedOwnershipRule :=
  if lawOrConcessionProvidesOtherwise then .lawOrConcessionControls
  else
    match body, navigation, borderingLandAlienationTime with
    | _, .navigableAndFloatable, _ => .stateToHighWaterLine
    | _, .neitherNavigableNorFloatable, .afterFebruaryNinth1918 => .stateToHighWaterLine
    | .watercourse, .neitherNavigableNorFloatable, .beforeFebruaryNinth1918 =>
      .carriedWithRiparianLandAtAlienation
    | _, _, _ => .notDeterminedUnderModeledBranches

def article920TravelOnLakeOrWatercoursePermitted
    (accessLegal respectsRiparianRights didNotSetFootOnBanks compliesWithWaterUseConditions :
      Bool) : Bool :=
  accessLegal && respectsRiparianRights && didNotSetFootOnBanks && compliesWithWaterUseConditions

inductive Article921IntentToHoldRealRight where
  | established
  | presumedAndNotRebutted
  | absent
  deriving Repr, DecidableEq

inductive Article921Relationship where
  | possession
  | detentionOnly
  | noExerciseEstablished
  deriving Repr, DecidableEq

def article921Relationship
    (realRightExercisedInFactPersonallyOrThroughDetainer : Bool)
    (intention : Article921IntentToHoldRealRight) : Article921Relationship :=
  if !realRightExercisedInFactPersonallyOrThroughDetainer then .noExerciseEstablished
  else if intention == .absent then .detentionOnly
  else .possession

def article922PossessionProducesLegalEffects
    (possessionPeaceful continuous publicExercise unequivocal : Bool) : Bool :=
  possessionPeaceful && continuous && publicExercise && unequivocal

def article923DetentionQualityPresumedToContinue
    (startedOnBehalfOfAnotherOrAcknowledgedSuperiorDomain
      interversionOfTitleProvedByUnequivocalFacts : Bool) : Bool :=
  startedOnBehalfOfAnotherOrAcknowledgedSuperiorDomain &&
    !interversionOfTitleProvedByUnequivocalFacts

def article924ActDoesNotFoundPossession (merelyFacultativeOrTolerated : Bool) : Bool :=
  merelyFacultativeOrTolerated

def article925ContinuityPresumedSinceEntry (isPresentPossessor : Bool) : Bool :=
  isPresentPossessor

def article925MayJoinPossession (presentPossessor predecessorInTitle : Bool) : Bool :=
  presentPossessor && predecessorInTitle

def article925TemporaryInterferenceDoesNotBreakContinuity
    (exerciseOnlyTemporarilyPreventedOrInterrupted : Bool) : Bool :=
  exerciseOnlyTemporarilyPreventedOrInterrupted

end QuebecLaw.Property
