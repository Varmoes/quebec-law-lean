namespace QuebecLaw.HighwaySafety.StoppingAndParking

/-- Section 380. Unattended child prohibition. -/
def childCannotBeLeftUnattended (roadVehicleInCustody childUnattended : Prop) (childAgeYears : Nat) : Prop :=
  roadVehicleInCustody ∧ childUnattended ∧ childAgeYears < 7

/-- Section 381. Unattended vehicle precautions. -/
def unattendedVehicleSecured (roadVehicleInCustody leftUnattended ignitionKeyRemoved doorsLocked : Prop) : Prop :=
  roadVehicleInCustody ∧ leftUnattended → ignitionKeyRemoved ∧ doorsLocked

/-- Section 381.1. Territorial scope of sections 380 and 381. -/
def custodyRulesTerritorialScope (publicHighway privateRoadOpenToPublicVehicularTraffic shoppingCentreLand otherLandOpenToPublicTraffic : Prop) : Prop :=
  publicHighway ∨ privateRoadOpenToPublicVehicularTraffic ∨ shoppingCentreLand ∨ otherLandOpenToPublicTraffic

/-- Section 382. Obstructive stopping and exception. -/
def obstructiveStoppingProhibited (stopped blocksSignalObstructsTrafficHindersWorkOrPreventsAccess necessity : Prop) : Prop :=
  stopped ∧ blocksSignalObstructsTrafficHindersWorkOrPreventsAccess ∧ ¬ necessity

/-- Section 383. Parking position and slope precautions. -/
def parkingPositionComplies (maintenanceDirectionPermitsAlternative facingTrafficDirection motorcycleOrMopedAngleException slope brakeApplied wheelsDirectMovementTowardNearEdge : Prop) (distanceCm : Nat) : Prop :=
  (maintenanceDirectionPermitsAlternative ∨ (distanceCm ≤ 30 ∧ facingTrafficDirection) ∨ motorcycleOrMopedAngleException) ∧ (slope ∧ ¬ motorcycleOrMopedAngleException → brakeApplied ∧ wheelsDirectMovementTowardNearEdge)

/-- Section 384. Stopping where posted limit is at least 70 km/h. -/
def highSpeedRoadStoppingProhibited (publicHighwayRoadway stopping necessity signOrSignalAllows : Prop) (speedLimitKph : Nat) : Prop :=
  publicHighwayRoadway ∧ stopping ∧ 70 ≤ speedLimitKph ∧ ¬ necessity ∧ ¬ signOrSignalAllows

/-- Section 385. Nighttime signalling at necessary stops. -/
def nightNecessityStopSignallingComplies (roadwayStopAtNightOutOfNecessity parkingLightsAndTaillights flashingEmergencyLights appropriateWarningDevices : Prop) (visibleDistanceM : Nat) : Prop :=
  roadwayStopAtNightOutOfNecessity → parkingLightsAndTaillights ∨ flashingEmergencyLights ∨ (appropriateWarningDevices ∧ 150 ≤ visibleDistanceM)

/-- Section 386. Prohibited locations and guarded reserved-lane suspension. -/
def listedLocationStoppingProhibited (otherListedLocation reservedLane suspensionAppliesToGoodsLoadingStop necessity anotherCodeProvisionPermits : Prop) : Prop :=
  (otherListedLocation ∨ (reservedLane ∧ ¬ suspensionAppliesToGoodsLoadingStop)) ∧ ¬ necessity ∧ ¬ anotherCodeProvisionPermits

/-- Section 387. Accessible transport stop exception to section 386. -/
def accessiblePassengerStopAllowed (vehicleUsedForAccessibleTransport boardingOrDischargingThatPerson safe : Prop) : Prop :=
  vehicleUsedForAccessibleTransport ∧ boardingOrDischargingThatPerson ∧ safe

/-- Section 388. Accessible parking credentials. -/
def accessibleSpaceStopAuthorized (markedReservedSpace validDomesticStickerAndPosition validListedExternalCredential : Prop) : Prop :=
  markedReservedSpace → validDomesticStickerAndPosition ∨ validListedExternalCredential

/-- Section 388.1. Charging-space restrictions. -/
def chargingSpaceStopAuthorized (stoppingInChargingSpace electricOrPlugInHybrid connectedToChargingStation : Prop) : Prop :=
  stoppingInChargingSpace → electricOrPlugInHybrid ∧ connectedToChargingStation

/-- Section 389. Driving and service hours for covered vehicles. -/
def lightVehicleDrivingHoursComply (exceedsPrescribedHoursOrViolatesRegulation : Prop) (grossRatingKg : Nat) : Prop :=
  grossRatingKg ≤ 4500 → ¬ exceedsPrescribedHoursOrViolatesRegulation

/-- Section 390. Officer power to remove and impound stopped vehicle. -/
def improperlyStoppedVehicleMayBeRemoved (peaceOfficer stoppedContraryToDivision stopOutOfNecessity : Prop) : Prop :=
  peaceOfficer ∧ (stoppedContraryToDivision ∨ stopOutOfNecessity)

/-- Section 391. Abandonment prohibition. -/
def abandonmentProhibited (roadVehicleAbandoned onListedPubliclyAccessibleLocation : Prop) : Prop :=
  roadVehicleAbandoned ∧ onListedPubliclyAccessibleLocation

/-- Section 392. Removal and impoundment of abandoned vehicle. -/
def abandonedVehicleMayBeImpounded (peaceOfficer abandonedVehicle section391Location : Prop) : Prop :=
  peaceOfficer ∧ abandonedVehicle ∧ section391Location

/-- Section 393. Transfer to Minister of Revenue after 30 days. -/
def abandonedVehicleTransferApplies (abandonedVehicleImpounded ownerStillUnknown : Prop) (daysSinceImpoundment : Nat) : Prop :=
  abandonedVehicleImpounded ∧ ownerStillUnknown ∧ 30 ≤ daysSinceImpoundment

/-- Section 394. Extension of abandonment provisions to private roads and land. -/
def privateLandAbandonmentRulesApply (abandonedVehicle privateRoadOrLandNotOpenToPublic ownerRequestedPoliceRemoval : Prop) : Prop :=
  abandonedVehicle ∧ privateRoadOrLandNotOpenToPublic ∧ ownerRequestedPoliceRemoval

/-- Section 395. Missing, modified or inoperative restraint and air-bag prohibition. -/
def drivingWithDefectiveRestraintsProhibited (driving designatedDriverOrOccupiedPassengerSeat restraintOrAirbagMissingModifiedOrInoperative lawfulException : Prop) : Prop :=
  driving ∧ designatedDriverOrOccupiedPassengerSeat ∧ restraintOrAirbagMissingModifiedOrInoperative ∧ ¬ lawfulException

/-- Section 395.1. Police wagon passenger seat belt exception. -/
def policeWagonSeatBeltExceptionApplies (policeWagon occupiedPassengerSeat beltRemovedModifiedOrInoperative : Prop) : Prop :=
  policeWagon ∧ occupiedPassengerSeat ∧ beltRemovedModifiedOrInoperative

/-- Section 396. Seat belt wearing duty and exceptions. -/
def seatBeltRequired (movingRoadVehicle equippedSeat childUnderSection397 reversingDriver societeExemptionOrPartialUseAuthorization policeWagonPassenger : Prop) : Prop :=
  movingRoadVehicle ∧ equippedSeat ∧ ¬ childUnderSection397 ∧ ¬ reversingDriver ∧ ¬ societeExemptionOrPartialUseAuthorization ∧ ¬ policeWagonPassenger

/-- Section 397. Child restraint thresholds and exceptions. -/
def childRestraintRequired (movingRoadVehicle noBeltPositionException authorizedAlternative : Prop) (heightCm ageYears : Nat) : Prop :=
  movingRoadVehicle ∧ (heightCm < 145 ∨ ageYears < 9) ∧ ¬ noBeltPositionException ∧ ¬ authorizedAlternative

/-- Section 398. Discretionary medical restraint exemptions and authorizations. -/
def medicalRestraintDecisionAvailable (writtenApplication exceptionalMedicalReasons qualifyingWrittenRecommendation : Prop) : Prop :=
  writtenApplication ∧ exceptionalMedicalReasons ∧ qualifyingWrittenRecommendation

/-- Section 400. Certificate production and return. -/
def restraintCertificateDutiesComply (reliesOnAuthorization certificateCarried officerRequested shown examined returned : Prop) : Prop :=
  (reliesOnAuthorization → certificateCarried ∧ (officerRequested → shown)) ∧ (examined → returned)

/-- Section 401. Driver duty and professional exceptions. -/
def under16PassengerDriverDutyComplies (drivingWithPassengerUnder16 qualifyingProfessionalDriverException passengerComplies : Prop) : Prop :=
  drivingWithPassengerUnder16 ∧ ¬ qualifyingProfessionalDriverException → passengerComplies

/-- Section 402. Yield to traffic on the right. -/
def intersectionYieldRequired (driverOrCyclist intersectionOrJunction rightSideVehicleApproaching hazard otherwiseDirectedBySignal : Prop) : Prop :=
  driverOrCyclist ∧ intersectionOrJunction ∧ rightSideVehicleApproaching ∧ hazard ∧ ¬ otherwiseDirectedBySignal

/-- Section 403. Yield when entering limited-access highway. -/
def limitedAccessEntryYieldRequired (roadVehicleEnteringLimitedAccessHighway vehicleOnHighway approachingCloseEnoughForHazard : Prop) : Prop :=
  roadVehicleEnteringLimitedAccessHighway ∧ vehicleOnHighway ∧ approachingCloseEnoughForHazard


/-- Section 386. Distance-based restrictions, measured in centimetres. -/
def fireHydrantStoppingLocation (distanceCm : Nat) : Prop :=
  distanceCm < 300

def policeOrFireStationStoppingLocation (oppositeSide : Prop) (distanceCm : Nat) : Prop :=
  distanceCm < 500 ∨ (oppositeSide ∧ distanceCm < 800)

/-- Section 397. Seat-belt fallback in designated taxis or police cars. -/
def childFallbackBeltRequired
    (firstParagraphCannotBeMet designatedTaxiOrPoliceCar equippedSeat
      unableToSitUpright exemptionOrPartialWearAuthorization : Prop) : Prop :=
  firstParagraphCannotBeMet ∧ designatedTaxiOrPoliceCar ∧ equippedSeat ∧
    ¬ unableToSitUpright ∧ ¬ exemptionOrPartialWearAuthorization

end QuebecLaw.HighwaySafety.StoppingAndParking
