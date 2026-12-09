namespace QuebecLaw.Property

def article1028ManagerAppointmentPresumed (coOwnerAdministersUndividedProperty
    otherCoOwnersKnow noOtherCoOwnerObjects : Bool) : Bool :=
  coOwnerAdministersUndividedProperty && otherCoOwnersKnow && noOtherCoOwnerObjects

/-- The manager acts alone as an administrator of the property of others with simple administration. -/
inductive IndivisionManagerAuthority where
  | actsAloneWithSimpleAdministration
  deriving Repr, DecidableEq

def article1029ManagerAuthority : IndivisionManagerAuthority :=
  .actsAloneWithSimpleAdministration

def article1030PartitionMayBeDemanded
    (postponedByAgreementWillJudgmentOrLaw impossibleBecauseAppropriatedToLastingPurpose : Bool) :
    Bool :=
  !postponedByAgreementWillJudgmentOrLaw && !impossibleBecauseAppropriatedToLastingPurpose

structure IndivisionDecisionSupport where
  supportingCoOwners : Nat
  totalCoOwners : Nat
  supportingShares : Nat
  totalShares : Nat
  deriving Repr

def IndivisionDecisionSupport.article1031MayConvert
    (support : IndivisionDecisionSupport) (immovableMainlyResidential : Bool) : Bool :=
  immovableMainlyResidential &&
    decide (0 < support.totalCoOwners ∧ support.supportingCoOwners ≤ support.totalCoOwners ∧
      0 < support.totalShares ∧ support.supportingShares ≤ support.totalShares ∧
      3 * support.totalCoOwners ≤ 4 * support.supportingCoOwners ∧
      9 * support.totalShares ≤ 10 * support.supportingShares)

def article1031CashApportionmentPermitted
    (qualifyingConversion objectorRefusesToSignDeclaration : Bool) : Bool :=
  qualifyingConversion && objectorRefusesToSignDeclaration

/-- Articles 1031 and 1033 increase existing shares proportionately to each
participant's payment. The result is the exact fraction of the outgoing share transferred. -/
def cashApportionmentOutgoingShareFraction (individualPayment totalCashApportionment : Nat) :
    Option (Nat × Nat) :=
  if totalCashApportionment == 0 || totalCashApportionment < individualPayment then none
  else some (individualPayment, totalCashApportionment)

def article1032CourtMayPostpone
    (coOwnerApplied preventsLoss requestedPeriodAtMostTwoYears : Bool) : Bool :=
  coOwnerApplied && preventsLoss && requestedPeriodAtMostTwoYears

def article1032RevisionAvailable (reasonsForContinuingCeased intolerable greatRisksForCoOwners :
    Bool) : Bool :=
  reasonsForContinuingCeased || intolerable || greatRisksForCoOwners

inductive IndivisionObjectorApportionment where
  | inKind (easilyDetachable : Bool)
  | money
  deriving Repr, DecidableEq

/-- The route is chosen by the objecting co-owner. -/
def article1033ChosenApportionmentPermitted (objectsToContinuingIndivision : Bool)
    (route : IndivisionObjectorApportionment) : Bool :=
  objectsToContinuingIndivision &&
    match route with
    | .inKind easilyDetachable => easilyDetachable
    | .money => true

def article1033MaySelectLeastPrejudicialInKindAllotment (apportioningInKind : Bool) : Bool :=
  apportioningInKind

inductive IndivisionShareValuationRoute where
  | noValuationRequiredByThisRule
  | usePersonDesignatedByAllCoOwners
  | courtValuationRoute
  deriving Repr, DecidableEq

def article1034ValuationRoute (shareInKindOrMoneyAgreed allCoOwnersAgreedOnAppraiser : Bool) :
    IndivisionShareValuationRoute :=
  if shareInKindOrMoneyAgreed then .noValuationRequiredByThisRule
  else if allCoOwnersAgreedOnAppraiser then .usePersonDesignatedByAllCoOwners
  else .courtValuationRoute

def article1035AdministrationClaimPaidFromAssetsBeforePartition
    (claimArisesFromAdministration : Bool) : Bool :=
  claimArisesFromAdministration

def article1035CoOwnersCreditorMayDemandPartition
    (proceedsByObliqueAction debtorCoOwnerCouldDemandPartition : Bool) : Bool :=
  proceedsByObliqueAction && debtorCoOwnerCouldDemandPartition

/-- The French text expressly requires a majority by headcount and by shares. -/
def IndivisionDecisionSupport.article1036MayTerminate
    (support : IndivisionDecisionSupport) (substantialPartLostOrExpropriated : Bool) : Bool :=
  substantialPartLostOrExpropriated &&
    decide (support.supportingCoOwners ≤ support.totalCoOwners ∧
      support.supportingShares ≤ support.totalShares ∧
      support.totalCoOwners < 2 * support.supportingCoOwners ∧
      support.totalShares < 2 * support.supportingShares)

inductive IndivisionTerminationEvent where
  | partition (aroseFromSuccession : Bool)
  | alienation
  | other
  deriving Repr, DecidableEq

def article1037IndivisionEnds : IndivisionTerminationEvent → Bool
  | .partition _ | .alienation => true
  | .other => false

def article1037AdaptSuccessionPartitionRules : IndivisionTerminationEvent → Bool
  | .partition _ => true
  | _ => false

def article1037PartitionActAttributesOwnership : IndivisionTerminationEvent → Bool
  | .partition false => true
  | _ => false

def article1038DividedCoOwnershipEstablished
    (immovableDeclarationDividesOwnershipIntoFractions declarationPublished : Bool) : Bool :=
  immovableDeclarationDividesOwnershipIntoFractions && declarationPublished

def article1039SyndicateConstituted (declarationPublished : Bool) : Bool :=
  declarationPublished

inductive CoOwnershipSyndicateResponsibility where
  | preserveImmovable
  | maintainAndAdministerCommonPortions
  | protectRightsAppurtenantToImmovableOrCoOwnership
  | conductCommonInterestBusiness
  | ensureNecessaryPreservationAndMaintenanceWork
  deriving Repr, DecidableEq

def article1039SyndicateResponsibilities : List CoOwnershipSyndicateResponsibility :=
  [.preserveImmovable, .maintainAndAdministerCommonPortions,
    .protectRightsAppurtenantToImmovableOrCoOwnership, .conductCommonInterestBusiness,
    .ensureNecessaryPreservationAndMaintenanceWork]

def article1040MayEstablishDividedCoOwnership
    (builtByEmphyteutaOrSubjectToSuperficies unexpiredTermExceedsFiftyYearsAtPublication : Bool) :
    Bool :=
  builtByEmphyteutaOrSubjectToSuperficies && unexpiredTermExceedsFiftyYearsAtPublication

inductive ExceptionalDividedCoOwnershipObligationAllocation where
  | coOwnersDividedlyInProportionToRelativeFractionValue
  | syndicate
  deriving Repr, DecidableEq

/-- Applies to the emphyteuta's or superficiary's obligation towards the owner in an article 1040 case. -/
def article1040ObligationAllocation (obligationDivisible : Bool) :
    ExceptionalDividedCoOwnershipObligationAllocation :=
  if obligationDivisible then .coOwnersDividedlyInProportionToRelativeFractionValue
  else .syndicate

structure CoOwnershipFractionValuationFacts where
  relativeToAllFractions : Bool
  privatePortionNatureDestinationDimensionsAndLocationConsidered : Bool
  actualUseConsidered : Bool
  determinedInDeclaration : Bool
  deriving Repr

def CoOwnershipFractionValuationFacts.article1041RequirementsMet
    (facts : CoOwnershipFractionValuationFacts) : Bool :=
  facts.relativeToAllFractions && facts.privatePortionNatureDestinationDimensionsAndLocationConsidered &&
    !facts.actualUseConsidered && facts.determinedInDeclaration

def article1042IsPrivatePortion (ownedBySpecificCoOwner exclusiveUseByThatCoOwner : Bool) : Bool :=
  ownedBySpecificCoOwner && exclusiveUseByThatCoOwner

inductive CoOwnershipCommonPortionUse where
  | common
  | limitedToSomeOrOneCoOwner
  | other
  deriving Repr, DecidableEq

def article1043CommonPortionRulesApply (ownedByAllCoOwners : Bool)
    (portionUse : CoOwnershipCommonPortionUse) : Bool :=
  ownedByAllCoOwners && portionUse != .other

inductive PresumptivelyCommonComponent where
  | groundYardVerandaOrBalconyParkOrGarden
  | accessStairwayElevatorPassageOrHall
  | commonServiceParkingOrStorageArea
  | basementFoundationOrMainWall
  | commonEquipmentOrApparatus
  | pipingOrWiring
  | other
  deriving Repr, DecidableEq

/-- A listed component remains presumptively common when it runs through private portions. -/
def article1044PresumedCommon (component : PresumptivelyCommonComponent) : Bool :=
  component != .other

end QuebecLaw.Property
