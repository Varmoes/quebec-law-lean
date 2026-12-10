namespace QuebecLaw.HighwaySafety.VehicleRestrictions

/-- Section 464. Driver must carry special permit. -/
def outsizedDriverPermit
    (drivesOutsizedVehicle carriesSpecialPermit : Prop) : Prop :=
  drivesOutsizedVehicle → carriesSpecialPermit

/-- Section 464.1. Required permit for escort service. -/
def escortServicePermit
    (specialPermitRequiresEscort suppliesEscortService holdsEscortPermit : Prop) : Prop :=
  specialPermitRequiresEscort ∧ suppliesEscortService → holdsEscortPermit

/-- Section 464.2. Escort driver carries permit. -/
def escortDriverCredential
    (drivesEscortUnder464Point1 carriesEscortPermit : Prop) : Prop :=
  drivesEscortUnder464Point1 → carriesEscortPermit

/-- Section 465. Permit holder’s liability for highway damage. -/
def highwayDamageLiability
    (holdsSpecialPermit outsizedVehicleUseCausedPublicHighwayDamage : Prop) : Prop :=
  holdsSpecialPermit ∧ outsizedVehicleUseCausedPublicHighwayDamage

/-- Section 466. Statutory limit for ordering movement to weighing or measurement location. -/
def weighingDestinationGate
    (distanceFromInterceptionKm : Nat)
    (reasonableGroundsVehicleOutsized : Prop) : Prop :=
  reasonableGroundsVehicleOutsized ∧ distanceFromInterceptionKm ≤ 15

/-- Section 467. Rebuttable presumption of accurate mass measurement. -/
def weightMeasurementPresumption
    (approvedDevice usedInPrescribedManner contraryEvidence : Prop) : Prop :=
  approvedDevice ∧ usedInPrescribedManner ∧ ¬ contraryEvidence

/-- Section 468. Retention until compliance or permit. -/
def outsizedVehicleRetentionGate
    (officerEstablishedOutsizedStatus vehicleComplies driverHasSpecialPermit : Prop) : Prop :=
  officerEstablishedOutsizedStatus ∧ ¬ vehicleComplies ∧ ¬ driverHasSpecialPermit

/-- Section 469. Responsibility for removed portion of load. -/
def removedLoadResponsibility
    (loadRemovedToAttainConformity heavyVehicleOperatorOrLoadOwner : Prop) : Prop :=
  loadRemovedToAttainConformity ∧ heavyVehicleOperatorOrLoadOwner

/-- Section 470.1. Required inspection station attendance and cooperation. -/
def inspectionStationDuty
    (requestedByOfficerOrSign statutoryEmergencyVehicleException goesToStationAndFacilitatesInspections : Prop) : Prop :=
  requestedByOfficerOrSign ∧ ¬ statutoryEmergencyVehicleException → goesToStationAndFacilitatesInspections

/-- Section 471. Legal conditions for operating a loaded vehicle. -/
def loadSecurement
    (securedOrCoveredAgainstMovementOrDetachment protectsDriverViewAndLights preservesStabilityAndControl : Prop)
    (compliesWithApplicableSecurementRegulation : Prop) : Prop :=
  securedOrCoveredAgainstMovementOrDetachment ∧ protectsDriverViewAndLights ∧ preservesStabilityAndControl ∧ compliesWithApplicableSecurementRegulation

/-- Section 472. Authority to retain vehicle until hazard corrected. -/
def unsafeLoadRetentionGate
    (reasonableGroundsLoadHazard situationNotCorrected : Prop) : Prop :=
  reasonableGroundsLoadHazard ∧ situationNotCorrected

/-- Section 473. Width and projection triggers for restrictions. -/
def loadDimensionsRestriction
    (frontProjectionCm rearProjectionCm : Nat)
    (exceedsVehicleWidth : Prop) : Prop :=
  exceedsVehicleWidth ∨ 100 < frontProjectionCm ∨ 200 < rearProjectionCm

/-- Section 473.1. Driver carries permit for covered load or equipment. -/
def projectingLoadPermit
    (drivesCoveredVehicleUnder473 carriesSpecialPermit : Prop) : Prop :=
  drivesCoveredVehicleUnder473 → carriesSpecialPermit

/-- Section 473.2. Return after correction. -/
def registrationDocumentReturnDuty
    (documentsOrPlatesTakenUnderSection situationLawfullyCorrected returnedToDriverOrOwner : Prop) : Prop :=
  documentsOrPlatesTakenUnderSection ∧ situationLawfullyCorrected → returnedToDriverOrOwner

/-- Section 474. Rear projection signalling threshold. -/
def rearProjectionSignalThreshold
    (rearProjectionCm : Nat)
    (statutoryException : Prop) : Prop :=
  100 < rearProjectionCm ∧ ¬ statutoryException

/-- Section 474.1. Statutory basis for inspection. -/
def regulatedTransportInspectionGate
    (reasonableGroundsOfCoveredTransport : Prop) : Prop :=
  reasonableGroundsOfCoveredTransport

/-- Section 474.2. Statutory basis for a retention order. -/
def regulatedTransportRetentionGate
    (officerEstablishedRegulatoryOffence coveredTransport : Prop) : Prop :=
  officerEstablishedRegulatoryOffence ∧ coveredTransport

/-- Section 477. Required rider posture and control. -/
def riderPosture
    (seatedAsRequiredForVehicleType continuouslyHoldingHandlebars : Prop) : Prop :=
  seatedAsRequiredForVehicleType ∧ continuouslyHoldingHandlebars

/-- Section 478. Prohibited positions for motorcycle or moped. -/
def twoWheelerManeuverRestriction
    (motorcycleOrMoped betweenMovingRowsInAdjacentLanes betweenRoadEdgeAndSameLaneVehicle : Prop)
    (betweenSameLaneMovingAndParkedVehicles : Prop) : Prop :=
  motorcycleOrMoped ∧ (betweenMovingRowsInAdjacentLanes ∨ betweenRoadEdgeAndSameLaneVehicle ∨ betweenSameLaneMovingAndParkedVehicles)

/-- Section 479. Limited-access restriction by vehicle class and threshold. -/
def limitedAccessVehicleRestriction
    (onLimitedAccessRoadOrRamp combustionMotorcycleAtMost125Cc electricMotorcycleAtMost11Kw : Prop)
    (mopedOrBicycleOrOtherNonMotorizedVehicle : Prop) : Prop :=
  onLimitedAccessRoadOrRamp ∧ (combustionMotorcycleAtMost125Cc ∨ electricMotorcycleAtMost11Kw ∨ mopedOrBicycleOrOtherNonMotorizedVehicle)

/-- Section 480. Passenger equipment for motorcycle or moped. -/
def passengerEquipment
    (carriesPassenger permanentPassengerSeat footrestsOnBothSides : Prop) : Prop :=
  carriesPassenger → permanentPassengerSeat ∧ footrestsOnBothSides

/-- Section 480.1. Passenger ban for moped driver under 16. -/
def youngMopedDriverPassengerBar
    (driverAgeYears : Nat)
    (drivesMoped : Prop) : Prop :=
  drivesMoped ∧ driverAgeYears < 16

/-- Section 481. Passenger posture in motion and related driver duty. -/
def movingPassengerPosition
    (vehicleMovingWithPassenger passengerFacesHandlebars feetOnFootrests : Prop) : Prop :=
  vehicleMovingWithPassenger → passengerFacesHandlebars ∧ feetOnFootrests

/-- Section 482. Continuous white headlight requirement. -/
def whiteHeadlightOn
    (drivesMotorcycleOrMoped whiteHeadlightOn : Prop) : Prop :=
  drivesMotorcycleOrMoped → whiteHeadlightOn

end QuebecLaw.HighwaySafety.VehicleRestrictions
