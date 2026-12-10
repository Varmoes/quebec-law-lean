namespace QuebecLaw.HighwaySafety.VehicleStandards

/-- Section 268. Odometer and speedometer duty. -/
def vehicleInstrumentsComply (motorVehicle exemptSmallMotorcycleOrMoped odometer speedometer : Prop) : Prop :=
  motorVehicle ∧ ¬ exemptSmallMotorcycleOrMoped → odometer ∧ speedometer

/-- Section 269. Original bumper attachment. -/
def originalBumpersComply (originalBumpers securelyAttachedAtDesignedPoint : Prop) : Prop :=
  originalBumpers → securelyAttachedAtDesignedPoint

/-- Section 270. Tires must conform to regulation. -/
def vehicleTiresComply (roadVehicle regulationCompliantTires : Prop) : Prop :=
  roadVehicle → regulationCompliantTires

/-- Section 271. Sale of tires for use on public highways. -/
def tireSaleComplies (soldOrOfferedForPublicHighwayUse meetsRegulation : Prop) : Prop :=
  soldOrOfferedForPublicHighwayUse → meetsRegulation

/-- Section 272. Detachable mudguards and exceptions. -/
def detachableMudguardsRequired (coveredMotorVehicleOrCombination permanentMudguardsInsufficient farmMachineWithoutOriginalMudguards qualifyingConstructionTrailer : Prop) : Prop :=
  coveredMotorVehicleOrCombination ∧ permanentMudguardsInsufficient ∧ ¬ farmMachineWithoutOriginalMudguards ∧ ¬ qualifyingConstructionTrailer

/-- Section 272.1. Exemption for tractors protected by trailer. -/
def tractorTruckExempt (tractorTruck drawingTrailerOrSemiTrailer adequateRearProjectionProtection : Prop) : Prop :=
  tractorTruck ∧ drawingTrailerOrSemiTrailer ∧ adequateRearProjectionProtection

/-- Section 273. Maximum unloaded clearance. -/
def detachableMudguardClearanceComplies (unloadedClearanceMm : Nat) : Prop :=
  unloadedClearanceMm ≤ 350

/-- Section 274. Warning sign for slow and animal-drawn vehicles. -/
def warningSignRequired (animalDrawn designedForLessThan40Kph : Prop) : Prop :=
  animalDrawn ∨ designedForLessThan40Kph

/-- Section 274.1. Guarded future equipment and operation duties. -/
def accessibleTransportDutyApplies (verifiedCommencement owner prescribedVehicleUse : Prop) : Prop :=
  verifiedCommencement ∧ owner ∧ prescribedVehicleUse

/-- Section 274.2. Supply restrictions for electric bicycle conversion motors. -/
def bicycleConversionMotorSupplyComplies (qualifyingSupplyOrOfferForValue federalStandardIfInstalledAsDirected enablingSwitchOrThreeKphCutoff shaftOutputAndSpeedLabel : Prop) : Prop :=
  qualifyingSupplyOrOfferForValue → federalStandardIfInstalledAsDirected ∧ enablingSwitchOrThreeKphCutoff ∧ shaftOutputAndSpeedLabel

/-- Section 274.3. Supply of equipment exceeding original moped specifications. -/
def mopedModificationSupplyProhibited (saleLeaseAvailabilityOrOffer equipmentDesignedToExceedOriginalPowerOrSpeed : Prop) : Prop :=
  saleLeaseAvailabilityOrOffer ∧ equipmentDesignedToExceedOriginalPowerOrSpeed

/-- Section 275. Owner offence under listed equipment rules. -/
def bumperMudguardOrSignOffence (roadVehicleOwner failsSection269Or272Through274 : Prop) : Prop :=
  roadVehicleOwner ∧ failsSection269Or272Through274

/-- Section 275.1. Owner or driver offence under s. 239.1. -/
def section239point1Offence (roadVehicleOwnerOrDriver contravenes239point1 : Prop) : Prop :=
  roadVehicleOwnerOrDriver ∧ contravenes239point1

/-- Section 275.1.1. Firefighter offence under s. 239.1.1. -/
def firefighterSection239point1point1Offence (firefighter contravenes239point1point1 : Prop) : Prop :=
  firefighter ∧ contravenes239point1point1

/-- Section 276. Bicycle owner and cyclist offences. -/
def bicycleEquipmentOffence (owner failsListedOwnerEquipmentDuty cyclist requiredReflectorMissing noQualifyingAnkleBandsOrShoes : Prop) : Prop :=
  (owner ∧ failsListedOwnerEquipmentDuty) ∨ (cyclist ∧ requiredReflectorMissing ∧ noQualifyingAnkleBandsOrShoes)

/-- Section 276.1. Non-motorized scooter equipment offence. -/
def nonMotorizedScooterOffence (nonMotorizedScooterOwner contravenes247 : Prop) : Prop :=
  nonMotorizedScooterOwner ∧ contravenes247

/-- Section 277. Offence under s. 238 second paragraph. -/
def section238Offence (contravenesSecondParagraph238 : Prop) : Prop :=
  contravenesSecondParagraph238

/-- Section 278. Owner offence under s. 213. -/
def section213OwnerOffence (roadVehicleOwner contravenes213 : Prop) : Prop :=
  roadVehicleOwner ∧ contravenes213

/-- Section 280. Owner offence under s. 236. -/
def section236OwnerOffence (roadVehicleOwner failsSection236Requirements : Prop) : Prop :=
  roadVehicleOwner ∧ failsSection236Requirements

/-- Section 281. White or green light and section 256 offences. -/
def lightingOffence (whiteHeadlightContravention224 contravenes256 greenRotatingLightContravention226point1 : Prop) : Prop :=
  whiteHeadlightContravention224 ∨ contravenes256 ∨ greenRotatingLightContravention226point1

/-- Section 281.1. Lighting and visibility defects. -/
def driverVisibilityOffence (drivesRoadVehicle noncompliantLightsUnder237secondParagraph windshieldOrWindowsHinderVisibility : Prop) : Prop :=
  drivesRoadVehicle ∧ (noncompliantLightsUnder237secondParagraph ∨ windshieldOrWindowsHinderVisibility)

/-- Section 281.2. Noncompliant front glazing coating. -/
def frontWindowCoatingOffence (drivesRoadVehicle windshieldOrFrontSideWindowsCoated coatingFailsSection265Standards : Prop) : Prop :=
  drivesRoadVehicle ∧ windshieldOrFrontSideWindowsCoated ∧ coatingFailsSection265Standards

/-- Section 281.3. Driver or firefighter offence under s. 239.2. -/
def section239point2Offence (driverOrApplicableFirefighter contravenesFirstParagraph239point2 : Prop) : Prop :=
  driverOrApplicableFirefighter ∧ contravenesFirstParagraph239point2

/-- Section 282. Vehicle-owner equipment and low-speed vehicle offences. -/
def listedOwnerEquipmentOffence (vehicleOwner failsListedSections lowSpeedVehicleOwner failsRuleUnder214point0point2 : Prop) : Prop :=
  (vehicleOwner ∧ failsListedSections) ∨ (lowSpeedVehicleOwner ∧ failsRuleUnder214point0point2)

/-- Section 282.1. Farm vehicle and escort offence. -/
def farmVehicleEquipmentOffence (coveredDriverOwnerOrEscort violatesRegulatoryOffenceUnder621point20point5 : Prop) : Prop :=
  coveredDriverOwnerOrEscort ∧ violatesRegulatoryOffenceUnder621point20point5

/-- Section 283. Special permit offence under s. 228. -/
def specialPermitOffence (specialPermitHolder contravenes228 : Prop) : Prop :=
  specialPermitHolder ∧ contravenes228


/-- Section 272. Construction trailer dimensional exception, using a single length unit. -/
def constructionTrailerException
    (definedConstructionTrailer floorCoversTireTread : Prop) (overhang floorHeight : Nat) : Prop :=
  definedConstructionTrailer ∧ floorCoversTireTread ∧ 0 < floorHeight ∧
    3 * floorHeight ≤ overhang

/-- Statutory fine bands used by sections 275–283, in whole dollars. -/
inductive FineBand where
  | equipment30to60
  | cycle80to100
  | owner60to100
  | general100to200
  | greenLight175to525
  | farm60to180
  | farm120to360
  | farm240to720
  deriving DecidableEq

def fineBounds : FineBand → Nat × Nat
  | .equipment30to60 => (30, 60)
  | .cycle80to100 => (80, 100)
  | .owner60to100 => (60, 100)
  | .general100to200 => (100, 200)
  | .greenLight175to525 => (175, 525)
  | .farm60to180 => (60, 180)
  | .farm120to360 => (120, 360)
  | .farm240to720 => (240, 720)

end QuebecLaw.HighwaySafety.VehicleStandards
