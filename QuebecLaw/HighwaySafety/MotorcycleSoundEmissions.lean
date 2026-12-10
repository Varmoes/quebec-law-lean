namespace QuebecLaw.HighwaySafety.MotorcycleSoundEmissions

inductive VehicleClass where
  | motorcycle
  | moped

inductive Method where
  | constantSpeed
  | variableSpeed
  | idle
  deriving DecidableEq

/-- Section 1. Shared circumstances needed to classify readings as one series. -/
def isMeasurementSeries
    (sameMeter samePremises sameDay sameOfficers similarConditions : Prop) : Prop :=
  sameMeter ∧ samePremises ∧ sameDay ∧ sameOfficers ∧ similarConditions

/-- Section 2. Upper limit in dBA for a statutory vehicle class and measurement method. -/
def soundLimit : VehicleClass → Method → Nat
  | .motorcycle, .idle => 92
  | .motorcycle, _ => 100
  | .moped, .idle => 82
  | .moped, _ => 90

/-- Whole dBA readings that exceed the applicable limit. -/
def exceedsSoundLimit (vehicle : VehicleClass) (method : Method) (readingDba : Nat) : Prop :=
  soundLimit vehicle method < readingDba

/-- Section 3. Select the first feasible statutory measurement method. -/
def selectMethod (canMaintainTarget canIncreaseToTarget : Bool) : Method :=
  if canMaintainTarget then .constantSpeed
  else if canIncreaseToTarget then .variableSpeed
  else .idle

/-- Section 4. Abstract required cooperation after a request by a peace officer. -/
def cooperationComplies (officerRequests vehiclePreparationMet methodRequirementsMet : Prop) :
    Prop :=
  officerRequests → vehiclePreparationMet ∧ methodRequirementsMet

/-- Section 5. Tachometer verification in the constant- and variable-speed methods. -/
def tachometerVerificationComplies
    (method : Method) (compliantExternalUsed externalImpossible vehicleTachometerUsed : Prop) :
    Prop :=
  method ≠ .idle → compliantExternalUsed ∨ (externalImpossible ∧ vehicleTachometerUsed)

/-- Section 6. A motorcycle in neutral has a defined target for the listed cylinder counts. -/
def neutralMotorcycleTargetRpm : Nat → Option Nat
  | 1 | 2 | 6 => some 2500
  | 3 | 4 => some 5000
  | _ => none

/-- Section 6. Target for an automatic motorcycle without a neutral position, or a moped. -/
def automaticOrMopedTargetRpm : VehicleClass → Nat
  | .motorcycle => 4000
  | .moped => 5000

/-- Section 6. Inclusive statutory tolerance around the target. -/
def withinTargetTolerance (target actual : Nat) : Prop :=
  target - 250 ≤ actual ∧ actual ≤ target + 250

/-- Section 7. Measurements require the sound level meter specified in section 9. -/
def soundMeterUseComplies (usedMeterCompliesWithSection9_1 : Prop) : Prop :=
  usedMeterCompliesWithSection9_1

/-- Section 8. Calibration checks immediately before and after a series and during longer series. -/
def calibrationChecksComply
    (seriesMinutes longestGapMinutes : Nat)
    (compliantCalibrator verifiedImmediatelyBefore verifiedImmediatelyAfter : Prop) : Prop :=
  compliantCalibrator ∧ verifiedImmediatelyBefore ∧ verifiedImmediatelyAfter ∧
    (60 < seriesMinutes → longestGapMinutes ≤ 60)

/-- Section 9. Instrument requirements treated as independently established standards. -/
def instrumentsComply
    (meterClassAndStandard meterWeightingsAndPeakStorage calibratorClassAndStandard
     externalTachometerAccuracyAndSensor prohibitedCalibrationDeviceUsed : Prop) : Prop :=
  meterClassAndStandard ∧ meterWeightingsAndPeakStorage ∧ calibratorClassAndStandard ∧
    externalTachometerAccuracyAndSensor ∧ ¬ prohibitedCalibrationDeviceUsed

inductive Instrument where
  | soundLevelMeter
  | calibrator

/-- Section 10. Applicable manufacturer interval or fallback verification interval. -/
def verificationIntervalMonths (instrument : Instrument) (manufacturerInterval : Option Nat) :
    Nat :=
  manufacturerInterval.getD (match instrument with
    | .soundLevelMeter => 24
    | .calibrator => 12)

/-- Section 10. The laboratory requirement also applies when the fallback interval is used. -/
def laboratoryVerificationComplies (instrument : Instrument) (manufacturerInterval : Option Nat)
    (monthsBeforeLastUse : Nat) (traceableCalibrationLaboratory : Prop) : Prop :=
  traceableCalibrationLaboratory ∧
    monthsBeforeLastUse ≤ verificationIntervalMonths instrument manufacturerInterval

end QuebecLaw.HighwaySafety.MotorcycleSoundEmissions
