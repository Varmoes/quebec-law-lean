namespace QuebecLaw.ForestStandards2017.RoundConduitSchedules

inductive Intake
  | projection
  | bevelledOrStraight

inductive BurialClass
  | tenPercent
  | twentyPercent
  | thirtyPercent

inductive Column
  | ordinary (burial : BurialClass) (intake : Intake)
  | withOutlets (intake : Intake)

/-- Schedule 8. Slopes use basis points (100 basis points = 1%). -/
def slopeMatchesColumn (slopeBps : Nat) : Column → Prop
  | .ordinary _ _ => slopeBps ≤ 200
  | .withOutlets _ => 200 < slopeBps ∧ slopeBps ≤ 600

/-- The selected table interval and its measurement/classification are verified inputs.
    This predicate checks the legal column boundary and inclusive interval membership. -/
def schedule8FlowClass
    (originalEditionApplies : Prop) (slopeBps : Nat) (column : Column)
    (diameterMm flowHundredths lower upper : Nat)
    (verifiedTableInterval : Column → Nat → Nat → Nat → Prop) : Prop :=
  originalEditionApplies ∧ slopeMatchesColumn slopeBps column ∧
    verifiedTableInterval column diameterMm lower upper ∧
    lower ≤ flowHundredths ∧ flowHundredths ≤ upper

/-- Schedule 8 footnote (a) describes how the published table was calibrated. -/
def schedule8WithinCalibration
    (originalEditionApplies : Prop) (waterHeight clearanceAfterBurial : Nat) : Prop :=
  originalEditionApplies ∧ 100 * waterHeight ≤ 85 * clearanceAfterBurial

inductive LengthBand
  | upToNine
  | nineToTwelve
  | twelveToEighteen
  | eighteenToTwentyFour
  deriving DecidableEq

def lengthBand (lengthMm : Nat) : Option LengthBand :=
  if lengthMm = 0 then none
  else if lengthMm ≤ 9000 then some .upToNine
  else if lengthMm ≤ 12000 then some .nineToTwelve
  else if lengthMm ≤ 18000 then some .twelveToEighteen
  else if lengthMm ≤ 24000 then some .eighteenToTwentyFour
  else none

def maximumCrossingSlopeBps : LengthBand → Nat
  | .upToNine | .nineToTwelve => 200
  | .twelveToEighteen => 100
  | .eighteenToTwentyFour => 50

def minimumDiameterMm : LengthBand → Nat
  | .upToNine => 600
  | _ => 750

def burialPercentage : LengthBand → Nat
  | .upToNine | .nineToTwelve => 30
  | _ => 20

def maximumNarrowingBps (band : LengthBand) (upstreamSlopeBps : Nat) : Nat :=
  match band with
  | .upToNine | .nineToTwelve => if upstreamSlopeBps ≤ 100 then 5000 else 2000
  | _ => 2000

/-- Schedule 9 also requires the listed burial percentage; its application with the
    minimum and maximum depths is a verified input to the overall check. -/
def schedule9BurialDepthMatches (diameterMm depthMm : Nat) : Prop :=
  if diameterMm = 600 then depthMm = 180 else 250 ≤ depthMm ∧ depthMm ≤ 500

structure VerifiedCrossing where
  lengthMm : Nat
  diameterMm : Nat
  crossingSlopeBps : Nat
  upstreamSlopeBps : Nat
  conduitSlopeBps : Nat
  narrowingBps : Nat
  burialDepthMm : Nat
  specifiedBurialPercentageSatisfied : Nat → Prop
  measurementRulesAndFullLengthBurialVerified : Prop

def schedule9Conditions
    (originalEditionApplies fishPassageRequired : Prop) (crossing : VerifiedCrossing)
    (band : LengthBand) : Prop :=
  originalEditionApplies ∧ fishPassageRequired ∧ lengthBand crossing.lengthMm = some band ∧
    crossing.crossingSlopeBps ≤ maximumCrossingSlopeBps band ∧
    minimumDiameterMm band ≤ crossing.diameterMm ∧
    crossing.conduitSlopeBps = crossing.crossingSlopeBps ∧
    crossing.narrowingBps ≤ maximumNarrowingBps band crossing.upstreamSlopeBps ∧
    schedule9BurialDepthMatches crossing.diameterMm crossing.burialDepthMm ∧
    crossing.specifiedBurialPercentageSatisfied (burialPercentage band) ∧
    crossing.measurementRulesAndFullLengthBurialVerified

end QuebecLaw.ForestStandards2017.RoundConduitSchedules
