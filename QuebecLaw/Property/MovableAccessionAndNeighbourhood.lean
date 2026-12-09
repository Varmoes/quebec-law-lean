namespace QuebecLaw.Property

/-- Article 971. Contributions may consist of original property value or work. -/
def mostContributingOwnerAcquiresCombinedMovable
    (severalOwners movablesIntermingledOrUnited separationWouldDeteriorate
      separationWouldRequireExcessiveLabourAndCost uniquelyContributedMost : Bool) : Bool :=
  severalOwners && movablesIntermingledOrUnited &&
    (separationWouldDeteriorate || separationWouldRequireExcessiveLabourAndCost) &&
    uniquelyContributedMost

/-- Article 972. Compare amounts in the same value unit. -/
def workerAcquiresProcessedMovable
    (workedOrProcessed materialBelongedToAnother : Bool) (workValue materialValue : Nat) : Bool :=
  workedOrProcessed && materialBelongedToAnother && decide (materialValue < workValue)

def newMovableOwnerOwesValueToSupplier
    (ownsNewMovable anotherSuppliedMaterialOrLabour : Bool) : Bool :=
  ownsNewMovable && anotherSuppliedMaterialOrLabour

/-- Article 973. Inability to identify a largest contributor is an input about the evidence. -/
def participantsCoownNewMovableInIndivision
    (movableAccessionCase largestContributorCannotBeDetermined : Bool) : Bool :=
  movableAccessionCase && largestContributorCannotBeDetermined

/-- Article 974. -/
def personMayRetainNewMovableUntilPaid
    (requiredToReturnNewMovable ownerStillOwesIndemnity : Bool) : Bool :=
  requiredToReturnNewMovable && ownerStillOwesIndemnity

/-- Article 975. -/
def equitablePrinciplesGovernMovableAccession (movableAccessionCircumstancesUnprovidedFor : Bool) :
    Bool :=
  movableAccessionCircumstancesUnprovidedFor

/-- Article 976. The tolerance assessment accounts for nature or location of land or local usage. -/
def neighbourMustTolerateAnnoyance
    (neighbours normalAnnoyance doesNotExceedApplicableTolerance : Bool) : Bool :=
  neighbours && normalAnnoyance && doesNotExceedApplicableTolerance

inductive LandBoundaryEvidence where
  | title
  | cadastralPlan
  | demarcation
  | otherUsefulIndicationOrDocument

/-- Article 977. This classifies sources without prescribing evidentiary weight. -/
def landBoundaryEvidenceMayBeUsed (kind : LandBoundaryEvidence) (additionalEvidenceNeeded : Bool) :
    Bool :=
  match kind with
  | .otherUsefulIndicationOrDocument => additionalEvidenceNeeded
  | _ => true

inductive BoundaryMarkingPurpose where
  | establishMarkers
  | restoreDisplacedOrMissingMarkers
  | verifyAncientMarkers
  | rectifyDividingLine

/-- Article 978. Absent agreement, a proper prior demand must cover consent and surveyor choice. -/
def ownerMayCompelBoundaryDetermination
    (_purpose : BoundaryMarkingPurpose)
    (ownersOfContiguousLands agreementReached properPriorDemandServed : Bool) : Bool :=
  ownersOfContiguousLands && (agreementReached || properPriorDemandServed)

def boundaryMarkingMinutesMustBeRegistered : Bool := true
def boundaryDeterminationReportMayAccompanyMinutes : Bool := true

/-- Article 979. -/
def lowerLandMustReceiveWaterAndMayNotObstructFlow
    (waterNaturallyFlowsFromHigherLand : Bool) : Bool :=
  waterNaturallyFlowsFromHigherLand

def upperLandWorksProhibitedForAggravation (worksAggravateLowerLandsCondition : Bool) : Bool :=
  worksAggravateLowerLandsCondition

def upperLandAggravationNotPresumed
    (facilitatesNaturalRunoff agriculturalLand drainageWork : Bool) : Bool :=
  facilitatesNaturalRunoff || (agriculturalLand && drainageWork)

/-- Article 980. -/
def ownerMayUseAndDisposeOfSpring (springOnOwnersLand : Bool) : Bool :=
  springOnOwnersLand

def ownerMayUseEntirelyOnSiteLakeOrPond
    (lakeOrPondEntirelyOnOwnersLand forOwnersNeeds waterQualityPreserved : Bool) : Bool :=
  lakeOrPondEntirelyOnOwnersLand && forOwnersNeeds && waterQualityPreserved

structure RiparianWaterUse where
  riparianOwner : Bool
  coveredWaterBodyBordersOrCrossesLand : Bool
  forOwnersNeeds : Bool
  directedIntoRegularCourseAtExit : Bool
  qualityNotSubstantiallyChanged : Bool
  quantityNotSubstantiallyChanged : Bool
  otherPersonsWithSameRightsNotPrevented : Bool

/-- Article 981. The covered class includes a lake, headwaters and other watercourses. -/
def RiparianWaterUse.meetsArticle981 (facts : RiparianWaterUse) : Bool :=
  facts.riparianOwner && facts.coveredWaterBodyBordersOrCrossesLand && facts.forOwnersNeeds &&
    facts.directedIntoRegularCourseAtExit && facts.qualityNotSubstantiallyChanged &&
    facts.quantityNotSubstantiallyChanged && facts.otherPersonsWithSameRightsNotPrevented

/-- Article 982. Use rights and general interest are determinations supplied to the model. -/
def waterUserMayRequireDestructionOrModification
    (rightToUseCoveredWater worksPolluteOrDeplete contraryToGeneralInterest : Bool) : Bool :=
  rightToUseCoveredWater && worksPolluteOrDeplete && !contraryToGeneralInterest

/-- Article 983. -/
def roofPrecipitationFallsOnOwnersLand
    (water snow ice : Bool) : Bool :=
  water && snow && ice

/-- Article 984. -/
def fallenFruitBelongsToTreeOwner (fruitFellOntoNeighbouringLand : Bool) : Bool :=
  fruitFellOntoNeighbouringLand

/-- Article 985. -/
def ownerMayRequestCuttingOfBranchesOrRoots
    (extendFromNeighbouringLand seriouslyObstructUse : Bool) : Bool :=
  extendFromNeighbouringLand && seriouslyObstructUse

def ownerMayCompelCuttingOfBranchesOrRoots
    (extendFromNeighbouringLand seriouslyObstructUse neighbourRefusedRequest : Bool) : Bool :=
  ownerMayRequestCuttingOfBranchesOrRoots extendFromNeighbouringLand seriouslyObstructUse &&
    neighbourRefusedRequest

def ownerMayCompelFellingOrRightingOfTree
    (treeOnNeighbouringLand threatensToFallOnOwnersLand : Bool) : Bool :=
  treeOnNeighbouringLand && threatensToFallOnOwnersLand

end QuebecLaw.Property
