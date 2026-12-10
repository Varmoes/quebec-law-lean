namespace QuebecLaw.HighwaySafety.VehicleDimensions

/-- All distances are in millimetres, supplied from the applicable measurement rules. -/
abbrev Millimetres := Nat

/-- Section 1. Firefighting vehicles are outside the regulation. -/
def regulationApplies (codeVehicleOrCombination designedToFightFires : Prop) : Prop :=
  codeVehicleOrCombination ∧ ¬ designedToFightFires

/-- Section 2. Axle spread measures between the centres of the extreme axles. -/
def axleSpread (foremostCentre rearmostCentre : Millimetres) : Millimetres :=
  rearmostCentre - foremostCentre

/-- Section 2. Longitudinal coordinates increase from the front toward the rear. -/
def boxLength (frontCargo frontCarrier rearCargo rearOfCombination : Millimetres) :
    Millimetres :=
  max rearCargo rearOfCombination - min frontCargo frontCarrier

/-- Section 3. Each candidate is an applicable maximum for the same dimension or load. -/
def highestApplicableLimit (first : Nat) (others : List Nat) : Nat :=
  others.foldl max first

/-- Section 4. The dimensional standard is assessed with the general measurement principles. -/
def divisionStandardMet (dimensionMeasuredUnderGeneralRules withinDivisionLimit : Prop) : Prop :=
  dimensionMeasuredUnderGeneralRules ∧ withinDivisionLimit

/-- Section 5. For the listed bumpers and mirrors, the threshold is strict. -/
def frontAccessoryExcluded (listedAccessory : Prop) (frontProjection : Millimetres) : Prop :=
  listedAccessory ∧ frontProjection < 300

/-- Section 6. Trailer auxiliary equipment at either end must leave cargo volume unchanged. -/
def auxiliaryEquipmentExcluded (atTrailerOrSemiTrailerEnd increasesCargoVolume : Prop) : Prop :=
  atTrailerOrSemiTrailerEnd ∧ ¬ increasesCargoVolume

/-- Section 7. Projection above 1.9 m, lower profile, and folded projection. -/
def aerodynamicSystemExcluded (rearFlexibleFoldingSystem lowerProfileWithinVirtualLine : Prop)
    (extendedProjectionAbove1900 foldedProjection : Millimetres) : Prop :=
  rearFlexibleFoldingSystem ∧ extendedProjectionAbove1900 ≤ 1520 ∧
    lowerProfileWithinVirtualLine ∧ foldedProjection ≤ 305

/-- Section 8. Rear-facing winch and cable assembly behind the cab. -/
def hoistExcluded (qualifyingHoist jibCentred : Prop)
    (overallLength turnCentreToHoistRear foldedJibOffset : Millimetres) : Prop :=
  qualifyingHoist ∧ jibCentred ∧ overallLength ≤ 14000 ∧
    turnCentreToHoistRear ≤ 5150 ∧ foldedJibOffset ≤ 900

/-- Section 9. Front plough equipment on a qualifying public infrastructure removal vehicle. -/
def snowEquipmentExcluded (frontEquipment qualifyingRemovalUse twoFrontSteeringAxles
    twoRearAxles : Prop) (overallLength : Millimetres) : Prop :=
  frontEquipment ∧ qualifyingRemovalUse ∧ twoFrontSteeringAxles ∧ twoRearAxles ∧
    overallLength ≤ 15000

/-- Section 10. Effective rear overhang exclusion only. -/
def impactAttenuatorExcluded (rearImpactAttenuator busOrMotorHome protectionUse
    partOfCombination : Prop) : Prop :=
  rearImpactAttenuator ∧ ¬ busOrMotorHome ∧ protectionUse ∧ ¬ partOfCombination

/-- Section 11. A specific contrary rule displaces these defaults. -/
def includeCombinationEquipment (listedEquipment specificExclusion : Prop) : Prop :=
  listedEquipment ∧ ¬ specificExclusion

def includeCargoInDimension (totalLengthWidthOrHeight trailerOrSemiTrailerLength
    specificExclusion : Prop) : Prop :=
  totalLengthWidthOrHeight ∧ ¬ trailerOrSemiTrailerLength ∧ ¬ specificExclusion

/-- Section 12. Exemption applies where the effective turn centre cannot be determined. -/
def setbackWheelbaseAndOverhangLimitsInapplicable
    (rearAxleGroupAllSteerable turnCentreIndeterminable : Prop) : Prop :=
  rearAxleGroupAllSteerable ∧ turnCentreIndeterminable

/-- Section 13. Classification of a motor vehicle outside a combination. -/
inductive SingleVehicleKind where
  | articulatedBus
  | busOrMotorHome
  | other

def singleVehicleLimit (kind : SingleVehicleKind) (rearOverhang : Millimetres) : Millimetres :=
  match kind with
  | .articulatedBus => 19000
  | .busOrMotorHome => if rearOverhang ≤ 4000 then 14000 else 11000
  | .other => if rearOverhang ≤ 4000 then 12500 else 11000

def articulatedBusRackExcluded (rackWithCargoFrontProjection : Millimetres) : Prop :=
  rackWithCargoFrontProjection ≤ 1000

/-- Sections 14–15. Measurements of the listed single trailer combinations. -/
structure SingleTrailerMeasurements where
  overallLength : Millimetres
  towingVehicleLength : Millimetres
  trailerDeviceSetback : Millimetres
  towingRearOverhang : Millimetres
  trailerLength : Millimetres
  trailerRearOverhang : Millimetres
  boxLength : Millimetres

def fullTrailerLimit (typeTwo : Bool) : Millimetres :=
  if typeTwo then 14650 else 12500

def SingleTrailerMeasurements.commonLimits (m : SingleTrailerMeasurements) : Prop :=
  m.overallLength ≤ 23000 ∧ m.towingVehicleLength ≤ 12500 ∧
    m.towingRearOverhang ≤ 4000 ∧ m.boxLength ≤ 20000

def singleFullTrailerCompliant (m : SingleTrailerMeasurements) (typeTwo : Bool) : Prop :=
  m.commonLimits ∧ m.trailerDeviceSetback ≤ 1800 ∧ m.trailerLength ≤ fullTrailerLimit typeTwo

/-- Section 15. The archived FR and EN classifications of exemption are kept separate. -/
inductive Edition where
  | french
  | english

def setbackExempt (edition : Edition) (isTowTruck isTowingVehicle : Prop) : Prop :=
  match edition with
  | .french => isTowTruck
  | .english => isTowingVehicle

def singleOtherTrailerCompliant (m : SingleTrailerMeasurements)
    (setbackException : Prop) : Prop :=
  m.commonLimits ∧ (setbackException ∨ m.trailerDeviceSetback ≤ 1800) ∧
    m.trailerLength ≤ 12500 ∧ m.trailerRearOverhang ≤ 4000

/-- Sections 16–18. Geometry common to the identified tractor–semi-trailer classes. -/
structure TractorSemiMeasurements where
  overallLength : Millimetres
  tractorInteraxleSpacing : Millimetres
  tractorWheelbase : Millimetres
  semiLength : Millimetres
  kingpinSetback : Millimetres
  semiWheelbase : Millimetres
  semiRearOverhang : Millimetres

def TractorSemiMeasurements.commonLimits (m : TractorSemiMeasurements)
    (tractorWheelbaseMax : Millimetres) : Prop :=
  m.overallLength ≤ 23000 ∧ 3000 ≤ m.tractorInteraxleSpacing ∧
    m.tractorWheelbase ≤ tractorWheelbaseMax ∧ m.semiLength ≤ 16200 ∧
    m.kingpinSetback ≤ 2000 ∧ 100 * m.semiRearOverhang ≤ 35 * m.semiWheelbase

def loweredSemiCompliant (m : TractorSemiMeasurements) : Prop := m.commonLimits 6200

def forkliftSemiCompliant (m : TractorSemiMeasurements) (forkliftCentred : Prop)
    (overhangWithForklift forkliftWidth : Millimetres) : Prop :=
  m.commonLimits 6200 ∧ m.semiWheelbase ≤ 12500 ∧ forkliftCentred ∧
    100 * overhangWithForklift ≤ 42 * m.semiWheelbase ∧ forkliftWidth ≤ 2100

def otherTypeOneSemiCompliant (m : TractorSemiMeasurements)
    (scheduleOneLimit : Millimetres) : Prop :=
  m.commonLimits 7200 ∧ m.semiWheelbase ≤ scheduleOneLimit

/-- Section 19. The combination carries two trailers with independently classified limits. -/
def farmCombinationCompliant (overall firstLength secondLength : Millimetres)
    (firstTypeTwo secondTypeTwo : Bool) : Prop :=
  overall ≤ 23000 ∧ firstLength ≤ fullTrailerLimit firstTypeTwo ∧
    secondLength ≤ fullTrailerLimit secondTypeTwo

/-- Section 20. Unit lengths include coupling devices. -/
def saddleBackCombinationCompliant (overall : Millimetres) (lengths : List Millimetres) : Prop :=
  overall ≤ 23000 ∧ lengths.length ≤ 4 ∧ ∀ length ∈ lengths, length ≤ 12500

end QuebecLaw.HighwaySafety.VehicleDimensions
