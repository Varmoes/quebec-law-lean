namespace QuebecLaw.HighwaySafety.VehicleLoadSchedules

private def wheelbaseLimit (bands : List (Nat × Nat)) (tractorWheelbaseMm : Nat) : Option Nat :=
  (bands.find? fun (upper, _) => tractorWheelbaseMm ≤ upper).map Prod.snd

/-- Schedule I. Millimetre inputs and outputs, with upper-inclusive table bands. -/
def maximumSemiTrailerWheelbase (tractorWheelbaseMm : Nat) : Option Nat :=
  wheelbaseLimit
    [(6200, 12500), (6300, 12470), (6400, 12400), (6500, 12330), (6600, 12270),
     (6700, 12200), (6800, 12130), (6900, 12070), (7000, 12000), (7100, 11930), (7200, 11870)]
    tractorWheelbaseMm

/-- Schedule II. Millimetre limit for the sum of wheelbases in a Type B double train. -/
def maximumTypeBDoubleTrainWheelbaseSum (tractorWheelbaseMm : Nat) : Option Nat :=
  wheelbaseLimit
    [(6200, 17000), (6300, 16530), (6400, 16440), (6500, 16360), (6600, 16270),
     (6700, 16190), (6800, 16100)]
    tractorWheelbaseMm

inductive AxleClass
  | e1 | e2 | e3 | e4 | e5 | e6 | e7 | e8 | e9 | e10
  | e11 | e12 | e13 | e14 | e15 | e16 | e17 | e18 | e19 | e20
  deriving DecidableEq

/-- Schedule III. First component for normal periods, second for adverse periods, in kg. -/
def axleLoadLimits : AxleClass → Nat × Nat
  | .e1 => (9000, 9000)
  | .e2 => (16000, 16000)
  | .e3 => (15000, 15000)
  | .e4 | .e5 | .e11 | .e15 => (10000, 8000)
  | .e6 | .e12 | .e16 => (18000, 15500)
  | .e7 => (13500, 11000)
  | .e8 => (21000, 18000)
  | .e9 => (24000, 21000)
  | .e10 | .e18 | .e19 => (26000, 22000)
  | .e13 => (32000, 27500)
  | .e14 => (34000, 29500)
  | .e17 => (23000, 20000)
  | .e20 => (28000, 24000)

def maximumAxleLoad (axleClass : AxleClass) (thawRainErosionOrFlooding : Bool) : Nat :=
  let (normal, adverse) := axleLoadLimits axleClass
  if thawRainErosionOrFlooding then adverse else normal

private def distanceAdjustedLimit (distanceMm thresholdMm belowBaseKg atOrAboveKg : Nat) : Nat :=
  if distanceMm < thresholdMm then
    belowBaseKg - 1000 * ((thresholdMm - distanceMm) / 500)
  else atOrAboveKg

/-- Schedule IV classes V.1–V.17. The distance is the measurement prescribed for
    the specific class. Remaining classes have no result in this partial model. -/
def loadedMassLimit (classNumber distanceMm : Nat) : Option Nat :=
  match classNumber with
  | 1 => some 17250
  | 2 => some 28500
  | 3 => some 25250
  | 4 => some (distanceAdjustedLimit distanceMm 3000 31000 32000)
  | 5 => some 23500
  | 6 => some 25500
  | 7 => some 35500
  | 8 | 10 => some (distanceAdjustedLimit distanceMm 8000 42500 43500)
  | 9 => some (distanceAdjustedLimit distanceMm 4000 40500 41500)
  | 11 => some (distanceAdjustedLimit distanceMm 9500 48500 49500)
  | 12 => some (distanceAdjustedLimit distanceMm 12000 50500 51500)
  | 13 | 14 => some (distanceAdjustedLimit distanceMm 10500 49000 50000)
  | 15 => some (distanceAdjustedLimit distanceMm 14000 54500 55500)
  | 16 | 17 => some (distanceAdjustedLimit distanceMm 12000 52500 53500)
  | _ => none

end QuebecLaw.HighwaySafety.VehicleLoadSchedules
