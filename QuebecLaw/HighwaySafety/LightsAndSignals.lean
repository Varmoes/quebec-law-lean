namespace QuebecLaw.HighwaySafety.LightsAndSignals

/-- Section 228. Permanent attachment and operation restriction for permit-required amber lamp. -/
def specialPermitAmberLamp
    (specialPermitRequiresAmberLamp lampOperated specialPermitStillRequired : Prop) : Prop :=
  specialPermitRequiresAmberLamp ∧ (lampOperated → specialPermitStillRequired)

/-- Section 228.1. Use outside special permit with sign removed or covered. -/
def specialPermitSignOutsideUse
    (vehicleEquippedWithRequiredPermitSign operatingOutsidePermitScope signRemovedOrCovered : Prop) : Prop :=
  vehicleEquippedWithRequiredPermitSign ∧ operatingOutsidePermitScope → signRemovedOrCovered

/-- Section 229. School vehicle markings, lights, stop signal, and signs when not in covered use. -/
def schoolVehicleSignals
    (frontAndRearSchoolSigns frontAndRearFlashingLights retractableStopSignal : Prop)
    (meetsTransportRegulations usedForTransportUnder454Or461 signsRemovedOrCovered : Prop) : Prop :=
  frontAndRearSchoolSigns ∧ frontAndRearFlashingLights ∧ retractableStopSignal ∧ meetsTransportRegulations ∧ (¬ usedForTransportUnder454Or461 → signsRemovedOrCovered)

/-- Section 230. Minimum motorcycle and moped lights and reflectors. -/
def motorcycleAndMopedLights
    (frontWhiteHeadlight rearRedLight twoCompliantFrontAndRearTurnSignalsEach : Prop)
    (rearRedStopLight correctlyPlacedFrontAmberAndRearRedReflectors : Prop) : Prop :=
  frontWhiteHeadlight ∧ rearRedLight ∧ twoCompliantFrontAndRearTurnSignalsEach ∧ rearRedStopLight ∧ correctlyPlacedFrontAmberAndRearRedReflectors

/-- Section 231. Motorcycle sidecar red rear light placement. -/
def sidecarLight
    (sidecarEquipped redLightAsCloseAsPracticableToRearRightExtremity : Prop) : Prop :=
  sidecarEquipped → redLightAsCloseAsPracticableToRearRightExtremity

/-- Section 232. Reflectors and permitted alternatives for bicycles. -/
def bicycleReflectors
    (whiteFront redRear compliantPedalReflectors : Prop)
    (compliantAnkleOrShoeReflectors compliantFrontWheelOption compliantRearWheelOption : Prop)
    (equipmentObscuresRequiredReflector equipmentHasReflectorOrStrip : Prop) : Prop :=
  whiteFront ∧ redRear ∧ (compliantPedalReflectors ∨ compliantAnkleOrShoeReflectors) ∧ compliantFrontWheelOption ∧ compliantRearWheelOption ∧ (equipmentObscuresRequiredReflector → equipmentHasReflectorOrStrip)

/-- Section 233. White front and red rear lights at night. -/
def bicycleNightLights
    (atNight frontWhiteLight rearRedLight : Prop) : Prop :=
  atNight → frontWhiteLight ∧ rearRedLight

/-- Section 233.1. Bicycle dealer reflector gate with equipment exception. -/
def bicycleDealerRequirements
    (firstParagraphOtherReflectorRequirementsMet pedalReflectorsPresent cliplessPedals : Prop)
    (noPedals : Prop) : Prop :=
  firstParagraphOtherReflectorRequirementsMet ∧ (pedalReflectorsPresent ∨ cliplessPedals ∨ noPedals)

/-- Section 233.2. Scooter dealer reflector requirements. -/
def scooterDealerRequirements
    (whiteFrontReflectiveElement redRearReflectiveElement redReflectiveElementOnEachSideNearRear : Prop) : Prop :=
  whiteFrontReflectiveElement ∧ redRearReflectiveElement ∧ redReflectiveElementOnEachSideNearRear

/-- Section 234. Default lights for other road vehicles. -/
def defaultRoadVehicleLights
    (notSpecificallyAddressedElsewhereInChapter twoWhiteFrontHeadlights twoRedRearLights : Prop) : Prop :=
  notSpecificallyAddressedElsewhereInChapter → twoWhiteFrontHeadlights ∧ twoRedRearLights

/-- Section 235. White light distance thresholds by class under specified conditions. -/
def whiteHeadlightPerformance
    (discernibleMetres : Nat)
    (bicycle moped : Bool)
    (securelyFastened : Prop) : Prop :=
  securelyFastened ∧ (if bicycle then 10 ≤ discernibleMetres else if moped then 90 ≤ discernibleMetres else 150 ≤ discernibleMetres)

/-- Section 236. Placement when two white headlights are mounted. -/
def dualWhiteHeadlightPlacement
    (sameHeight oppositeSidesOfCentreline asFarApartAsPracticable : Prop) : Prop :=
  sameHeight ∧ oppositeSidesOfCentreline ∧ asFarApartAsPracticable

/-- Section 237. Visibility and replacement devices when equipment masks originals. -/
def lightingVisibility
    (visibleMetres : Nat)
    (meetsRegulatoryStandards freeOfReducingObstruction equipmentMasksRequiredDevice : Prop)
    (visibleEquivalentInstalled : Prop) : Prop :=
  150 ≤ visibleMetres ∧ meetsRegulatoryStandards ∧ freeOfReducingObstruction ∧ (equipmentMasksRequiredDevice → visibleEquivalentInstalled)

/-- Section 238. Cleaning on peace officer’s qualifying request. -/
def requiredCleaning
    (officerRequiresCleaning dirtOrObstructionReducesEffectiveness driverCleansDevices : Prop) : Prop :=
  officerRequiresCleaning ∧ dirtOrObstructionReducesEffectiveness → driverCleansDevices

/-- Section 239. Vehicle and colour restrictions for flashing or rotating lights. -/
def flashingLightRestriction
    (listedVehicleException subjectToColourRestriction colourAuthorizedForVehicle : Prop) : Prop :=
  listedVehicleException ∧ (subjectToColourRestriction → colourAuthorizedForVehicle)

/-- Section 239.1. Credential and sticker duties for recognized vehicles. -/
def recognizedVehicleCredentials
    (coveredSocieteRecognizedVehicle driverCarriesRecognitionCertificate ownerAffixesStickerAsPrescribed : Prop) : Prop :=
  coveredSocieteRecognizedVehicle → driverCarriesRecognitionCertificate ∧ ownerAffixesStickerAsPrescribed

/-- Section 239.1.1. Certificate duty during use by firefighter. -/
def firefighterLightCredential
    (firefighterUsesInstalledFlashingGreenLight carriesAuthorizationCertificate : Prop) : Prop :=
  firefighterUsesInstalledFlashingGreenLight → carriesAuthorizationCertificate

/-- Section 239.2. Production and return of required certificate. -/
def certificateInspection
    (requestedByPeaceOfficer certificateTenderedAndReturnedPromptlyAfterExamination : Prop) : Prop :=
  requestedByPeaceOfficer → certificateTenderedAndReturnedPromptlyAfterExamination

/-- Section 240. Authority to require removal of non-compliant lamp. -/
def unlawfulLampRemoval
    (vehicleCarriesFlashingOrRotatingLightContraryToCode : Prop) : Prop :=
  vehicleCarriesFlashingOrRotatingLightContraryToCode

/-- Section 240.1. Towing vehicle light equipment or detachable substitute. -/
def towedVehicleLighting
    (equipmentOperatesTowedVehicleLights detachableReplacementLightingEquipment : Prop) : Prop :=
  equipmentOperatesTowedVehicleLights ∨ detachableReplacementLightingEquipment

/-- Section 240.2. Conditional chapter exemption, leaving section 240.3 applicable. -/
def specifiedVehicleLightingException
    (speedKmh : Nat)
    (eligibleFarmOrLoggingVehicle compliantRearSign twoProperRearRedReflectors : Prop)
    (nightVehicleCombination qualifyingRearRedPositionLight : Prop) : Prop :=
  eligibleFarmOrLoggingVehicle ∧ speedKmh < 40 ∧ compliantRearSign ∧ twoProperRearRedReflectors ∧ (nightVehicleCombination → qualifyingRearRedPositionLight)

/-- Section 240.3. Required lamps for self-propelled farm machine. -/
def selfPropelledFarmMachineLights
    (twoWhiteFrontHeadlights twoRedRearLights : Prop) : Prop :=
  twoWhiteFrontHeadlights ∧ twoRedRearLights

/-- Section 241. Definition for braking chapter excludes motorcycles and mopeds. -/
def brakingChapterMotorVehicle
    (otherwiseMotorVehicle motorcycleOrMoped : Prop) : Prop :=
  otherwiseMotorVehicle ∧ ¬ motorcycleOrMoped

/-- Section 242. Default braking requirement. -/
def generalBrakingRequirement
    (specificRuleUnder243To247 systemStopsPromptlyAndHoldsStationary : Prop) : Prop :=
  ¬ specificRuleUnder243To247 → systemStopsPromptlyAndHoldsStationary

/-- Section 243. Required service and parking systems. -/
def serviceAndParkingBrakes
    (serviceBrakeOnEachWeightBearingWheel serviceBrakeStopsPromptly parkingBrakeHoldsStationary : Prop) : Prop :=
  serviceBrakeOnEachWeightBearingWheel ∧ serviceBrakeStopsPromptly ∧ parkingBrakeHoldsStationary

/-- Section 244. Independent brake threshold for trailer or semi-trailer in combination. -/
def trailerIndependentBrakeRequired
    (loadedTrailerKg towingVehicleNetKg : Nat)
    (qualifyingCombinationException : Prop) : Prop :=
  (1300 ≤ loadedTrailerKg ∨ towingVehicleNetKg < 2 * loadedTrailerKg) ∧ ¬ qualifyingCombinationException

/-- Section 245. Safety linkage in absence of qualifying brake. -/
def trailerSafetyDevice
    (independentBrakeStopsOnSeparation safetyLinkMaintainsConnection towingVehicleHasSuitableAttachment : Prop) : Prop :=
  ¬ independentBrakeStopsOnSeparation → safetyLinkMaintainsConnection ∧ towingVehicleHasSuitableAttachment

end QuebecLaw.HighwaySafety.LightsAndSignals
