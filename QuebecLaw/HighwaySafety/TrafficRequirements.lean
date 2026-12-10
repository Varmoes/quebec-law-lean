/-! Partial Highway Safety Code traffic requirements. -/
namespace QuebecLaw.HighwaySafety.TrafficRequirements

/-- Section 443.3. No suspension under this provision without a qualifying prior conviction. -/
def deviceSuspensionDays (priorConvictionsWithinTwoYears : Nat) : Nat :=
  if priorConvictionsWithinTwoYears = 0 then 0
  else if priorConvictionsWithinTwoYears = 1 then 3
  else if priorConvictionsWithinTwoYears = 2 then 7
  else 30

inductive DeviceSuspensionTarget where
  | licenceIssuedUnderSection61 | rightToObtainLicenceUnderSection61
  deriving DecidableEq

def deviceSuspensionTarget (holderHasSection61Licence : Bool) : DeviceSuspensionTarget :=
  if holderHasSection61Licence then .licenceIssuedUnderSection61
  else .rightToObtainLicenceUnderSection61

inductive DeviceSuspensionRule where
  | section20261 | section20267 | section2027 | section20911Paragraph2 | section20912
  deriving DecidableEq

inductive DeviceDivisionLocation where
  | publicHighway | naturalResourcesRoad | privateRoadWithPublicVehicleTraffic
  | shoppingCentreOrOtherPublicAccessLand | other
  deriving DecidableEq

inductive PedestrianSignal where
  | steadyWhiteWalker | steadyOrangeHand | flashing | flashingWithCountdown
  deriving DecidableEq

def pedestrianMustProceedQuickly (signal : PedestrianSignal) (alreadyCrossing : Prop) : Prop :=
  alreadyCrossing ∧ (signal = .flashing ∨ signal = .flashingWithCountdown)

def schoolBusPassingAfterStopAllowed (redLightsOff stopSignalRetracted confirmedSafe : Prop) :
    Prop := redLightsOff ∧ stopSignalRetracted ∧ confirmedSafe

/-- Section 462 permits aggregation on the statutory basis for the axle category. -/
def axleLoadFromMeasurements (wheelMasses : List Nat) : Nat := wheelMasses.sum

def totalLoadedMassFromAxleLoads (axleLoads : List Nat) : Nat := axleLoads.sum

def combinationVehicleCount (observedCount : Nat)
    (includesDetachableAxleSupportingSemiTrailer : Bool) : Nat :=
  if includesDetachableAxleSupportingSemiTrailer then observedCount - 1 else observedCount

inductive OutsizedPermitGround where
  | construction | addedEquipment | roadTrain | indivisibleLoad | other
  deriving DecidableEq

def ordinaryOutsizedPermitMayBeIssued (ground : OutsizedPermitGround)
    (regulatoryConditionsAndFormalitiesMet dutiesAndFeesPaid : Prop) : Prop :=
  ground ≠ .other ∧ regulatoryConditionsAndFormalitiesMet ∧ dutiesAndFeesPaid

/-- Section 463 confines this delegation to the powers in its second paragraph. -/
def ordinaryOutsizedPermitDelegationCompliant
    (powerUnderSecondParagraph ministerDesignatedPersonOrBody : Prop) : Prop :=
  powerUnderSecondParagraph ∧ ministerDesignatedPersonOrBody

def exceptionalOutsizedPermitMayBeIssued (ordinaryConditionsNotMet exceptionalCircumstances
    ministerIssuesUnderSection633 ministerialConditionsAndDutiesMet : Prop) : Prop :=
  ordinaryConditionsNotMet ∧ exceptionalCircumstances ∧ ministerIssuesUnderSection633 ∧
    ministerialConditionsAndDutiesMet


/-- Section 443.3. Immediate suspension periods of three, seven or thirty days for respectively one, two or more prior qualifying convictions within two years. -/
def deviceViolationSuspensionRequired
    (currentSection4431Violation : Prop) (priorConvictionsWithinTwoYears days : Nat) : Prop :=
  currentSection4431Violation ∧ 1 ≤ priorConvictionsWithinTwoYears ∧ days = deviceSuspensionDays priorConvictionsWithinTwoYears

/-- Section 443.4. Judicial lifting of thirty-day suspension upon establishing no contravention. -/
def courtMayLiftDeviceViolationSuspension
    (days : Nat) (suspensionUnderSection4433 courtOfQuebecCivilPractice provedNoSection4431Contravention : Prop) : Prop :=
  days = 30 ∧ suspensionUnderSection4433 ∧ courtOfQuebecCivilPractice ∧ provedNoSection4431Contravention

/-- Section 443.5. Five specified provisions incorporated with adaptations. -/
def incorporatedDeviceSuspensionRuleApplies
    (_ : DeviceSuspensionRule) (suspendedUnder4433 : Prop) : Prop :=
  suspendedUnder4433

/-- Section 443.6. Public highways, natural-resources roads, public-access private roads and public-access land. -/
def deviceDivisionLocationCovered
    (location : DeviceDivisionLocation) : Prop :=
  location ≠ .other

/-- Section 443.7. Device sections exclude lawfully parked driver and cyclist stopped without impeding traffic. -/
def deviceRuleExclusionApplies
    (driverLawfullyParked cyclistStoppedAtRoadEdgeOrShoulderWithoutObstruction : Prop) : Prop :=
  driverLawfullyParked ∨ cyclistStoppedAtRoadEdgeOrShoulderWithoutObstruction

/-- Section 444. White walk signal permits crossing. Flashing countdown allows starting only when crossing can finish in time. Separate rule for crossing already underway. -/
def pedestrianSignalCrossingMayBegin
    (signal : PedestrianSignal) (canFinishBeforeSteadyHand : Prop) : Prop :=
  signal = .steadyWhiteWalker ∨ (signal = .flashingWithCountdown ∧ canFinishBeforeSteadyHand)

/-- Section 445. Where pedestrian signals absent, pedestrians obey traffic lights. -/
def pedestrianTrafficSignalDutyApplies
    (noPedestrianSignals : Prop) : Prop :=
  noPedestrianSignals

/-- Section 446. Ascertain safety before entering unsignalized crosswalk. -/
def unsignalizedCrosswalkCompliant
    (unsignalizedCrosswalk safetyAscertainedBeforeEntering : Prop) : Prop :=
  unsignalizedCrosswalk → safetyAscertainedBeforeEntering

/-- Section 447. Yield to vehicles and cyclists where no clear nearby crossing or intersection. -/
def pedestrianYieldDutyApplies
    (crossingPublicHighway noMarkedIntersectionOrCrosswalkNearby : Prop) : Prop :=
  crossingPublicHighway ∧ noMarkedIntersectionOrCrosswalkNearby

/-- Section 448. No standing on roadway to solicit rides or deal with occupants. -/
def roadwaySolicitationProhibited
    (standingOnRoadway solicitsRideOrDealsWithOccupant : Prop) : Prop :=
  standingOnRoadway ∧ solicitsRideOrDealsWithOccupant

/-- Section 449. No soliciting rides where passing is prohibited. -/
def rideSolicitationProhibited
    (solicitsRide passingProhibitedAtLocation : Prop) : Prop :=
  solicitsRide ∧ passingProhibitedAtLocation

/-- Section 450. Use nearby intersection or crosswalk to cross public highway. -/
def crossingLocationCompliant
    (crossingPublicHighway nearbyIntersectionOrCrosswalk usesSuchPlace : Prop) : Prop :=
  (crossingPublicHighway ∧ nearbyIntersectionOrCrosswalk) → usesSuchPlace

/-- Section 451. Perpendicular crossing unless diagonal crossing authorized by officer, school guard or signal. -/
def crossingDirectionCompliant
    (perpendicular diagonal authorizedByOfficerGuardOrSign : Prop) : Prop :=
  perpendicular ∨ (diagonal ∧ authorizedByOfficerGuardOrSign)

/-- Section 452. Use sidewalk, or safely walk along it at roadway edge when impossible. -/
def sidewalkRuleCompliant
    (sidewalkBordersRoad usesSidewalk impossibleToUse walksSafelyAtRoadEdge : Prop) : Prop :=
  sidewalkBordersRoad → usesSidewalk ∨ (impossibleToUse ∧ walksSafelyAtRoadEdge)

/-- Section 453. Safe roadway edge or shoulder facing traffic, with specified same-direction exceptions. -/
def walkingWithoutSidewalkCompliant
    (atEdgeOrShoulder safe oppositeTraffic sameDirectionBecauseFewerCrossingsOrLightingOrWiderShoulder : Prop) : Prop :=
  atEdgeOrShoulder ∧ safe ∧ (oppositeTraffic ∨ sameDirectionBecauseFewerCrossingsOrLightingOrWiderShoulder)

/-- Section 453.1. Walking limited-access highway or ramps barred except necessity, with separate signalized intersection crossing permission. -/
def limitedAccessPedestrianMovementAllowed
    (necessity crossingAtIntersectionWithTrafficLights : Prop) : Prop :=
  necessity ∨ crossingAtIntersectionWithTrafficLights

/-- Section 453.2. Bars crossing traffic circle roadway or walking on central island. -/
def trafficCirclePedestrianMovementProhibited
    (crossesTrafficCircleRoadway walksOnCentralIsland : Prop) : Prop :=
  crossesTrafficCircleRoadway ∨ walksOnCentralIsland

/-- Section 454. School transport scope and Commission-permitted exception for other bus types. -/
def schoolTransportDivisionApplies
    (transportingSchoolchildren qualifyingCommissionPermit otherBusTypePermitted : Prop) : Prop :=
  transportingSchoolchildren ∧ ¬ (qualifyingCommissionPermit ∧ otherBusTypePermitted)

/-- Section 455. All riders seated before and throughout travel. -/
def schoolBusSeatingCompliant
    (everyoneSeatedBeforeMotion everyoneRemainsSeatedDuringTrip : Prop) : Prop :=
  everyoneSeatedBeforeMotion ∧ everyoneRemainsSeatedDuringTrip

/-- Section 456. Loading or unloading signals until persons safe, except exclusively wheelchair school transport. -/
def loadingSignalDutyCompliant
    (loadingOrUnloading exclusivelyWheelchairSchoolTransport redLightsAndStopSignalUntilSafe : Prop) : Prop :=
  (loadingOrUnloading ∧ ¬ exclusivelyWheelchairSchoolTransport) → redLightsAndStopSignalUntilSafe

/-- Section 457. Following school bus in line activates both signals on preceding loading or unloading. -/
def followingSchoolBusSignalDutyCompliant
    (schoolBusesStoppedInFile precedingBusLoadsOrUnloads isFollowingBus redLightsAndStopSignalActivated : Prop) : Prop :=
  (schoolBusesStoppedInFile ∧ precedingBusLoadsOrUnloads ∧ isFollowingBus) → redLightsAndStopSignalActivated

/-- Section 458. Signals operated only in covered statutory circumstances. -/
def schoolBusSignalsWithinPermittedCircumstances
    (signalOperated circumstancesIn456Or457 : Prop) : Prop :=
  signalOperated → circumstancesIn456Or457

/-- Section 459. Bars activation when using equipped vehicle for uncovered transport. -/
def schoolBusSignalsRequireCoveredTransport
    (signalOperated transportCoveredByDivision : Prop) : Prop :=
  signalOperated → transportCoveredByDivision

/-- Section 460. Stop more than 5 m away on flashing red or compulsory sign. Meeting across raised separator excepted. Separate passing conditions. -/
def approachingSchoolBusStopCompliant
    (distanceMm : Nat) (driverOrCyclistApproachingSignallingSchoolBus meetingAcrossRaisedDivider hasStopped : Prop) : Prop :=
  (driverOrCyclistApproachingSignallingSchoolBus ∧ ¬ meetingAcrossRaisedDivider) → hasStopped ∧ 5000 < distanceMm

/-- Section 461. Applies s. 426(2) and ss. 455–460 whenever under-18 passenger carried in usual school vehicle. -/
def minorsTransportRulesApply
    (passengerAge : Nat) (usuallySchoolBusOrMinibus : Prop) : Prop :=
  passengerAge < 18 ∧ usuallySchoolBusOrMinibus

/-- Section 462. Outsized status based on standards or vehicle counts, excluding specified detachable axle in count. Separate mass calculations. -/
def isOutsizedVehicle
    (axleLoadMassOrDimensionNoncompliant combination : Prop) (motorizedVehicleOrChassisCount qualifyingVehicleCount : Nat) : Prop :=
  axleLoadMassOrDimensionNoncompliant ∨ (combination ∧ (4 < motorizedVehicleOrChassisCount ∨ 3 < qualifyingVehicleCount))

/-- Section 463. Special permit requirement and separate issuance, delegation and exceptional route. -/
def outsizedVehicleOperationCompliant
    (ownerLesseeOrCoveredResponsibleOperator vehicleIsOutsized specialPermitObtained : Prop) : Prop :=
  (ownerLesseeOrCoveredResponsibleOperator ∧ vehicleIsOutsized) → specialPermitObtained

end QuebecLaw.HighwaySafety.TrafficRequirements
