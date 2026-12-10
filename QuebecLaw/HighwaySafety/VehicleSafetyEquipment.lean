namespace QuebecLaw.HighwaySafety.VehicleSafetyEquipment

/-- Section 246. Models requirements for the braking system of a motorcycle or moped. -/
def motorcycleBrakeComplies
    (actsOnBothWheels stopsQuicklyInEmergency holdsStationary : Prop) : Prop :=
  actsOnBothWheels ∧ stopsQuicklyInEmergency ∧ holdsStationary

/-- Section 247. Models the rear braking requirement for bicycles and non-motorized scooters. -/
def bicycleBrakeComplies
    (actsOnRearWheel quicklyBlocksWheelOnSpecifiedSurface : Prop) : Prop :=
  actsOnRearWheel ∧ quicklyBlocksWheelOnSpecifiedSurface

/-- Section 248. Identifies the driving prohibition for a brake alteration that reduces effectiveness. -/
def drivingWithAlteredBrakesProhibited
    (drivesRoadVehicle alterationReducedBrakeEffectiveness : Prop) : Prop :=
  drivesRoadVehicle ∧ alterationReducedBrakeEffectiveness

/-- Section 249. Models the legal authority to retain a road vehicle or bicycle pending correction. -/
def mayOrderRetentionForDefectiveBrakes
    (peaceOfficer reasonableGrounds coveredVehicle : Prop) : Prop :=
  peaceOfficer ∧ reasonableGrounds ∧ coveredVehicle

/-- Section 250. Models the prohibition on interference with federally required seat belts. -/
def requiredSeatBeltTamperingProhibited
    (federallyRequiredBelt effectsOrCausesRemovalAlterationDisablement : Prop) : Prop :=
  federallyRequiredBelt ∧ effectsOrCausesRemovalAlterationDisablement

/-- Section 250.1. Tests regulated helmet compliance for covered commercial transactions. -/
def businessHelmetTransactionProhibited
    (business saleRentalOrOffer coveredHelmet compliesWithStandards : Prop) : Prop :=
  business ∧ saleRentalOrOffer ∧ coveredHelmet ∧ ¬ compliesWithStandards

/-- Section 250.2. Models the reinstallation exception for qualifying equipment. -/
def qualifiesForEquipmentReinstallation
    (sameVehicle removedSolelyForRepairOrMaintenance equipmentWorks : Prop) : Prop :=
  sameVehicle ∧ removedSolelyForRepairOrMaintenance ∧ equipmentWorks

/-- Section 250.3. Models the legal prohibition and statutory exceptions. -/
def airBagInterferenceProhibited
    (removalOrDisablement qualifyingManufacturerDisablement disabilityAdaptation safetyExemption
    : Prop) : Prop :=
  removalOrDisablement ∧ ¬ qualifyingManufacturerDisablement ∧ ¬ disabilityAdaptation ∧ ¬
    safetyExemption

/-- Section 250.4. Models the prohibition using the statutory device classification. -/
def simulatorTransactionProhibited
    (installationSaleLeaseOrPaidProvision coveredSafetyEquipmentSimulator : Prop) : Prop :=
  installationSaleLeaseOrPaidProvision ∧ coveredSafetyEquipmentSimulator

/-- Section 251. Distinguishes the two prohibited classes of conduct by legal classification. -/
def vehicleDetectionInterferenceProhibited
    (radarWarningPlacement qualifyingObjectOrMaterialInterference : Prop) : Prop :=
  radarWarningPlacement ∨ qualifyingObjectOrMaterialInterference

/-- Section 252. Models confiscation in favour of the Société on conviction. -/
def radarWarningDeviceConfiscated
    (convictionUnder252 : Prop) : Prop :=
  convictionUnder252

/-- Section 254. Models the horn requirement for motor vehicles. -/
def motorVehicleHornComplies
    (hasHorn : Prop) : Prop :=
  hasHorn

/-- Section 255. Models the emergency-vehicle rule and exception for compliant anti-theft devices. -/
def specialWarningEquipmentPermitted
    (emergencyVehicle compliantAntiTheftDevice : Prop) : Prop :=
  emergencyVehicle ∨ compliantAntiTheftDevice

/-- Section 256. Models the necessity restriction at covered locations. -/
def hornUseProhibited
    (soundsRoadVehicleHorn coveredLocation necessity : Prop) : Prop :=
  soundsRoadVehicleHorn ∧ coveredLocation ∧ ¬ necessity

/-- Section 257. Models the power to require removal of a noncompliant siren or similar sound device. -/
def officerMayRequireSirenRemoval
    (peaceOfficer unlawfullyInstalledSirenOrSimilarSoundDevice : Prop) : Prop :=
  peaceOfficer ∧ unlawfullyInstalledSirenOrSimilarSoundDevice

/-- Section 257.1. Models applicability of warning requirements with the suspension as a separate fact. -/
def dumpBodyWarningEquipmentRequired
    (coveredHeavyVehicle exceedsPrescribedRaisedHeight applicationSuspended : Prop) : Prop :=
  coveredHeavyVehicle ∧ exceedsPrescribedRaisedHeight ∧ ¬ applicationSuspended

/-- Section 258. Models the compliant exhaust requirement and exception for a non-fuel vehicle. -/
def exhaustRequirementComplies
    (usesFuel compliantExhaust : Prop) : Prop :=
  ¬ usesFuel ∨ compliantExhaust

/-- Section 259. Models the prohibition for sale or offer of noncompliant highway exhausts. -/
def exhaustSaleProhibited
    (saleOrOffer intendedForPublicHighway compliesWithStandards : Prop) : Prop :=
  saleOrOffer ∧ intendedForPublicHighway ∧ ¬ compliesWithStandards

/-- Section 260. Models the prohibition on reducing exhaust effectiveness. -/
def exhaustInterferenceProhibited
    (performsOrCausesOperation cancelsOrReducesEffectiveness : Prop) : Prop :=
  performsOrCausesOperation ∧ cancelsOrReducesEffectiveness

/-- Section 261. Models the wiper and contingent washer requirement. -/
def windshieldEquipmentComplies
    (coveredVehicleWithWindshield frontWiper factoryFittedWasher frontWasher : Prop) : Prop :=
  coveredVehicleWithWindshield → (frontWiper ∧ (factoryFittedWasher → frontWasher))

/-- Section 262. Guards the ordinary exterior-mirror requirements against the archival suspension. -/
def ordinaryExteriorMirrorRequirementApplies
    (coveredMotorVehicle exteriorMirrorRequirementSuspended : Prop) : Prop :=
  coveredMotorVehicle ∧ ¬ exteriorMirrorRequirementSuspended

/-- Section 263. Models required mirrors for motorcycles and mopeds. -/
def motorcycleMirrorsComply
    (secureLeftMirror secureRightMirror : Prop) : Prop :=
  secureLeftMirror ∧ secureRightMirror

/-- Section 264. Models material requirements for glazing and safety partitions. -/
def vehicleGlassComplies
    (transparentGlass materiallyReducedFriabilityAndShattering : Prop) : Prop :=
  transparentGlass ∧ materiallyReducedFriabilityAndShattering

/-- Section 265. Combines regulatory conformity and absence of visibility-reducing material. -/
def windowVisibilityComplies
    (meetsPrescribedStandards noVisibilityReducingMaterial : Prop) : Prop :=
  meetsPrescribedStandards ∧ noVisibilityReducingMaterial

/-- Section 266. Models the prohibition for coatings reducing good visibility. -/
def coatingProhibited
    (coatsOrCausesCoating coveredFrontGlazing reducesVisibilityInsideOrOutside : Prop) : Prop :=
  coatsOrCausesCoating ∧ coveredFrontGlazing ∧ reducesVisibilityInsideOrOutside

/-- Section 267. Models duty to comply with an officer's visibility-clearing order. -/
def mustComplyWithWindowClearingOrder
    (peaceOfficerRequirement obstructingMatterReducesVisibility : Prop) : Prop :=
  peaceOfficerRequirement ∧ obstructingMatterReducesVisibility

end QuebecLaw.HighwaySafety.VehicleSafetyEquipment
