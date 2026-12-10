namespace QuebecLaw.HighwaySafety.RoadUsersAndVisibility

/-- Sections 404 and 405. A covered user entering or leaving private property must yield
to users specified by the applicable section. -/
def leavingPrivatePropertyMustYield (driverOrCyclist leavingToCrossOrEnterPublicHighway
    vehicleOrPedestrianMovingOnHighway : Prop) : Prop :=
  driverOrCyclist ∧ leavingToCrossOrEnterPublicHighway ∧ vehicleOrPedestrianMovingOnHighway

def enteringPrivatePropertyMustYield (driverOrCyclist approachingPrivatePropertyFromHighway
    roadVehicleCyclistOrPedestrianMovingOnHighway : Prop) : Prop :=
  driverOrCyclist ∧ approachingPrivatePropertyFromHighway ∧
    roadVehicleCyclistOrPedestrianMovingOnHighway

/-- Section 406. An emergency vehicle's lights or audible signal activate the duty. -/
def emergencyVehicleYieldRequired (driverOrCyclist emergencyVehicle
    lightsOperating audibleDeviceOperating : Prop) : Prop :=
  driverOrCyclist ∧ emergencyVehicle ∧ (lightsOperating ∨ audibleDeviceOperating)

def emergencyYieldConductConforms (reducedSpeed keptRightAsPracticable
    stopNecessary stopped : Prop) : Prop :=
  reducedSpeed ∧ keptRightAsPracticable ∧ (stopNecessary → stopped)

structure StoppedVehicleFacts where
  activatedEmergencyOrTowLightsOrYellowArrow : Prop
  stoppedOnPublicHighway : Prop
  inDriversLane : Prop
  shoulderOrAdjacentToDriversLane : Prop
  oppositeTrafficDirection : Prop

/-- Section 406.1. The adjacent branch is excluded in the opposite-direction case. -/
def moveOverDutyApplies (facts : StoppedVehicleFacts) : Prop :=
  facts.activatedEmergencyOrTowLightsOrYellowArrow ∧ facts.stoppedOnPublicHighway ∧
    (facts.inDriversLane ∨
      (facts.shoulderOrAdjacentToDriversLane ∧ ¬ facts.oppositeTrafficDirection))

def adjacentLaneResponseConforms (reducedSpeed canCreateEmptyLaneSafely
    safelyCreatedEmptyLane maximizedSeparationInSameLane : Prop) : Prop :=
  reducedSpeed ∧
    (canCreateEmptyLaneSafely → safelyCreatedEmptyLane) ∧
    (¬ canCreateEmptyLaneSafely → maximizedSeparationInSameLane)

/-- Section 406.2. Signal direction and authorized bus entry qualify the prohibition. -/
def intersectionLaneChangeProhibited (approachingOrInIntersection directedOtherwiseBySignal
    authorizedBusEntry : Prop) : Prop :=
  approachingOrInIntersection ∧ ¬ directedOtherwiseBySignal ∧ ¬ authorizedBusEntry

def authorizedBusEntryMeetsSafetyDuty (authorizedBusEntry entryCanBeMadeSafely : Prop) :
    Prop :=
  authorizedBusEntry → entryCanBeMadeSafely

/-- Section 407. Ordinary bus re-entry uses a limit strictly below 70 km/h. The
section 418.2 branch applies with necessary adaptations. -/
def mustYieldToReenteringBus (publicHighway sameLane busSignalsReentry
    limitedAccessSectionAndBusUnder418_2 : Prop) (speedLimitKmh : Nat) : Prop :=
  sameLane ∧ busSignalsReentry ∧
    ((publicHighway ∧ speedLimitKmh < 70) ∨ limitedAccessSectionAndBusUnder418_2)

/-- Sections 408–409. Separate pedestrian priority rules for separate signals. -/
def pedestrianSignalYieldRequired (driverOrCyclist pedestrianCrossing
    steadyWhiteWalkingFigureOrFlashingPedestrianSignal : Prop) : Prop :=
  driverOrCyclist ∧ pedestrianCrossing ∧ steadyWhiteWalkingFigureOrFlashingPedestrianSignal

def pedestrianGreenLightYieldRequired (driverOrCyclist atSignalControlledIntersection
    pedestrianFacesGreen : Prop) : Prop :=
  driverOrCyclist ∧ atSignalControlledIntersection ∧ pedestrianFacesGreen

/-- Section 410. Drivers must stop; cyclists must give priority. -/
inductive CrosswalkDuty where
  | stopToAllowCrossing | givePriority | none
  deriving DecidableEq

inductive CrosswalkUser where
  | roadVehicleDriver | cyclist

def crosswalkDuty (pedestrianEnteringOrDemonstratingIntention : Bool) :
    CrosswalkUser → CrosswalkDuty
  | .roadVehicleDriver =>
    if pedestrianEnteringOrDemonstratingIntention then .stopToAllowCrossing else .none
  | .cyclist =>
    if pedestrianEnteringOrDemonstratingIntention then .givePriority else .none

/-- Sections 411–413. Track-signal, clearance, and special vehicle duties. -/
def crossingStopRequired (driverOrCyclist atLevelCrossing
    trainApproachSignalledSeenOrHeard : Prop) : Prop :=
  driverOrCyclist ∧ atLevelCrossing ∧ trainApproachSignalledSeenOrHeard

def railStopDistanceConforms (metresFromTrack : Nat) : Prop := 5 ≤ metresFromTrack

def mustNotEnterWithoutClearance (driver atLevelCrossing sufficientClearance : Prop) : Prop :=
  driver ∧ atLevelCrossing ∧ ¬ sufficientClearance

def designatedVehicleCrossingDutiesApply (busMinibusOrRegulatedDangerousGoodsVehicle
    atLevelCrossing exemptionSign : Prop) : Prop :=
  busMinibusOrRegulatedDangerousGoodsVehicle ∧ atLevelCrossing ∧ ¬ exemptionSign

/-- Section 414. The Minister's exemption order is published in the Gazette. -/
def designatedRailExemption (ministerialOrder gazettePublished crossingDesignated : Prop) :
    Prop :=
  ministerialOrder ∧ gazettePublished ∧ crossingDesignated

/-- Sections 415–417. Limited access and safe reversing rules. -/
def limitedAccessEntryOrExitProhibited (limitedAccessHighway enteringOrLeaving
    atDesignatedEntranceOrExit : Prop) : Prop :=
  limitedAccessHighway ∧ enteringOrLeaving ∧ ¬ atDesignatedEntranceOrExit

def reversingProhibitedOnLimitedAccess (reversing highwayOrRamp appliesMaintenanceException :
    Prop) : Prop :=
  reversing ∧ highwayOrRamp ∧ ¬ appliesMaintenanceException

def reversingBreachesGeneralDuty (reversing coveredPublicTrafficPlace safe
    obstructsTraffic : Prop) : Prop :=
  reversing ∧ coveredPublicTrafficPlace ∧ (¬ safe ∨ obstructsTraffic)

/-- Sections 417.1 and 417.2. Distinct toll routes have separate legal triggers. -/
def tollgatePassageProhibited (throughTollgate subjectToToll prescribedAmountDeposited :
    Prop) : Prop :=
  throughTollgate ∧ subjectToToll ∧ ¬ prescribedAmountDeposited

def partnershipTollRoadUseProhibited (roadSubjectToPartnershipActToll
    tollAndFeesPaidUnderAct : Prop) : Prop :=
  roadSubjectToPartnershipActToll ∧ ¬ tollAndFeesPaidUnderAct

/-- Section 418. Any temporary ministerial order is independently classified. -/
def shoulderOrSidewalkDrivingProhibited (roadVehicleDriver shoulderOrSidewalk necessity
    signDirectsOrAllows applicableStatutoryExceptionOrOrder : Prop) : Prop :=
  roadVehicleDriver ∧ shoulderOrSidewalk ∧ ¬ necessity ∧
    ¬ signDirectsOrAllows ∧ ¬ applicableStatutoryExceptionOrOrder

/-- Section 418.1. Exception only for qualifying vehicles, places, works and safe movement. -/
def roadWorkException (vehicleUsedForHighwayMaintenance duringConstructionOrMaintenance
    eligibleShoulderSidewalkOrRamp safeOperationConfirmed : Prop) : Prop :=
  vehicleUsedForHighwayMaintenance ∧ duringConstructionOrMaintenance ∧
    eligibleShoulderSidewalkOrRamp ∧ safeOperationConfirmed

/-- Sections 418.2–418.3. Eligible bus use and both speed constraints. -/
def busShoulderTravelAuthorized (limitedAccessShoulder signAllows trainedDriver : Prop)
    (trafficSpeedKmh : Nat) : Prop :=
  limitedAccessShoulder ∧ signAllows ∧ trainedDriver ∧ trafficSpeedKmh < 50

def busShoulderSpeedConforms (busSpeedKmh adjacentTrafficSpeedKmh : Nat)
    (returningToRoadway : Prop) : Prop :=
  busSpeedKmh ≤ adjacentTrafficSpeedKmh + 20 ∧ (busSpeedKmh ≤ 50 ∨ returningToRoadway)

/-- Sections 419–421. Gazette order for weather effects and emergency officer authority. -/
def weatherRestrictionAuthorized (ministerialOrder gazettePublished qualifyingWeatherEffect
    locationsClassesAndPeriodsDetermined : Prop) : Prop :=
  ministerialOrder ∧ gazettePublished ∧ qualifyingWeatherEffect ∧
    locationsClassesAndPeriodsDetermined

def emergencyRoadClosureAuthorized (peaceOfficer publicHighway emergencyJustifiesClosure :
    Prop) : Prop :=
  peaceOfficer ∧ publicHighway ∧ emergencyJustifiesClosure

def drivingProhibitedUnderClosure (measureUnder419Or420 vehicleCovered
    specifiedLocation specifiedPeriod : Prop) : Prop :=
  measureUnder419Or420 ∧ vehicleCovered ∧ specifiedLocation ∧ specifiedPeriod

/-- Section 421.1. Public highway use prohibition and the narrow crossing route. -/
def restrictedRegistrationVehicleMayCross (coveredPrivateUseOrRegistrationExemptVehicle
    limitedAccessHighway motorizedScooter metalTrackedVehicle qualifyingTrailMaintenanceVehicle :
    Prop) : Prop :=
  coveredPrivateUseOrRegistrationExemptVehicle ∧ ¬ limitedAccessHighway ∧ ¬ motorizedScooter ∧
    (¬ metalTrackedVehicle ∨ qualifyingTrailMaintenanceVehicle)

def aerialBasketTransitConforms (movingToOrFromWorkSite transportedOrTowed : Prop) : Prop :=
  movingToOrFromWorkSite → transportedOrTowed

/-- Section 422. A compliant rally is the statutory exception. -/
def racingOrWageringProhibited (roadVehicle raceWithAnotherVehicle wagerOrStake
    compliantRally : Prop) : Prop :=
  roadVehicle ∧ (raceWithAnotherVehicle ∨ wagerOrStake) ∧ ¬ compliantRally

end QuebecLaw.HighwaySafety.RoadUsersAndVisibility
