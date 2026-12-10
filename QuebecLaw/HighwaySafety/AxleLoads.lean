/-! Partial C-24.2, r. 31.1 model. Lengths, heights and widths use millimetres
and loads use kilograms unless specified. -/
namespace QuebecLaw.HighwaySafety.AxleLoads

inductive Edition where
  | fr | en

/-- The archived editions give opposite inequalities in section 26(3). -/
def tractorWheelbase26 : Edition → Nat → Prop
  | .fr, wheelbase => wheelbase ≤ 6200
  | .en, wheelbase => 6200 ≤ wheelbase

inductive FallbackLengthCategory where
  | combination | qualifyingBusOrMotorHome | qualifyingTractor | qualifyingOtherMotorVehicle
  | qualifyingTypeOneSemiTrailer | typeTwoSemiTrailerOrOtherTrailer | typeTwoFullTrailer
  | otherRoadVehicle

def FallbackLengthCategory.limit : FallbackLengthCategory → Nat
  | .combination => 19000
  | .qualifyingBusOrMotorHome => 14000
  | .qualifyingTractor | .qualifyingOtherMotorVehicle | .typeTwoSemiTrailerOrOtherTrailer => 12500
  | .qualifyingTypeOneSemiTrailer => 16200
  | .typeTwoFullTrailer => 14650
  | .otherRoadVehicle => 11000

inductive ExcludedWidthEquipment where
  | mirrorOrLight
  | eligibleCoverOrContainment (left right : Nat)
  | eligibleAuxiliaryEquipment (left right : Nat)
  | publicInfrastructureWorkEquipment
  | hayBaleAutoloader
  | eligibleFarmTrailerWheelsOrSpreader (widthIncludingEquipment : Nat)

def ExcludedWidthEquipment.qualifies : ExcludedWidthEquipment → Prop
  | .mirrorOrLight | .publicInfrastructureWorkEquipment | .hayBaleAutoloader => True
  | .eligibleCoverOrContainment left right | .eligibleAuxiliaryEquipment left right =>
    left ≤ 100 ∧ right ≤ 100
  | .eligibleFarmTrailerWheelsOrSpreader measured => measured ≤ 3750

/-- The wide-tread threshold applies when the two wide-tread tires and axle
rating conditions are satisfied. -/
def trackWidthCompliant (eligibleTwoWideTreadTires : Bool) (measured : Nat) : Prop :=
  (if eligibleTwoWideTreadTires then 2450 else 2500) ≤ measured

/-- Section 35's ordinary classification requirement and the full-trailer exception. -/
def ifClassRequired
    (steeringUniform nonSteeringRequired nonSteeringUniform fullTrailer separateClasses : Prop) :
    Prop :=
  (fullTrailer → separateClasses) ∧
    (¬ fullTrailer → steeringUniform ∧ (nonSteeringRequired → nonSteeringUniform))

inductive RatingClass where
  | e1 | e2OrE3 | other

def maximumAxleLoad (axleClass : RatingClass) (adjustedScheduleLimit tireSum rating : Nat) :
    Nat :=
  let scheduleAndTires := min adjustedScheduleLimit tireSum
  match axleClass with
  | .e1 => min scheduleAndTires (max 5500 rating)
  | .e2OrE3 => min scheduleAndTires (max 11000 rating)
  | .other => scheduleAndTires

inductive SingleWheelAxleClass where
  | e13SelfSteering | e14SelfSteering | otherE4ThroughE20 | outsideE4ThroughE20

def narrowTreadCapApplies (axleClass : SingleWheelAxleClass) (singleWheel nonWideTread : Prop)
    (singleWheelTireWidth : Nat) : Prop :=
  singleWheel ∧ nonWideTread ∧
    match axleClass with
    | .e13SelfSteering => singleWheelTireWidth < 365
    | .e14SelfSteering => singleWheelTireWidth < 385
    | .otherE4ThroughE20 => True
    | .outsideE4ThroughE20 => False

def cappedNarrowTireLoad (sidewallKg nominalTreadMm : Nat) : Nat :=
  min sidewallKg (10 * nominalTreadMm)

def presumedInnerTireLoad (outerLoad : Nat) (contraryLoad : Option Nat) : Nat :=
  contraryLoad.getD outerLoad

/-- Section 21. 23.5 m tridem/type 1 limit and listed dimensions. -/
def tridemTypeOneLengthCompliant
    (correctConfiguration : Prop) (total tractorWheelbase spread trailerLength setback wheelbase overhang : Nat) : Prop :=
  correctConfiguration ∧ total ≤ 23500 ∧ 6600 ≤ tractorWheelbase ∧ tractorWheelbase ≤ 6800 ∧
    2400 ≤ spread ∧ spread ≤ 2800 ∧ trailerLength ≤ 16200 ∧ setback ≤ 2000 ∧ wheelbase ≤ 12000 ∧
    100 * overhang ≤ 35 * wheelbase

/-- Section 22. 25 m dolly combination and dimensional limits including Schedule I input. -/
def typeOneDollyLengthCompliant
    (correctConfiguration : Prop) (total withoutDolly axleSpacing tractorWheelbase trailerLength setback trailerWheelbase scheduleIMax overhang : Nat) : Prop :=
  correctConfiguration ∧ total ≤ 25000 ∧ withoutDolly ≤ 23000 ∧ 3000 ≤ axleSpacing ∧
    tractorWheelbase ≤ 7200 ∧ trailerLength ≤ 16200 ∧ setback ≤ 2000 ∧ trailerWheelbase ≤ scheduleIMax ∧
    100 * overhang ≤ 35 * trailerWheelbase

/-- Section 23. 25 m limit conditional on Type A specifications. -/
def typeADoubleTrainLengthCompliant
    (typeA : Prop) (total : Nat) (qualifiesUnderSharedTrainSpecifications : Prop) : Prop :=
  typeA ∧ total ≤ 25000 ∧ qualifiesUnderSharedTrainSpecifications

/-- Section 24. 27.5 m Type B limit and wheelbase limits including Schedule II input. -/
def typeBDoubleTrainLengthCompliant
    (typeB correctAxleConfigurations spacingAndSpreadsCompliant : Prop) (total tractorWheelbase frontSetback rearSetback boxLength frontWheelbase rearWheelbase scheduleIIMax : Nat) : Prop :=
  typeB ∧ correctAxleConfigurations ∧ spacingAndSpreadsCompliant ∧ total ≤ 27500 ∧
    tractorWheelbase ≤ 6800 ∧ frontSetback ≤ 2000 ∧ rearSetback ≤ 2000 ∧ boxLength ≤ 20000 ∧
    6250 ≤ frontWheelbase ∧ 6250 ≤ rearWheelbase ∧ frontWheelbase + rearWheelbase ≤ scheduleIIMax

/-- Section 25. 25 m Type C limit and federal condition for converter dolly. -/
def typeCDoubleTrainLengthCompliant
    (typeC : Prop) (total : Nat) (sharedTrainSpecifications typeCConverterDolly federalScheduleIV903Compliant : Prop) : Prop :=
  typeC ∧ total ≤ 25000 ∧ sharedTrainSpecifications ∧ (typeCConverterDolly → federalScheduleIV903Compliant)

/-- Section 26. 25 m vehicle transporter and bilingual tractor wheelbase thresholds. -/
def typeOneVehicleTransportLengthCompliant
    (edition : Edition) (typeOneVehicleTransport otherSpecificationsMet : Prop) (total unloadedWithoutExtensions tractorAxleSpacing tractorWheelbase : Nat) : Prop :=
  typeOneVehicleTransport ∧ total ≤ 25000 ∧ unloadedWithoutExtensions ≤ 23000 ∧
    3000 ≤ tractorAxleSpacing ∧ tractorWheelbase26 edition tractorWheelbase ∧ otherSpecificationsMet

/-- Section 27. 25 m Type 2 transporter and towing-vehicle dimensions. -/
def typeTwoVehicleOrBoatLengthCompliant
    (qualifyingTypeTwoTransport otherSpecificationsMet : Prop) (total unloadedWithoutExtensions towingLength towingOverhang towingOverhangWithoutCargoAndExtensions : Nat) : Prop :=
  qualifyingTypeTwoTransport ∧ total ≤ 25000 ∧ unloadedWithoutExtensions ≤ 23000 ∧ towingLength ≤ 12500 ∧
    towingOverhang ≤ 4600 ∧ towingOverhangWithoutCargoAndExtensions ≤ 4000 ∧ otherSpecificationsMet

/-- Section 28. Fallback limits for combinations and component categories. -/
def fallbackLengthCompliant
    (fallbackApplies : Prop) (category : FallbackLengthCategory) (measured : Nat) : Prop :=
  fallbackApplies ∧ measured ≤ category.limit

/-- Section 29. Enumerated exclusions with factual conditions and numeric protrusion limits. -/
def widthExcluded
    (equipment : ExcludedWidthEquipment) : Prop :=
  equipment.qualifies

/-- Section 30. 2.6 m width and three statutory eligibility routes. -/
def trailerWidthCompliant
    (measured : Nat) (allAxlesMeetTrackWidth stepDeckAndCargoQualify : Prop) (ponyOrTypeTwo : Prop) (grossRatingKg : Nat) : Prop :=
  measured ≤ 2600 ∧ (allAxlesMeetTrackWidth ∨ stepDeckAndCargoQualify ∨ (ponyOrTypeTwo ∧
    grossRatingKg < 10000))

/-- Section 31. 3.75 m for qualifying unloaded grain trailers off autoroutes, 2.6 m otherwise. -/
def farmTrailerWidthCompliant
    (farmerOwned : Prop) (qualifies : Bool) (measured : Nat) : Prop :=
  farmerOwned ∧ measured ≤ (if qualifies then 3750 else 2600)

/-- Section 32. 7.5 m width for qualifying farm machines off autoroutes. -/
def farmMachineWidthCompliant
    (qualifyingMachine offAutoroute : Prop) (measured : Nat) : Prop :=
  qualifyingMachine ∧ offAutoroute ∧ measured ≤ 7500

/-- Section 33. Default 2.5 m trailer or 2.6 m other width. -/
def residualWidthCompliant
    (trailerOrSemiTrailer : Bool) (otherwiseUnspecified : Prop) (measured : Nat) : Prop :=
  otherwiseUnspecified ∧ measured ≤ (if trailerOrSemiTrailer then 2500 else 2600)

/-- Section 34. 4.15 m base height, 4.3 m for eligible transporters with unloaded-height limit. -/
def heightCompliant
    (height unloadedHeight : Nat) (compliesWith26Or27 : Prop) : Prop :=
  height ≤ 4150 ∨ (height ≤ 4300 ∧ unloadedHeight ≤ 4150 ∧ compliesWith26Or27)

/-- Section 35. Single steering/non-steering classifications, common axis and full-trailer treatment. -/
def axleClassificationCompliant
    (steeringClassUniform nonSteeringClassRequired nonSteeringClassUniform commonAxisWheelsIncluded isTypeOneOrTwoFullTrailer separateFrontAndRearClasses : Prop) : Prop :=
  commonAxisWheelsIncluded ∧
    (ifClassRequired steeringClassUniform nonSteeringClassRequired nonSteeringClassUniform isTypeOneOrTwoFullTrailer separateFrontAndRearClasses)

/-- Section 36. Tandem or tridem class preserved under conditions for raised or unloaded axles. -/
def raisedAxleGroupRetainsClass
    (snowOrIceOffBridgeOrOverpass uphillTractionIssueOrStarting hazardLightsOn eachAxleWithinRatingAndTireLoads geometryCompliant : Prop) (speedKmh : Nat) : Prop :=
  snowOrIceOffBridgeOrOverpass ∧ uphillTractionIssueOrStarting ∧ speedKmh < 60 ∧ hazardLightsOn ∧
    eachAxleWithinRatingAndTireLoads ∧ geometryCompliant

/-- Section 37. Cab display, separate unloadable axle readings and 5% maximum error. -/
def weighingDisplayCompliant
    (insideCab axleOrGroupLoadShown eachUnloadableAxleDisplayedSeparately : Prop) (errorBasisPoints : Nat) : Prop :=
  insideCab ∧ axleOrGroupLoadShown ∧ eachUnloadableAxleDisplayedSeparately ∧ errorBasisPoints ≤ 500

/-- Section 38. Classification and mass omit the dolly if it has no attached semi-trailer. -/
def classCalculatedWithoutDolly
    (tractorSemiTrailerDollyCombination coupledToDolly : Prop) : Prop :=
  tractorSemiTrailerDollyCombination ∧ ¬ coupledToDolly

/-- Section 39. Minimum of adjusted schedule and tire limits with E.1–E.3 rated cap, plus tire exceptions. -/
def loadCompliant
    (axleClass : RatingClass) (adjustedScheduleLimit tireSum rating measured : Nat) : Prop :=
  measured ≤ maximumAxleLoad axleClass adjustedScheduleLimit tireSum rating

/-- Section 40. Normal-period cap during thaw, rain, erosion or flooding, with FR/EN towing distinction. -/
def keepsNormalAxleLoad
    (edition : Edition) (adversePeriod singleUnloadedEligibleVehicle onTowPlatform towed : Prop) : Prop :=
  adversePeriod ∧ singleUnloadedEligibleVehicle ∧ (onTowPlatform ∨ (edition = .fr ∧ towed))

end QuebecLaw.HighwaySafety.AxleLoads
