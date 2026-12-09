namespace QuebecLaw.Obligations

structure Article2557NeutralityFacts where
  expressNeutralityWarranty : Bool
  propertyIsShip : Bool
  neutralWhenRiskBegan : Bool
  failedToPreserveNeutralityWithinInsuredsControl : Bool
  failedToCarryRequiredPapersWithinInsuredsControl : Bool
  falsifiedOrSuppressedPapersWithinInsuredsControl : Bool
  usedSimulatedPapersWithinInsuredsControl : Bool
  deriving Repr

def Article2557NeutralityFacts.neutralCharacterWarrantyBreached
    (facts : Article2557NeutralityFacts) : Bool :=
  facts.expressNeutralityWarranty &&
    (!facts.neutralWhenRiskBegan || facts.failedToPreserveNeutralityWithinInsuredsControl)

def Article2557NeutralityFacts.shipPapersWarrantyBreached (facts : Article2557NeutralityFacts) :
    Bool :=
  facts.expressNeutralityWarranty && facts.propertyIsShip &&
    (facts.failedToCarryRequiredPapersWithinInsuredsControl ||
      facts.falsifiedOrSuppressedPapersWithinInsuredsControl ||
      facts.usedSimulatedPapersWithinInsuredsControl)

def Article2557NeutralityFacts.insurerMaySeekAnnulmentForPapersBreach
    (facts : Article2557NeutralityFacts) (lossResultedFromPapersBreach : Bool) : Bool :=
  facts.shipPapersWarrantyBreached && lossResultedFromPapersBreach

/-- Neither the ship's nationality nor its continuation is warranted by implication. -/
def article2558ImpliedNationalityWarranty : Bool :=
  false

/-- The warranty of good condition or safety on a specified day may be met at any time that day. -/
def article2559DayWarrantySatisfied (propertyWellOrSafeAtSomeTimeThatDay : Bool) : Bool :=
  propertyWellOrSafeAtSomeTimeThatDay

structure Article2560VoyageSeaworthinessFacts where
  seaworthyForAdventureAtVoyageCommencement : Bool
  riskAttachedWhileShipInPort : Bool
  fitForOrdinaryPortPerilsWhenRiskAttached : Bool
  seaworthyAtStartOfEveryStageRequiringDifferentOrFurtherPreparation : Bool
  deriving Repr

/-- The stage condition is satisfied when no voyage stage requires different or further preparation. -/
def Article2560VoyageSeaworthinessFacts.satisfiesWarranties
    (facts : Article2560VoyageSeaworthinessFacts) : Bool :=
  facts.seaworthyForAdventureAtVoyageCommencement &&
    (!facts.riskAttachedWhileShipInPort || facts.fitForOrdinaryPortPerilsWhenRiskAttached) &&
    facts.seaworthyAtStartOfEveryStageRequiringDifferentOrFurtherPreparation

def article2561TimeContractImpliedSeaworthinessWarranty : Bool :=
  false

/-- An attributable loss is outside liability if the insured knew the ship went to sea unseaworthy. -/
def article2561TimeContractExcludesLoss (sentToSeaUnseaworthy insuredKnewWhenShipWentToSea
    lossAttributableToUnseaworthiness : Bool) : Bool :=
  sentToSeaUnseaworthy && insuredKnewWhenShipWentToSea && lossAttributableToUnseaworthiness

def article2562DeemedSeaworthy (fitInAllRespectsForOrdinarySeaPerilsOfInsuredAdventure : Bool) :
    Bool :=
  fitInAllRespectsForOrdinarySeaPerilsOfInsuredAdventure

def article2563ImpliedMovablePropertySeaworthinessWarranty : Bool :=
  false

/-- For voyage insurance on goods or movables, the ship must meet these conditions when the voyage starts. -/
def article2563ShipWarrantySatisfied (shipSeaworthyAtVoyageStart
    shipFitToCarryPropertyToContemplatedDestination : Bool) : Bool :=
  shipSeaworthyAtVoyageStart && shipFitToCarryPropertyToContemplatedDestination

def article2564ImpliedLawfulnessWarrantySatisfied (adventureNotUnlawful
    unlawfulConductWithinInsuredsControl : Bool) : Bool :=
  adventureNotUnlawful && !unlawfulConductWithinInsuredsControl

/-- Applies to a voyage contract. The insured may prove the insurer's previous knowledge of the cause. -/
def article2565MaySeekAnnulmentForDelayedStart (shipAwayFromSpecifiedDeparturePlaceAtFormation
    adventureDidNotCommenceWithinReasonableTime
    insuredProvedDelayDueToCircumstancesInsurerKnewBeforeFormation : Bool) : Bool :=
  shipAwayFromSpecifiedDeparturePlaceAtFormation && adventureDidNotCommenceWithinReasonableTime &&
    !insuredProvedDelayDueToCircumstancesInsurerKnewBeforeFormation

/-- This tests the departure and intended destination rule for a ship that has sailed. -/
def article2566RiskExcludedAtDeparture (sailedFromDifferentPlace sailedInitiallyForDifferentDestination :
    Bool) : Bool :=
  sailedFromDifferentPlace || sailedInitiallyForDifferentDestination

/--
A manifested voluntary decision to change the specified destination after risk
commencement fixes the discharge time, even without a subsequent course change.
-/
def article2567ChangeOfVoyageDischargeTime {Time : Type} (manifestationTime : Option Time)
    (afterRiskCommencement decisionVoluntary intendedDestinationDiffersFromContract : Bool) :
    Option Time :=
  if afterRiskCommencement && decisionVoluntary && intendedDestinationDiffersFromContract then
    manifestationTime
  else none

inductive Article2568Course where
  | specifiedInContract (actuallyDepartedFromCourse : Bool)
  | customaryWhenNoCourseSpecified (actuallyDepartedFromCourse : Bool)
  deriving Repr, DecidableEq

def Article2568Course.deviationOccurred (course : Article2568Course) : Bool :=
  match course with
  | .specifiedInContract departed | .customaryWhenNoCourseSpecified departed => departed

/-- An actual unexcused departure fixes discharge even if the ship later regains her course. -/
def article2568DeviationDischargeTime {Time : Type} (course : Article2568Course)
    (deviationTime : Option Time) (lawfulExcuse : Bool) : Option Time :=
  if course.deviationOccurred && !lawfulExcuse then deviationTime else none

/-- The ship may omit named places, but must follow contract order for those visited unless excused. -/
def article2569NamedStopsDeviation (visitedNamedStopsOutOfContractOrder
    contraryUsage lawfulExcuse : Bool) : Bool :=
  visitedNamedStopsOutOfContractOrder && !contraryUsage && !lawfulExcuse

/-- For unnamed discharge places within an area, the rule concerns geographical order of visits. -/
def article2570UnnamedStopsDeviation (visitedStopsOutOfGeographicalOrder
    contraryUsage lawfulExcuse : Bool) : Bool :=
  visitedStopsOutOfGeographicalOrder && !contraryUsage && !lawfulExcuse

def article2571DelayDischargeTime {Time : Type} (voyageContract : Bool)
    (lackOfDispatchManifestAt : Option Time) (lawfulExcuse : Bool) : Option Time :=
  if voyageContract && !lawfulExcuse then lackOfDispatchManifestAt else none

inductive Article2572DeviationOrDelayGround where
  | contractAuthorization
  | necessaryToComplyWithExpressOrImpliedWarranty
  | causedByCircumstanceBeyondMasterAndEmployersControl
  | necessaryForSafetyOfInsuredProperty
  | savingHumanLife
  | aidingDistressedShipWithPossibleDangerToHumanLife
  | necessaryToObtainMedicalOrSurgicalAidForPersonOnBoard
  | causedByBarratry (barratryInsured : Bool)
  | other
  deriving Repr, DecidableEq

def Article2572DeviationOrDelayGround.excusesDeviationOrDelay
    (ground : Article2572DeviationOrDelayGround) : Bool :=
  match ground with
  | .causedByBarratry insured => insured
  | .other => false
  | _ => true

/-- After the excuse ceases the ship must both regain its course and proceed with dispatch. -/
def article2573CompliesWithResumptionDuty (excusingCauseCeased resumedCourseWithReasonableDispatch
    proceededWithReasonableDispatch : Bool) : Bool :=
  !excusingCauseCeased || (resumedCourseWithReasonableDispatch && proceededWithReasonableDispatch)

/-- Justification for onward shipment is assessed apart from special affreightment terms. -/
def article2574InsurerLiabilityContinues (insuredPerilInterruptedVoyageAtIntermediatePlace
    circumstancesOtherwiseJustifyOnwardReshipmentOrTranshipment : Bool) : Bool :=
  insuredPerilInterruptedVoyageAtIntermediatePlace &&
    circumstancesOtherwiseJustifyOnwardReshipmentOrTranshipment

end QuebecLaw.Obligations
