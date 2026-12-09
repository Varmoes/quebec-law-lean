namespace QuebecLaw.Property

def article986TreeRemovalMayBeRequired
    (claimantOwnsAgriculturalLand treeAlongBoundary seriousHarmToOperations
      inOrchardOrSugarBush preservedForEmbellishment : Bool) (distanceCm : Nat) : Bool :=
  claimantOwnsAgriculturalLand && treeAlongBoundary && decide (distanceCm ≤ 500) &&
    seriousHarmToOperations && !inOrchardOrSugarBush && !preservedForEmbellishment

inductive NeighbourAccessNotice where
  | verbal
  | written

inductive NeighbourWorkPurpose where
  | construction
  | works
  | plantation

def article987AccessRequired (_notice : NeighbourAccessNotice) (_purpose : NeighbourWorkPurpose)
    (noticeReceived necessaryToMakeOrMaintainOnNeighbouringLand : Bool) : Bool :=
  noticeReceived && necessaryToMakeOrMaintainOnNeighbouringLand

def article988ReparationAvailable (accessRequired injuryFromAccessAlone : Bool) : Bool :=
  accessRequired && injuryFromAccessAlone

def article988RestorationOwed (accessRequired : Bool) : Bool :=
  accessRequired

def article989MustAllowSearchAndRemoval
    (arrivedOnOthersLandByNaturalOrSuperiorForce landownerImmediatelySearchedAndReturned : Bool) :
    Bool :=
  arrivedOnOthersLandByNaturalOrSuperiorForce && !landownerImmediatelySearchedAndReturned

def article989OwnershipContinues
    (arrivedOnOthersLandByNaturalOrSuperiorForce ownerAbandonedSearch : Bool) : Bool :=
  arrivedOnOthersLandByNaturalOrSuperiorForce && !ownerAbandonedSearch

def article989LandownerAcquires
    (arrivedOnOthersLandByNaturalOrSuperiorForce ownerAbandonedSearch
      landownerCompelsRemovalAndRestoration : Bool) : Bool :=
  arrivedOnOthersLandByNaturalOrSuperiorForce && ownerAbandonedSearch &&
    !landownerCompelsRemovalAndRestoration

inductive EndangeredNeighbouringLand where
  | adjoiningLand
  | publicRoad

def article990PreventiveWorkRequired (_potentialDestination : EndangeredNeighbouringLand)
    (constructionOrWorksOnOwnersLand threatensToFallOntoDestination
      repairOrDemolitionNecessaryToPreventFall : Bool) : Bool :=
  constructionOrWorksOnOwnersLand && threatensToFallOntoDestination &&
    repairOrDemolitionNecessaryToPreventFall

def article991WorksProhibitedByNeighbourImpact (_purpose : NeighbourWorkPurpose)
    (ownerUndertakesOnOwnLand disturbsNeighbouringLand underminesNeighbouringImprovements : Bool) :
    Bool :=
  ownerUndertakesOnOwnLand && (disturbsNeighbouringLand || underminesNeighbouringImprovements)

inductive OrdinaryEncroachmentElection where
  | acquireParcelAndPayItsValue
  | compensateTemporaryLossOfUse

inductive AggravatedEncroachmentElection where
  | acquireImmovableAndPayItsValue
  | removeConstructionsAndRestore

/-- Evaluate the election made by the owner of the encroached land. -/
def article992GoodFaithElectionAvailable (_election : OrdinaryEncroachmentElection)
    (builtOnOthersParcelBeyondOwnLimits builderActedInGoodFaith : Bool) : Bool :=
  builtOnOthersParcelBeyondOwnLimits && builderActedInGoodFaith

def article992AggravatedElectionAvailable (_election : AggravatedEncroachmentElection)
    (builtOnOthersParcelBeyondOwnLimits considerable seriousInjury badFaith : Bool) : Bool :=
  builtOnOthersParcelBeyondOwnLimits && (considerable || seriousInjury || badFaith)

inductive ViewException where
  | publicThoroughfare
  | publicPark
  | solidDoor
  | doorWithTranslucentGlass

def article993DirectViewBarred (directViewOnNeighbouringLand : Bool)
    (exception : Option ViewException) (distanceCm : Nat) : Bool :=
  directViewOnNeighbouringLand && exception.isNone && decide (distanceCm < 150)

inductive OpeningGeometry where
  | wallOpening (distanceFromExteriorWallFacingPerpendicularCm : Nat)
  | projectingWindow (distanceFromExteriorLineCm : Nat)

def article994RelevantDistanceCm : OpeningGeometry → Nat
  | .wallOpening distance | .projectingWindow distance => distance

def article995FixedTranslucentLightPermitted (fixedAndTranslucent commonWall : Bool) : Bool :=
  fixedAndTranslucent && !commonWall

def article996CommonWallOpeningBarred (coownerMakingOpening otherCoownerConsents : Bool) : Bool :=
  coownerMakingOpening && !otherCoownerConsents

inductive PublicRoadAccess where
  | absent
  | inadequate
  | difficult
  | impassable
  | adequate

def article997AccessDeficient : PublicRoadAccess → Bool
  | .adequate => false
  | .absent | .inadequate | .difficult | .impassable => true

def article997NecessaryPassageMayBeClaimed (access : PublicRoadAccess)
    (claimantOwnsLandEnclosedByOthers allNeighboursRefusedServitudeOrOtherAccess
      passageNecessaryForUseAndExploitation : Bool) : Bool :=
  article997AccessDeficient access && claimantOwnsLandEnclosedByOthers &&
    allNeighboursRefusedServitudeOrOtherAccess && passageNecessaryForUseAndExploitation

def article997ProportionalIndemnityOwed (ownerClaimsUnderArticle997 : Bool) : Bool :=
  ownerClaimsUnderArticle997

def article998PreferredPassageLand
    (mostNaturalOutletTakingIntoAccountSiteBenefitAndInconvenience : Bool) : Bool :=
  mostNaturalOutletTakingIntoAccountSiteBenefitAndInconvenience

inductive EnclosureFromDivision where
  | partition
  | will
  | contract

inductive DivisionPassageTarget where
  | copartitioner
  | heir
  | contractingParty
  | otherNeighbour

def article999TargetQualifies : EnclosureFromDivision → DivisionPassageTarget → Bool
  | .partition, .copartitioner | .will, .heir | .contract, .contractingParty => true
  | _, _ => false

def article999PassageWithoutIndemnity (qualifyingClaimFromEnclosureByDivision : Bool) : Bool :=
  qualifyingClaimFromEnclosureByDivision

def article1000RequiredWorksPerformance
    (beneficiaryBuiltNecessaryWorks beneficiaryMaintainedNecessaryWorks
      conditionsCauseLeastPossibleDamage : Bool) : Bool :=
  beneficiaryBuiltNecessaryWorks && beneficiaryMaintainedNecessaryWorks &&
    conditionsCauseLeastPossibleDamage

end QuebecLaw.Property
