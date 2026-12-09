namespace QuebecLaw.Property

/-- A defect in the possessor's own possession delays its effects until cessation. -/
def article926PossessionEffectsAvailable (possessionDefective defectCeased : Bool) : Bool :=
  !possessionDefective || defectCeased

/-- A predecessor's defects do not ordinarily impair a successor,
subject to the specific rule of article 927. -/
def article926PredecessorDefectCarriesOverToSuccessor : Bool :=
  false

inductive PossessionClaimantClass where
  | thiefReceiverOrDefrauder
  | successorOfThiefReceiverOrDefrauder (unawareOfDefect : Bool)
  | other
  deriving Repr, DecidableEq

def article927MayInvokeEffects (claimant : PossessionClaimantClass) : Option Bool :=
  match claimant with
  | .thiefReceiverOrDefrauder => some false
  | .successorOfThiefReceiverOrDefrauder unaware => some unaware
  | .other => none

def article928RealRightPresumed (exercisesRealRightAsPossessor : Bool) : Bool :=
  exercisesRealRightAsPossessor

def article928ContestingBurdenMet (provedOwnRight
    noTitleDefectiveTitleOrDefectivePossessionMustBeProved suchGroundProved : Bool) : Bool :=
  provedOwnRight && (!noTitleDefectiveTitleOrDefectivePossessionMustBeProved || suchGroundProved)

inductive PossessoryActionRemedy where
  | endDisturbance
  | restorePossession
  deriving Repr, DecidableEq

inductive PossessoryInterference where
  | disturbance
  | dispossession
  | other
  deriving Repr, DecidableEq

def article929PossessoryAction (continuousPossessionForMoreThanYear : Bool)
    (interference : PossessoryInterference) : Option PossessoryActionRemedy :=
  if !continuousPossessionForMoreThanYear then none
  else
    match interference with
    | .disturbance => some .endDisturbance
    | .dispossession => some .restorePossession
    | .other => none

def article930AcquiresRealRightExercised (possessorCompliesWithPrescriptionRules : Bool) : Bool :=
  possessorCompliesWithPrescriptionRules

inductive PossessorFruitsTreatment where
  | noAccountAndPossessorBearsProductionCosts
  | remitNetFruitsAndRevenueSinceStartOfBadFaith (amount : Nat)
  deriving Repr, DecidableEq

def article931FruitsTreatment (possessorInGoodFaith : Bool)
    (fruitsAndRevenueSinceBadFaith allowableProductionCosts : Nat) : PossessorFruitsTreatment :=
  if possessorInGoodFaith then .noAccountAndPossessorBearsProductionCosts
  else .remitNetFruitsAndRevenueSinceStartOfBadFaith
    (fruitsAndRevenueSinceBadFaith - allowableProductionCosts)

def article932PossessorInGoodFaith (justifiedBeliefWhenPossessionBegan
    civilProceedingNotifiedAbsenceOfTitleOrDefectOfPossessionOrTitle : Bool) : Bool :=
  justifiedBeliefWhenPossessionBegan &&
    !civilProceedingNotifiedAbsenceOfTitleOrDefectOfPossessionOrTitle

def article933MayBeReimbursedOrIndemnified
    (possessorMadeConstructionPlantationOrWork accessionRulesAuthorize : Bool) : Bool :=
  possessorMadeConstructionPlantationOrWork && accessionRulesAuthorize

def article934MovableDeemedAbandoned
    (leftInPublicPlace slightValueOrVeryDeteriorated : Bool) : Bool :=
  leftInPublicPlace && slightValueOrVeryDeteriorated

def article934WithoutOwner (belongsToNoOne abandonedOrDeemedAbandoned : Bool) : Bool :=
  belongsToNoOne || abandonedOrDeemedAbandoned

inductive OwnerlessMovableRecipient where
  | personWhoAppropriatesByOccupation
  | collectingMunicipality
  | state
  | noRecipientEstablishedUnderArticle935
  deriving Repr, DecidableEq

def article935Recipient (ownerlessMovable appropriatedByOccupation abandoned
    municipalityCollectedItInItsTerritory : Bool) : OwnerlessMovableRecipient :=
  if !ownerlessMovable then .noRecipientEstablishedUnderArticle935
  else if appropriatedByOccupation then .personWhoAppropriatesByOccupation
  else if !abandoned then .noRecipientEstablishedUnderArticle935
  else if municipalityCollectedItInItsTerritory then .collectingMunicipality
  else .state

def article936OwnerlessImmovableBelongsToState (immovableWithoutOwner : Bool) : Bool :=
  immovableWithoutOwner

def article936MayAcquireByNaturalAccessionOrPrescription
    (immovableWithoutOwner statePossessesIt ministerialNoticeOfStateOwnershipRegistered : Bool) :
    Bool :=
  immovableWithoutOwner && !statePossessesIt && !ministerialNoticeOfStateOwnershipRegistered

def article937MinisterOfRevenueAdministersAndDisposes
    (stateAppropriatedThingWithoutOwner : Bool) : Bool :=
  stateAppropriatedThingWithoutOwner

inductive TreasureAllocation where
  | entirelyFinderOnOwnLand
  | halfFinderHalfLandOwner
  | discoveryForLandOwnerOutsideOrdinarySplit
  deriving Repr, DecidableEq

def article938Allocation (finderOwnsLand finderActingForLandOwner : Bool) : TreasureAllocation :=
  if finderOwnsLand then .entirelyFinderOnOwnLand
  else if finderActingForLandOwner then .discoveryForLandOwnerOutsideOrdinarySplit
  else .halfFinderHalfLandOwner

inductive LostOrForgottenMovableTreatment where
  | remainsOwnersCannotBeOccupiedButDetainerMayPrescribeThingOrSubrogatedPrice
  | noTreatmentEstablishedUnderArticle939
  deriving Repr, DecidableEq

def article939Treatment (lostOrForgottenMovable : Bool) : LostOrForgottenMovableTreatment :=
  if lostOrForgottenMovable then .remainsOwnersCannotBeOccupiedButDetainerMayPrescribeThingOrSubrogatedPrice
  else .noTreatmentEstablishedUnderArticle939

inductive FoundPropertyDuty where
  | attemptToFindOwner
  | returnToFoundOwner
  deriving Repr, DecidableEq

def article940FinderDuty (ownerFound : Bool) : FoundPropertyDuty :=
  if ownerFound then .returnToFoundOwner else .attemptToFindOwner

end QuebecLaw.Property
