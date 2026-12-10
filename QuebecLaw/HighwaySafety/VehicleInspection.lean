namespace QuebecLaw.HighwaySafety.VehicleInspection

abbrev FineBounds := Nat × Nat

/-- Section 283.0.1. Statutory fine range upon a proven contravention of section 228.1. -/
def section283_0_1Fine (violated228_1 : Bool) : Option FineBounds :=
  if violated228_1 then some (100, 200) else none

/-- Sections 283.1 and 283.2. The alternatives are legally classified contraventions. -/
def section283_1Fine (listedContravention ownerOfSection258NoncompliantVehicle : Bool) :
    Option FineBounds :=
  if listedContravention || ownerOfSection258NoncompliantVehicle then some (200, 300) else none

def section283_2Fine (contraventionOf226_2
    firefighterOrTowDriverContravenedRegulationUnder226_2 : Bool) : Option FineBounds :=
  if contraventionOf226_2 || firefighterOrTowDriverContravenedRegulationUnder226_2
  then some (200, 300)
  else none

inductive EquipmentContravention284 where
  | ordinaryListedContravention
  | heavyVehicleOwnerSection250
  | section251
  deriving DecidableEq

/-- Section 284. Liability classes retain their separately stated ranges. -/
def section284Fine : EquipmentContravention284 → FineBounds
  | .ordinaryListedContravention => (200, 300)
  | .heavyVehicleOwnerSection250 => (350, 1050)
  | .section251 => (500, 1000)

inductive EquipmentContravention285 where
  | ordinaryListedOwnerContravention
  | heavyVehicleOwnerOrOperatorSection244
  deriving DecidableEq

/-- Sections 285 and 285.1. Heavy-vehicle owner and operator rules are class-specific. -/
def section285Fine : EquipmentContravention285 → FineBounds
  | .ordinaryListedOwnerContravention => (200, 300)
  | .heavyVehicleOwnerOrOperatorSection244 => (350, 1050)

def section285_1Fine (heavyVehicleOwnerOrOperatorViolates257_1 : Bool) : Option FineBounds :=
  if heavyVehicleOwnerOrOperatorViolates257_1 then some (350, 1050) else none

inductive EquipmentContravention286 where
  | ordinaryListedContravention
  | bicycleListedContravention
  | heavyVehicleOwnerSection211
  deriving DecidableEq

/-- Sections 286 to 287.2. Range selection assumes a proven, legally classified offence. -/
def section286Fine : EquipmentContravention286 → FineBounds
  | .ordinaryListedContravention => (600, 2000)
  | .bicycleListedContravention => (80, 100)
  | .heavyVehicleOwnerSection211 => (700, 2100)

def section287Fine (ownerOfSection229NoncompliantVehicle : Bool) : Option FineBounds :=
  if ownerOfSection229NoncompliantVehicle then some (600, 2000) else none

def section287_1Fine (legalPerson : Bool) : FineBounds :=
  if legalPerson then (600, 2000) else (500, 1000)

inductive EquipmentContravention287_2 where
  | section250_2 | section250_3 | section250_4
  deriving DecidableEq

def section287_2Fine : EquipmentContravention287_2 → FineBounds
  | .section250_3 => (300, 600)
  | .section250_2 | .section250_4 => (3000, 9000)

/-- Section 288. The definition applies for purposes of the title. -/
def limitedAccessHighway (publicHighway onlySpecialEntrancesAndExits : Prop) : Prop :=
  publicHighway ∧ onlySpecialEntrancesAndExits

inductive DeemedBicycleType where
  | nonmotorizedScooter | adultTricycle | other

def deemedBicycleForTitle : DeemedBicycleType → Bool
  | .other => false
  | _ => true

/-- Section 289. The meaning assigned by ministerial order depends on Gazette publication. -/
def assignedSignMeaningGoverns (ministerialOrder gazettePublished : Prop) : Prop :=
  ministerialOrder ∧ gazettePublished

def dutyToComplyWithManual (managesOrMaintainsPublicHighway manualMarksStandardMandatory :
    Prop) : Prop :=
  managesOrMaintainsPublicHighway ∧ manualMarksStandardMandatory

def ministerMayRemoveNonconformingSign (signNonconformingToManual : Prop) : Prop :=
  signNonconformingToManual

/-- Section 289.1. The classification is limited to a legally recognized road sign or signal. -/
def roadSignExcludedFromBusinessPractice (roadSignOrSignal : Prop) : Prop :=
  roadSignOrSignal

structure HighwayRestrictionFacts where
  responsibleForMaintenance : Prop
  appropriateSignsOrSignals : Prop
  municipality : Prop
  bylawOrAuthorizedOrdinance : Prop
  ministerApproval : Prop
  emergency : Prop

/-- Common authority prerequisites in sections 291, 292.1 and 293.1. -/
def highwayRestrictionProcedureMet (facts : HighwayRestrictionFacts) : Prop :=
  facts.responsibleForMaintenance ∧ facts.appropriateSignsOrSignals ∧
    (facts.municipality →
      facts.bylawOrAuthorizedOrdinance ∧ (facts.ministerApproval ∨ facts.emergency))

/-- Section 291. Classified heavy-vehicle access limitation and express permit exception. -/
def heavyVehicleDrivingProhibited (validRestrictedHighway applicableHeavyVehicle
    specialPermitExpresslyAllowsAccess : Prop) : Prop :=
  validRestrictedHighway ∧ applicableHeavyVehicle ∧ ¬ specialPermitExpresslyAllowsAccess

/-- Section 291.1. The exception requires a signed partial removal and necessary entry. -/
def localServiceAccessPermitted (signedPartialRemoval statutoryDestinationPurpose
    cannotReachWithoutEntering : Prop) : Prop :=
  signedPartialRemoval ∧ statutoryDestinationPurpose ∧ cannotReachWithoutEntering

/-- Sections 292 and 292.0.1. A sign triggers the brake check or slow-lane duty. -/
def brakeVerificationRequired (heavyVehicle signRequiresStopAtVerificationArea : Prop) :
    Prop :=
  heavyVehicle ∧ signRequiresStopAtVerificationArea

def slowLaneUseRequired (slowVehicle properlyDesignatedLane : Prop) : Prop :=
  slowVehicle ∧ properlyDesignatedLane

/-- Section 292.1. The restriction concerns vehicles over prescribed mass without
the prescribed braking system. Highway maintenance or utility work supplies the exception. -/
def massAndBrakeRestrictionApplies (validRestriction exceedsLoadedMass notEquippedAsPrescribed
    usedForHighwayMaintenanceOrUtilityWork : Prop) : Prop :=
  validRestriction ∧ exceedsLoadedMass ∧ notEquippedAsPrescribed ∧
    ¬ usedForHighwayMaintenanceOrUtilityWork

/-- Section 293. Event authority and prohibition during the period specified by the maintainer. -/
def eventTrafficRestrictionAuthorized (responsibleForMaintenance properSignsOrSignals
    exceptionalOrSportingEvent periodSpecified : Prop) : Prop :=
  responsibleForMaintenance ∧ properSignsOrSignals ∧ exceptionalOrSportingEvent ∧
    periodSpecified

def eventRestrictionProhibitsDriving (validSignedRestriction activeDuringPeriod
    vehicleCovered : Prop) : Prop :=
  validSignedRestriction ∧ activeDuringPeriod ∧ vehicleCovered

/-- Section 293.1. Safety restriction and the public-works exception. -/
def safetyRestrictionProhibitsDriving (validSignedSafetyRestriction vehicleCovered
    usedForHighwayMaintenanceOrUtilityWork : Prop) : Prop :=
  validSignedSafetyRestriction ∧ vehicleCovered ∧ ¬ usedForHighwayMaintenanceOrUtilityWork

/-- Section 293.2. Municipalities exercise the low-speed restriction power by by-law. -/
def lowSpeedRestrictionAuthorized (responsibleForMaintenance properSigns safetyReasons
    municipality bylaw : Prop) : Prop :=
  responsibleForMaintenance ∧ properSigns ∧ safetyReasons ∧ (municipality → bylaw)

def lowSpeedRestrictionProhibitsDriving (validLowSpeedRestriction lowSpeedVehicle : Prop) :
    Prop :=
  validLowSpeedRestriction ∧ lowSpeedVehicle

/-- Sections 294–294.1. Proper signs are required at the stated places. -/
def intersectionSignsRequired (responsibleForMaintenance atIntersection : Prop) : Prop :=
  responsibleForMaintenance ∧ atIntersection

def schoolZoneSignsRequired (responsibleForMaintenance beginningAndEndOfSchoolZone : Prop) :
    Prop :=
  responsibleForMaintenance ∧ beginningAndEndOfSchoolZone

def schoolZoneEstablishedBySigns (properSchoolZoneSignsInstalled : Prop) : Prop :=
  properSchoolZoneSignsInstalled

def detectionSystemSignsRequired (responsibleForMaintenance systemUsedToMonitorHighwayRules :
    Prop) : Prop :=
  responsibleForMaintenance ∧ systemUsedToMonitorHighwayRules

inductive HighwaySignPurpose where
  | trafficStops | prohibitUTurn | crossings | reservedLanes | cyclingInCycleLane
  | cyclingInVehicleOrPedestrianArea | exemptRailCrossing | horseRiding | stoppingOrParking
  | accessibleParking | electricCharging
  deriving DecidableEq

/-- Section 295. A classified listed traffic measure can be implemented with proper signs. -/
def trafficSignMeasureAuthorized (responsibleForMaintenance properSign : Prop)
    (_purpose : HighwaySignPurpose) : Prop :=
  responsibleForMaintenance ∧ properSign

end QuebecLaw.HighwaySafety.VehicleInspection
