namespace QuebecLaw.Property

inductive Article941DeclarationRecipient where
  | peaceOfficer
  | municipalityOfDiscovery
  | personInChargeOfPlaceOfDiscovery
  | other
  deriving Repr, DecidableEq

def article941PrescriptionDeclarationSatisfied (declared : Bool)
    (recipient : Article941DeclarationRecipient) : Bool :=
  declared && recipient != .other

inductive Article941FinderChoice where
  | keep
  | disposeAsDetainer
  | handToDeclarationRecipientForDetention
  deriving Repr, DecidableEq

def article941OptionsAfterDeclaration (validDeclaration : Bool) : List Article941FinderChoice :=
  if validDeclaration then [.keep, .disposeAsDetainer, .handToDeclarationRecipientForDetention]
  else []

structure Article942AuctionNotice where
  newspaperCirculatedInLocalityOfDiscovery : Bool
  statesNaturePlaceDayAndHour : Bool
  daysAfterPublication : Nat
  deriving Repr

def article942AuctionNoticeSatisfied (notice : Article942AuctionNotice) : Bool :=
  notice.newspaperCirculatedInLocalityOfDiscovery && notice.statesNaturePlaceDayAndHour &&
    decide (10 ≤ notice.daysAfterPublication)

def article942AuctionAvailable (unclaimedWithinSixtyDays : Bool)
    (notice : Article942AuctionNotice) : Bool :=
  unclaimedWithinSixtyDays && article942AuctionNoticeSatisfied notice

def article942MayDisposeImmediately (perishable : Bool) : Bool :=
  perishable

inductive Article942NoBidderDisposition where
  | privateSale
  | giftToCharity
  | destroy (saleAndGiftImpossible : Bool)
  deriving Repr, DecidableEq

def article942AfterAuctionWithoutBidder (noBidderAtAuction : Bool)
    (disposition : Article942NoBidderDisposition) : Bool :=
  noBidderAtAuction &&
    match disposition with
    | .privateSale | .giftToCharity => true
    | .destroy impossible => impossible

inductive Article943PublicHolderGround where
  | claimedButAdministrationCostsNotReimbursedWithinSixtyDays
  | competingClaimants (periodOfAtLeastSixtyDaysExpired
      anyClearTitleEstablishedOrProceedingInstitutedInTime : Bool)
  | courtDeposit (unclaimedWithinSixtyDaysOfNotice : Bool)
  | courtDepositNoticeImpossible (unclaimedWithinSixMonthsOfFinalJudgmentOrDiscontinuance : Bool)
  deriving Repr, DecidableEq

def article943AuctionAvailable (stateOrMunicipalityHoldsMovable : Bool)
    (ground : Article943PublicHolderGround) (notice : Article942AuctionNotice) : Bool :=
  stateOrMunicipalityHoldsMovable && article942AuctionNoticeSatisfied notice &&
    match ground with
    | .claimedButAdministrationCostsNotReimbursedWithinSixtyDays => true
    | .competingClaimants expired titleOrProceeding => expired && !titleOrProceeding
    | .courtDeposit unclaimed | .courtDepositNoticeImpossible unclaimed => unclaimed

def article944EntrustedThingForgotten (entrustedForSafekeepingWorkOrProcessing
    unclaimedWithinNinetyDaysOfCompletionOrAgreedTime : Bool) : Bool :=
  entrustedForSafekeepingWorkOrProcessing && unclaimedWithinNinetyDaysOfCompletionOrAgreedTime

def article944HolderMayDispose (entrustedThingForgotten ninetyDayNoticeToEntrustingPerson : Bool) :
    Bool :=
  entrustedThingForgotten && ninetyDayNoticeToEntrustingPerson

inductive Article945Disposition where
  | auction (notice : Article942AuctionNotice)
  | privateSale
  | charitableGift (cannotBeSold : Bool)
  | discretionaryDisposition (cannotBeSoldOrGiven : Bool)
  deriving Repr

def article945DispositionPermitted (article944RequirementsMet : Bool)
    (disposition : Article945Disposition) : Bool :=
  article944RequirementsMet &&
    match disposition with
    | .auction notice => article942AuctionNoticeSatisfied notice
    | .privateSale => true
    | .charitableGift cannotSell => cannotSell
    | .discretionaryDisposition cannotSellOrGive => cannotSellOrGive

def article946OwnerMayRevendicate (ownerOfLostOrForgottenThing ownershipPrescribed
    offersCostsAndApplicableWorkValue thingAlreadyAlienated : Bool) : Bool :=
  ownerOfLostOrForgottenThing && !ownershipPrescribed &&
    offersCostsAndApplicableWorkValue && !thingAlreadyAlienated

def article946HolderMayRetainUntilPayment (paymentMade : Bool) : Bool :=
  !paymentMade

def article946NetSaleProceeds (salePrice administrationCost alienationCost workValue : Nat) :
    Nat :=
  salePrice - (administrationCost + alienationCost + workValue)

def article946PostAlienationRecovery (ownerOfLostOrForgottenThing ownershipPrescribed
    thingAlienated : Bool) (netSaleProceeds : Nat) : Option Nat :=
  if ownerOfLostOrForgottenThing && !ownershipPrescribed && thingAlienated then
    some netSaleProceeds
  else none

inductive Article947OwnershipPower where
  | use
  | enjoy
  | dispose
  deriving Repr, DecidableEq

def article947MayExercise (_power : Article947OwnershipPower)
    (owner applicableLegalLimitsAndConditionsRespected : Bool) : Bool :=
  owner && applicableLegalLimitsAndConditionsRespected

inductive Article947OwnershipConfiguration where
  | modality
  | dismemberment
  deriving Repr, DecidableEq

def article947OwnershipConfigurations : List Article947OwnershipConfiguration :=
  [.modality, .dismemberment]

inductive Article948AccessionBasis where
  | production
  | naturalUnion (unionOccurred : Bool)
  | artificialUnion (unionOccurred : Bool)
  deriving Repr, DecidableEq

def article948OwnerHasAccessionRight (owner : Bool) (basis : Article948AccessionBasis) : Bool :=
  owner &&
    match basis with
    | .production => true
    | .naturalUnion united | .artificialUnion united => united

def article949OwnerTakesFruitsAndRevenuesAndBearsOwnProductionCosts (owner : Bool) : Bool :=
  owner

def article950LossRiskOnOwner (owner : Bool) : Bool :=
  owner

inductive Article951RelativeLocation where
  | aboveSurface
  | belowSurface
  deriving Repr, DecidableEq

def article951SoilOwnershipExtends (_location : Article951RelativeLocation)
    (soilOwned : Bool) : Bool :=
  soilOwned

def article951OwnerMayConstructWorkOrPlant (_location : Article951RelativeLocation)
    (soilOwned applicablePublicRightsRespected : Bool) : Bool :=
  soilOwned && applicablePublicRightsRespected

def article952CompelledTransferPermitted (lawfulExpropriation publicUtility
    indemnityJust indemnityPrior : Bool) : Bool :=
  lawfulExpropriation && publicUtility && indemnityJust && indemnityPrior

def article953OwnerMayRevendicate (owner targetPossessor targetDetainerWithoutRight : Bool) :
    Bool :=
  owner && (targetPossessor || targetDetainerWithoutRight)

def article953OwnerMayObject (owner encroachment useOfProperty
    useAuthorizedByOwnerOrLaw : Bool) : Bool :=
  owner && (encroachment || (useOfProperty && !useAuthorizedByOwnerOrLaw))

inductive Article954Kind where
  | artificial
  | natural
  deriving Repr, DecidableEq

def article954ImmovableAccessionKind (voluntary : Bool) : Article954Kind :=
  if voluntary then .artificial else .natural

inductive Article955Presumption where
  | madeByOwner
  | atOwnersExpense
  | belongsToOwner
  deriving Repr, DecidableEq

def article955Presumptions (constructionWorkOrPlantationOnImmovable : Bool) :
    List Article955Presumption :=
  if constructionWorkOrPlantationOnImmovable then [.madeByOwner, .atOwnersExpense, .belongsToOwner]
  else []

end QuebecLaw.Property
