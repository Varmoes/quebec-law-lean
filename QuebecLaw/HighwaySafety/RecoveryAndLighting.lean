/-! Partial Highway Safety Code modified vehicle and lighting rules. -/
namespace QuebecLaw.HighwaySafety.RecoveryAndLighting

def modifiedVehicleInspectionAuthority (societe authorizedPersonOnItsBehalf : Prop) : Prop :=
  societe ∨ authorizedPersonOnItsBehalf

/-- The section 214 inspection must precede the section 521 mechanical inspection. -/
def modifiedVehicleInspectionSequenceCompliant
    (modificationsOrHandmadeComponentsAndAssemblyInspected
      beforeSection521MechanicalInspection : Prop) : Prop :=
  modificationsOrHandmadeComponentsAndAssemblyInspected ∧ beforeSection521MechanicalInspection

def modifiedVehicleInspectionCertificateRequired
    (safetyProvedToSocietesSatisfaction : Prop) : Prop := safetyProvedToSocietesSatisfaction

structure BaseLightingEquipment where
  whiteHeadlights : Prop
  frontParkingLights : Prop
  rearTailLightsAndReflectors : Prop
  rearStopLights : Prop
  frontAndRearIndicators : Prop
  frontAndRearSideMarkersAndReflectors : Prop
  whiteReverseLight : Prop
  rearPlateLight : Prop

def combinationFinalVehicleRearEquipmentCompliant
    (tailLightsAndReflectors stopLights turnSignals plateLight : Prop) : Prop :=
  tailLightsAndReflectors ∧ stopLights ∧ turnSignals ∧ plateLight

structure WideVehicleLighting where
  frontClearanceAtPrescribedPosition : Prop
  rearClearancePresent : Prop
  rearClearanceHeightCompliant : Prop
  frontIdentificationCompliant : Prop
  rearIdentificationCompliant : Prop

/-- Section 216 covers motor vehicles and combinations in the French text. -/
def wideVehicleRuleAppliesFrench (widthMm : Nat)
    (motorVehicle combination passengerVehicle : Prop) : Prop :=
  2030 < widthMm ∧ (motorVehicle ∨ combination) ∧ ¬ passengerVehicle

/-- The English text expressly names motor vehicles only. -/
def wideVehicleRuleAppliesExpressEnglish (widthMm : Nat) (motorVehicle passengerVehicle : Prop) :
    Prop := 2030 < widthMm ∧ motorVehicle ∧ ¬ passengerVehicle

def clearanceDistanceCompliant (distanceFromUpperExtremityMm : Nat) : Prop :=
  distanceFromUpperExtremityMm ≤ 150

def identificationLightSpacingCompliant (spacingMm : Nat) : Prop :=
  150 ≤ spacingMm ∧ spacingMm ≤ 300

def reversingLampCompliantEnglish (roadVehicle movingForward allReverseLightsOff : Prop) :
    Prop := (roadVehicle ∧ movingForward) → allReverseLightsOff

inductive EmergencyLightKind where
  | redFlashingOrRotating | alternateFlashingWhiteHeadlights | whiteFlashingOrRotating
  | blueFlashingOrRotating
  deriving DecidableEq

def greenLightRelatedPrivilegeAllowed (lawfulGreenActivation circumstancesRequire
    lifeAndSafetyProtected : Prop) : Prop :=
  lawfulGreenActivation ∧ circumstancesRequire ∧ lifeAndSafetyProtected

def towTruckReservedLanePrivilegeAllowed (lawfulGreenActivation circumstancesRequire
    lifeAndSafetyProtected driverOfQualifyingTowTruck : Prop) : Prop :=
  greenLightRelatedPrivilegeAllowed lawfulGreenActivation circumstancesRequire lifeAndSafetyProtected ∧
    driverOfQualifyingTowTruck

inductive AmberVehicleClass where
  | recognizedBySociete | service | equipment | roadMaintenanceOrSnowRemoval
  | coveredPublicUtility | farmTractor | tool | exceptionalEventOrSportsEscort | other
  deriving DecidableEq

def serviceVehicle (motorVehicle equippedForSupplyRepairOrTowing : Prop) : Prop :=
  motorVehicle ∧ equippedForSupplyRepairOrTowing

def equipmentVehicle (motorVehicle usedToTransportPermanentlyAttachedEquipment loadSpace :
    Prop) : Prop := motorVehicle ∧ usedToTransportPermanentlyAttachedEquipment ∧ loadSpace


/-- Section 214. Modified and handmade vehicle inspection gate and safety exception, with separate authority and certification predicates. -/
def coveredVehicleOperationPermitted
    (modifiedOrHandmadeVehicle societeDeterminedSafetyNotCompromised qualifyingPriorInspection : Prop) : Prop :=
  modifiedOrHandmadeVehicle → societeDeterminedSafetyNotCompromised ∨ qualifyingPriorInspection

/-- Section 214.0.1. Equipment Title excludes self-propelled aerial basket. -/
def equipmentTitleApplies
    (selfPropelledAerialBasket : Prop) : Prop :=
  ¬ selfPropelledAerialBasket

/-- Section 214.0.2. Government may regulate low-speed vehicles on public highways. -/
def lowSpeedVehicleMeetsSpecialRules
    (lowSpeedVehicleOnPublicHighway applicableSpecialRulesMet : Prop) : Prop :=
  lowSpeedVehicleOnPublicHighway → applicableSpecialRulesMet

/-- Section 215. Baseline light and reflector categories excluding motorcycles and mopeds, with front parking lights waived above 2.03 m. -/
def motorVehicleLightingCompliant
    (widthMm : Nat) (equipment : BaseLightingEquipment) : Prop :=
  equipment.whiteHeadlights ∧ (widthMm ≤ 2030 → equipment.frontParkingLights) ∧ equipment.rearTailLightsAndReflectors ∧ equipment.rearStopLights ∧ equipment.frontAndRearIndicators ∧ equipment.frontAndRearSideMarkersAndReflectors ∧ equipment.whiteReverseLight ∧ equipment.rearPlateLight

/-- Section 215.1. Amber midpoint lights and reflectors from 9.1 m. -/
def longMotorVehicleMarkersCompliant
    (lengthMm : Nat) (amberMarkersAndReflectorsAtMidpointEachSide : Prop) : Prop :=
  9100 ≤ lengthMm → amberMarkersAndReflectorsAtMidpointEachSide

/-- Section 216. Additional clearance and identification lights on covered wide vehicles, with rear mounting exception. -/
def wideVehicleLightingCompliant
    (equipment : WideVehicleLighting) (rearIdentificationAtHighestPoint : Prop) : Prop :=
  equipment.frontClearanceAtPrescribedPosition ∧ equipment.rearClearancePresent ∧ (¬ rearIdentificationAtHighestPoint → equipment.rearClearanceHeightCompliant) ∧ equipment.frontIdentificationCompliant ∧ equipment.rearIdentificationCompliant

/-- Section 216.1. Excludes s. 215(8) and s. 216(2),(5) for tractor without load space. -/
def tractorWithoutLoadSpaceExclusionApplies
    (designedToPullSemiTrailer hasLoadSpace : Prop) : Prop :=
  designedToPullSemiTrailer ∧ ¬ hasLoadSpace

/-- Section 219. Three red identification lights and two red reflectors positioned horizontally on cab-only vehicle or combination. -/
def cabOnlyVehicleRearLightingPlacementCompliant
    (driverCabOnlySuperstructure horizontalRow rearOfPlatformOrBetweenTailLights : Prop) : Prop :=
  driverCabOnlySuperstructure → horizontalRow ∧ rearOfPlatformOrBetweenTailLights

/-- Section 220. Additional rear and length-based front and midpoint trailer markings. -/
def trailerSideMarkersCompliant
    (lengthMm : Nat) (redRearMarkersEachSide amberFrontMarkersEachSide amberMidpointMarkersAndReflectors : Prop) : Prop :=
  redRearMarkersEachSide ∧ (1800 ≤ lengthMm → amberFrontMarkersEachSide) ∧ (9100 ≤ lengthMm → amberMidpointMarkersAndReflectors)

/-- Section 220.0.1. Rear light minimum and detachable equipment for regulated construction trailers over 2.6 m in combinations. -/
def wideConstructionTrailerRearLightsCompliant
    (widthMm : Nat) (coveredConstructionTrailerInCombination redTailAndStopLights rearRedOrAmberIndicators compliantMounting : Prop) : Prop :=
  (coveredConstructionTrailerInCombination ∧ 2600 < widthMm) → redTailAndStopLights ∧ rearRedOrAmberIndicators ∧ compliantMounting

/-- Section 220.1. Combination generally permitted except two specified pairings. -/
def combinedLightingCompliant
    (meetsChapterRequirements combinesClearanceAndIdentification combinesRearClearanceAndTail : Prop) : Prop :=
  meetsChapterRequirements ∧ ¬ combinesClearanceAndIdentification ∧ ¬ combinesRearClearanceAndTail

/-- Section 220.2. Qualifying reflective materials may replace reflectors. -/
def reflectiveSubstitutionPermitted
    (trailerSemiTrailerOrRoadTractor materialCompliesWithFederalAct : Prop) : Prop :=
  trailerSemiTrailerOrRoadTractor ∧ materialCompliesWithFederalAct

/-- Section 220.3. Reflective material from 2.05 m and over 4,536 kg GVWR, with dwelling and construction exceptions. -/
def reflectiveMaterialRequired
    (widthMm ratedGrossMassKg : Nat) (trailerOrSemiTrailer dwellingOnly constructionTrailer : Prop) : Prop :=
  trailerOrSemiTrailer ∧ 2050 ≤ widthMm ∧ 4536 < ratedGrossMassKg ∧ ¬ dwellingOnly ∧ ¬ constructionTrailer

/-- Section 220.4. Construction trailer over 2.6 m at night requires compliant reflective material both long sides. -/
def nightConstructionTrailerReflectorsCompliant
    (widthMm : Nat) (constructionTrailer travellingAtNight federalCompliantMaterialOnBothLongestSides : Prop) : Prop :=
  (constructionTrailer ∧ travellingAtNight ∧ 2600 < widthMm) → federalCompliantMaterialOnBothLongestSides

/-- Section 221. Prescribed third stop light for eligible vehicles manufactured from January 1, 1987. -/
def centreStopLightCompliant
    (manufacturedDate : Nat) (eligiblePassengerOrSameConfiguration rearRedAtCentrelineNoLowerThanOtherStopLights : Prop) : Prop :=
  (eligiblePassengerOrSameConfiguration ∧ 19870101 ≤ manufacturedDate) → rearRedAtCentrelineNoLowerThanOtherStopLights

/-- Section 222. Optional fog lights must meet positioning and regulatory conditions. -/
def fogLightInstallationCompliant
    (installed conformToRegulation atFront sameHeight noHigherThanWhiteHeadlights : Prop) : Prop :=
  installed → conformToRegulation ∧ atFront ∧ sameHeight ∧ noHigherThanWhiteHeadlights

/-- Section 223. Back-up lights must stay off when moving forward. FR names motor vehicle, EN road vehicle. -/
def reversingLampCompliantFrench
    (motorVehicle movingForward allReverseLightsOff : Prop) : Prop :=
  (motorVehicle ∧ movingForward) → allReverseLightsOff

/-- Section 224. Minister may authorize white rear lights subject to regulated conditions. -/
def rearWhiteLightingMayBeAuthorized
    (ministerAuthorized regulatedClassAndConditions : Prop) : Prop :=
  ministerAuthorized ∧ regulatedClassAndConditions

/-- Section 225. Wide road vehicle on public highway carries specified warning devices. -/
def portableWarningEquipmentRequired
    (widthMm : Nat) (operatingOnPublicHighway : Prop) : Prop :=
  operatingOnPublicHighway ∧ 2000 < widthMm

/-- Section 226. Red and specified white emergency lights, blue only for police within this provision. -/
def emergencyLightingAllowed
    (kind : EmergencyLightKind) (emergencyVehicle policeVehicle : Prop) : Prop :=
  if kind = .blueFlashingOrRotating then policeVehicle else emergencyVehicle

/-- Section 226.1. Green rotating light limited to designated emergency command vehicle within defined perimeter. -/
def greenRotatingLightUseAllowed
    (emergencyCommandAndCoordinationVehicle withinDefinedSafetyPerimeter : Prop) : Prop :=
  emergencyCommandAndCoordinationVehicle ∧ withinDefinedSafetyPerimeter

/-- Section 226.2. Limited green light activation and related legal roadway privileges subject to emergency and safety conditions. -/
def nonEmergencyGreenLightActivationAllowed
    (nonEmergencyVehicle firefighterAuthorized respondingToFireServiceEmergency towTruckWithCompliantAmberActivated requiredByEmergencyService : Prop) : Prop :=
  nonEmergencyVehicle ∧ ((firefighterAuthorized ∧ respondingToFireServiceEmergency) ∨ (towTruckWithCompliantAmberActivated ∧ requiredByEmergencyService))

/-- Section 227. Eight eligible amber light vehicle categories and statutory definitions of service and equipment vehicles. -/
def amberLightsPermitted
    (category : AmberVehicleClass) (otherwiseRequiredByLaw : Prop) : Prop :=
  otherwiseRequiredByLaw ∨ category ≠ .other

/-- Section 227.1. Funeral services business vehicle may carry front flashing white or purple lights. -/
def funeralVehicleLightsPermitted
    (vehicleOwnedByFuneralServicesBusiness flashingWhiteOrPurpleAtFront : Prop) : Prop :=
  vehicleOwnedByFuneralServicesBusiness ∧ flashingWhiteOrPurpleAtFront

end QuebecLaw.HighwaySafety.RecoveryAndLighting
