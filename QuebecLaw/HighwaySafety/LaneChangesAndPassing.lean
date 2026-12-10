namespace QuebecLaw.HighwaySafety.LaneChangesAndPassing

/-- Section 334.1. Scope of peace officer’s removal authority for interference with detection systems. -/
def removalPower
    (objectOrMaterialWithinStatutoryInterferenceCategory : Prop) : Prop :=
  objectOrMaterialWithinStatutoryInterferenceCategory

/-- Section 335. Required following distance for vehicles and bicycles. -/
def followingDistance
    (distancePrudentAndReasonableGivenSpeedTrafficWeatherAndRoad : Prop) : Prop :=
  distancePrudentAndReasonableGivenSpeedTrafficWeatherAndRoad

/-- Section 336. Convoy spacing on qualifying highways. -/
def convoySpacing
    (postedLimitKmh : Nat)
    (publicHighway movingInConvoy leavesSufficientSafePassingSpace : Prop) : Prop :=
  publicHighway ∧ 70 ≤ postedLimitKmh ∧ movingInConvoy → leavesSufficientSafePassingSpace

/-- Section 338. Broken-line crossing for listed manoeuvres. -/
def brokenLineCrossing
    (brokenLaneMarking passingOrChangingLanes : Prop) : Prop :=
  brokenLaneMarking ∧ passingOrChangingLanes

/-- Section 339. Return to right lane after passing. -/
def returnAfterPassing
    (twoWayRoadway passing intentionSignalled : Prop)
    (returnSafeForPassedVehicle returnsToRightAsSoonAsPossible : Prop) : Prop :=
  twoWayRoadway ∧ passing → intentionSignalled ∧ returnSafeForPassedVehicle ∧ returnsToRightAsSoonAsPossible

/-- Section 340. Prohibition on increasing speed during passing. -/
def accelerationWhilePassed
    (inProgressBeingPassed increasesSpeed : Prop) : Prop :=
  inProgressBeingPassed → ¬ increasesSpeed

/-- Section 341. Statutory passing distances at the 50 km/h split. -/
def reasonablePassingDistance
    (postedLimitKmh distanceCm : Nat) : Prop :=
  if 50 < postedLimitKmh then 150 ≤ distanceCm else 100 ≤ distanceCm

/-- Section 341.1. Duties when an escorted group approaches. -/
def approachingEscortedGroup
    (oncomingEscortedGroup separatedByRaisedPhysicalDevice reducesSpeed : Prop)
    (followsApplicableRoadwaySeparationRule : Prop) : Prop :=
  oncomingEscortedGroup ∧ ¬ separatedByRaisedPhysicalDevice → reducesSpeed ∧ followsApplicableRoadwaySeparationRule

/-- Section 342. Prohibition on successive zigzag passes. -/
def zigzagPassingProhibition
    (oneWayRoadwayWithAtLeastTwoLanes successiveZigzagPassing : Prop) : Prop :=
  oneWayRoadwayWithAtLeastTwoLanes ∧ successiveZigzagPassing

/-- Section 344. Exception for crossing a section 326.1 marking. -/
def crossingSpecifiedMarking
    (safeManoeuvre qualifyingPassingOrReturnOrMeetingPedestrian : Prop) : Prop :=
  safeManoeuvre ∧ qualifyingPassingOrReturnOrMeetingPedestrian

/-- Section 345. Prohibition on using oncoming lane at specified locations. -/
def opposingLanePassingBar
    (usesOpposingLaneForPass atOrNearCrestOrOnCurveWithInsufficientVisibility atOrNearListedCrossingTunnelOrIntersection : Prop) : Prop :=
  usesOpposingLaneForPass ∧ (atOrNearCrestOrOnCurveWithInsufficientVisibility ∨ atOrNearListedCrossingTunnelOrIntersection)

/-- Section 346. Exceptions to right-side passing prohibition. -/
def rightPassingException
    (vehicleTurningLeftOrAboutTo vehicleMovingToLimitedAccessExit leftLaneSnowRemovalOrMaintenanceOnQualifyingOneWayRoad : Prop) : Prop :=
  vehicleTurningLeftOrAboutTo ∨ vehicleMovingToLimitedAccessExit ∨ leftLaneSnowRemovalOrMaintenanceOnQualifyingOneWayRoad

/-- Section 347. Passing must stay on roadway. -/
def remainOnRoadwayWhilePassing
    (passing remainsOnRoadway : Prop) : Prop :=
  passing → remainsOnRoadway

/-- Section 348. General visibility and passing constraints. -/
def generalPassingBar
    (trailingDriverSignalledOrBegunPass insufficientVisibilityForSafeEntry twoWayRoadWithInsufficientClearDistance : Prop) : Prop :=
  trailingDriverSignalledOrBegunPass ∨ insufficientVisibilityForSafeEntry ∨ twoWayRoadWithInsufficientClearDistance

/-- Section 349. Yield to pedestrians and cyclists when turning. -/
def intersectionTurningYield
    (turningAtIntersection pedestriansOrCyclistsCrossingRoadwayToBeEntered yields : Prop) : Prop :=
  turningAtIntersection ∧ pedestriansOrCyclistsCrossingRoadwayToBeEntered → yields

/-- Section 350. Yield to oncoming vehicle posing hazard. -/
def leftTurnOncomingYield
    (aboutToTurnLeft oncomingVehicleTooCloseForSafeTurn yields : Prop) : Prop :=
  aboutToTurnLeft ∧ oncomingVehicleTooCloseForSafeTurn → yields

/-- Section 351. Right turn position and path. -/
def intersectionRightTurn
    (signalledAndSafe approachesExtremeRightOrDesignatedSpace turnsSharpWithoutEncroachment : Prop) : Prop :=
  signalledAndSafe ∧ approachesExtremeRightOrDesignatedSpace ∧ turnsSharpWithoutEncroachment

/-- Section 352. Left turn from two-way to two-way roadway. -/
def twoWayToTwoWayTurn
    (signalledAndSafe centrelineApproachAndStraightToNearSide turnsWhenClear : Prop)
    (entersRightOfDestination : Prop) : Prop :=
  signalledAndSafe ∧ centrelineApproachAndStraightToNearSide ∧ turnsWhenClear ∧ entersRightOfDestination

/-- Section 353. Left turn between multilane two-way roadways. -/
def multilaneTwoWayToTwoWayTurn
    (signalledAndSafe centrelineApproachAndStraightToNearSide turnsWhenClear : Prop)
    (entersRightNearCentreline : Prop) : Prop :=
  signalledAndSafe ∧ centrelineApproachAndStraightToNearSide ∧ turnsWhenClear ∧ entersRightNearCentreline

/-- Section 354. Left turn from two-way to one-way roadway. -/
def twoWayToOneWayTurn
    (signalledAndSafe centrelineApproachAndStraightToNearSide turnsWhenClear : Prop)
    (entersLeftOfDestination : Prop) : Prop :=
  signalledAndSafe ∧ centrelineApproachAndStraightToNearSide ∧ turnsWhenClear ∧ entersLeftOfDestination

/-- Section 355. Left turn between one-way roadways. -/
def oneWayToOneWayTurn
    (signalledAndSafe approachesExtremeLeftAndNearSide turnsWhenClear : Prop)
    (entersLeftOfDestination : Prop) : Prop :=
  signalledAndSafe ∧ approachesExtremeLeftAndNearSide ∧ turnsWhenClear ∧ entersLeftOfDestination

/-- Section 356. Left turn starting from multilane one-way roadway. -/
def multilaneOneWayApproach
    (signalledAndSafe movesToExtremeLeftOrDesignatedSpace : Prop) : Prop :=
  signalledAndSafe ∧ movesToExtremeLeftOrDesignatedSpace

/-- Section 357. Left turn from one-way onto two-way roadway. -/
def oneWayToTwoWayTurn
    (signalledAndSafe extremeLeftApproachAndStraightToNearSide turnsWhenClear : Prop)
    (entersRightOfDestination : Prop) : Prop :=
  signalledAndSafe ∧ extremeLeftApproachAndStraightToNearSide ∧ turnsWhenClear ∧ entersRightOfDestination

/-- Section 358. Left turn from one-way onto multilane two-way roadway. -/
def oneWayToMultilaneTwoWayTurn
    (signalledAndSafe extremeLeftApproachAndStraightToNearSide turnsWhenClear : Prop)
    (entersRightNearCentreline : Prop) : Prop :=
  signalledAndSafe ∧ extremeLeftApproachAndStraightToNearSide ∧ turnsWhenClear ∧ entersRightNearCentreline

/-- Section 358.1. Roundabout entry and direction duties. -/
def roundaboutMovement
    (slowsBeforeEntry yieldsToUsersAlreadyInside movesCounterclockwiseInside : Prop) : Prop :=
  slowsBeforeEntry ∧ yieldsToUsersAlreadyInside ∧ movesCounterclockwiseInside

end QuebecLaw.HighwaySafety.LaneChangesAndPassing
