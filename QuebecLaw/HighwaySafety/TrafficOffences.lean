namespace QuebecLaw.HighwaySafety.TrafficOffences

/-- Section 483. Models when the zigzag formation applies to motorcycles and mopeds. -/
def motorcycleGroupFormationComplies
    (groupSize : Nat) (inOneLane zigzagFormation : Prop) : Prop :=
  2 ≤ groupSize → inOneLane → zigzagFormation

/-- Section 483.1. Models both minimum thresholds for a child in a sidecar. -/
def sidecarChildMeetsThreshold
    (heightCm ageYears : Nat) : Prop :=
  145 ≤ heightCm ∧ 9 ≤ ageYears

/-- Section 484. Models helmet and conditional visual protection. -/
def riderProtectionComplies
    (wearsCompliantHelmet driver helmetHasVisor wearsEyeProtection : Prop) (zoneSpeedLimit :
    Nat) : Prop :=
  wearsCompliantHelmet ∧ ((driver ∧ ¬ helmetHasVisor ∧ 50 < zoneSpeedLimit) →
    wearsEyeProtection)

/-- Section 484.1. Models the owner's prohibition when sound exceeds the prescribed level. -/
def ownerExhaustUseProhibited
    (ownerDrivesOrAllowsDriving exceedsPrescribedSoundLimit : Prop) : Prop :=
  ownerDrivesOrAllowsDriving ∧ exceedsPrescribedSoundLimit

/-- Section 484.2. Models conditions for the rebuttable evidentiary effect. -/
def soundReadingHasPresumptiveAccuracy
    (prescribedMethod compliantMeter trainedPeaceOfficer evidenceToContrary : Prop) : Prop :=
  prescribedMethod ∧ compliantMeter ∧ trainedPeaceOfficer ∧ ¬ evidenceToContrary

/-- Section 484.3. Models the inclusive distance limit on requiring attendance. -/
def mustAttendExhaustMeasurement
    (distanceKm : Nat) (peaceOfficerRequirement : Prop) : Prop :=
  peaceOfficerRequirement ∧ distanceKm ≤ 15

/-- Section 485. Requires a fixed passenger seat for that purpose. -/
def mayCarryBicyclePassenger
    (fixedSeatForPassenger : Prop) : Prop :=
  fixedSeatForPassenger

/-- Section 486. Models single file for groups and the maximum file size. -/
def cyclistGroupFormationComplies
    (groupSize : Nat) (singleFile : Prop) : Prop :=
  2 ≤ groupSize → singleFile ∧ groupSize ≤ 15

/-- Section 487. Models the listed exceptions to the ordinary roadway position rule. -/
def cyclistMayDepartFromOrdinaryPositionRule
    (aboutToTurnLeft authorizedAgainstTraffic necessity : Prop) : Prop :=
  aboutToTurnLeft ∨ authorizedAgainstTraffic ∨ necessity

/-- Section 488. Models the cyclist's general compliance duty. -/
def cyclistSignallingComplies
    (compliesWithAllTrafficSignsAndSignals : Prop) : Prop :=
  compliesWithAllTrafficSignsAndSignals

/-- Section 489. Separates the alcohol ban and regulated exceptions for drugs. -/
def cyclingConsumptionProhibited
    (whileCycling alcoholicBeverage cannabisOrOtherDrug regulatedDrugException : Prop) : Prop :=
  whileCycling ∧ (alcoholicBeverage ∨ (cannabisOrOtherDrug ∧ ¬ regulatedDrugException))

/-- Section 490. Models the safety exception and continuity and distance requirements. -/
def cyclistTurnSignalComplies
    (signallingEndangersCyclist continuousSignal sufficientDistance : Prop) : Prop :=
  signallingEndangersCyclist ∨ (continuousSignal ∧ sufficientDistance)

/-- Section 491. Models three alternatives for a covered highway where the speed limit exceeds 50 km/h. -/
def meetsHighSpeedCyclingException
    (ageYears : Nat) (qualifyingSeparatedLane adultLedExcursion : Prop) : Prop :=
  qualifyingSeparatedLane ∨ 12 ≤ ageYears ∨ adultLedExcursion

/-- Section 492.1. Models qualified access, speed and pedestrian priority on sidewalks. -/
def sidewalkCyclingComplies
    (necessity signAllowsOrDirects safeReasonableSpeed givesPedestriansPriority : Prop) : Prop
    :=
  (necessity ∨ signAllowsOrDirects) ∧ safeReasonableSpeed ∧ givesPedestriansPriority

/-- Section 492.2. Models rider qualifications, helmet, labelling and equipment standards. -/
def powerAssistedBicycleUseComplies
    (ageYears : Nat) (holdsMopedLicence meetsLicenceConditions compliantHelmet correctLabel
    otherStandardsMet : Prop) : Prop :=
  (18 ≤ ageYears ∨ (holdsMopedLicence ∧ meetsLicenceConditions)) ∧ compliantHelmet ∧
    correctLabel ∧ otherStandardsMet

/-- Section 492.3. Models the two statutory routes for non-motorized scooter nighttime visibility. -/
def nightScooterVisibilityComplies
    (frontWhite rearRed bothSidesRedNearRear riderVisibleReflectiveGear : Prop) : Prop :=
  (frontWhite ∧ rearRed ∧ bothSidesRedNearRear) ∨ riderVisibleReflectiveGear

/-- Section 492.4. Models the route restrictions and crossing exception. -/
def lowSpeedVehicleRouteComplies
    (speedLimit : Nat) (limitedAccessOrRamp crossesAtSignalsStopSignsOrCircle : Prop) : Prop :=
  ¬ limitedAccessOrRamp ∧ (speedLimit ≤ 50 ∨ crossesAtSignalsStopSignsOrCircle)

/-- Section 492.5. Models headlight operation and the running-light exception. -/
def lowSpeedVehicleLightingComplies
    (hasDaytimeRunningLights headlightsOn : Prop) : Prop :=
  hasDaytimeRunningLights ∨ headlightsOn

/-- Section 492.6. Models both conditions for trailer or semi-trailer towing. -/
def lowSpeedVehicleTowingComplies
    (stickerAttestsTowing capacityNotExceeded : Prop) : Prop :=
  stickerAttestsTowing ∧ capacityNotExceeded

/-- Section 492.7. Models both minimum thresholds for a child in a low-speed vehicle. -/
def lowSpeedVehicleChildMeetsThreshold
    (heightCm ageYears : Nat) : Prop :=
  145 ≤ heightCm ∧ 9 ≤ ageYears

/-- Section 492.8. Models the covered-place ban and SAE J3016 level 3 exception. -/
def autonomousVehicleOperationProhibited
    (inCoveredPlace autonomous level3 saleAllowedInCanada : Prop) : Prop :=
  inCoveredPlace ∧ autonomous ∧ ¬ (level3 ∧ saleAllowedInCanada)

/-- Section 493. Models the standard public-highway escort condition and the regulated crossing exception. -/
def animalEscortRequirementComplies
    (twoEscortsVisibleRedFlags regulatedCrossingException : Prop) : Prop :=
  twoEscortsVisibleRedFlags ∨ regulatedCrossingException

/-- Section 494. Models the nighttime prohibition. -/
def nightFarmAnimalAccessProhibited
    (atNight onOrAcrossPublicHighway : Prop) : Prop :=
  atNight ∧ onOrAcrossPublicHighway

/-- Section 495. Models the limited-access highway prohibition. -/
def limitedAccessFarmAnimalUseProhibited
    (onOrAcrossLimitedAccessHighway : Prop) : Prop :=
  onOrAcrossLimitedAccessHighway

/-- Section 496. Models the two location classes where riding a horse is prohibited. -/
def horseRidingProhibited
    (limitedAccessHighwayOrRamp signedPublicHighwaySegment : Prop) : Prop :=
  limitedAccessHighwayOrRamp ∨ signedPublicHighwaySegment

/-- Section 496.1. Models jurisdiction, mandatory boundaries, consistency and municipal fine cap. -/
def sharedStreetBylawComplies
    (highwayUnderMunicipalManagement boundariesDefined additionalRulesConsistent : Prop)
    (maximumFine : Nat) : Prop :=
  highwayUnderMunicipalManagement ∧ boundariesDefined ∧ additionalRulesConsistent ∧ maximumFine
    ≤ 120

end QuebecLaw.HighwaySafety.TrafficOffences
