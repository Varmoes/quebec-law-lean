namespace QuebecLaw.HighwaySafety.RacingSanctionsAndVehicleOccupancy

inductive SuspensionTarget
  | section61Licence | rightToObtainLicence
  deriving DecidableEq

structure Suspension where
  target : SuspensionTarget
  days : Nat
  deriving DecidableEq

private def racingSanctionDays (qualifyingConvictionInTenYears : Bool) : Nat :=
  if qualifyingConvictionInTenYears then 30 else 7

/-- Section 422.1 identifies both the object and duration of an immediate suspension. -/
def immediateSuspension (section422Contravention section61Licence
    qualifyingConvictionInTenYears : Bool) : Option Suspension :=
  if section422Contravention then
    some ⟨if section61Licence then .section61Licence else .rightToObtainLicence,
      racingSanctionDays qualifyingConvictionInTenYears⟩
  else none

def judicialLiftingAvailable (suspendedUnder422_1 civilJudgeInChambers
    provedNoRaceWagerOrStake : Bool) : Bool :=
  suspendedUnder422_1 && civilJudgeInChambers && provedNoRaceWagerOrStake

inductive CrossReference
  | section202_6_1 | section202_7 | section209_11SecondParagraph | section209_12
  deriving DecidableEq

def provisionsAppliedWithAdaptations (suspendedUnder422_1 : Bool) : List CrossReference :=
  if suspendedUnder422_1 then
    [.section202_6_1, .section202_7, .section209_11SecondParagraph, .section209_12]
  else []

def immediateImpoundmentDays (section422Contravention qualifyingConvictionInTenYears : Bool) :
    Option Nat :=
  if section422Contravention then some (racingSanctionDays qualifyingConvictionInTenYears)
  else none

def ownerQualifiedForRecovery (reasonablyForeseeable consentedToPossession ownerWasDriver
    provedNoRaceWagerOrStake : Bool) : Bool :=
  !reasonablyForeseeable || !consentedToPossession || (ownerWasDriver && provedNoRaceWagerOrStake)

def ownerMayRecover (ownerQualified civilJudgeAuthorized : Bool) : Bool :=
  ownerQualified && civilJudgeAuthorized

def societeMustLiftSuspension (suspendedUnder422_1 releaseObtainedUnder422_5 : Bool) : Bool :=
  suspendedUnder422_1 && releaseObtainedUnder422_5

def rearWhiteBeamProhibited (driving whiteRearBeamOn section224Exception : Bool) : Bool :=
  driving && whiteRearBeamOn && !section224Exception

def lightsRequired (night atmosphericConditionsRequire : Bool) : Bool :=
  night || atmosphericConditionsRequire

/-- Optional distances refer to the approaching and followed vehicles, respectively. -/
def mustDimFrontLights (daytimeMotorcycleOrMoped sufficientlyLit : Bool)
    (oncomingDistance followingDistance : Option Nat) : Bool :=
  if daytimeMotorcycleOrMoped then
    followingDistance.any (fun distance => decide (distance < 15))
  else
    sufficientlyLit || oncomingDistance.any (fun distance => decide (distance < 150)) ||
      followingDistance.any (fun distance => decide (distance < 150))

inductive BusUse
  | other | nonSchoolUrban | nonSchoolOutsideUrban

/-- Section 426 imposes the statutory limits here; other capacity rules are independent. -/
def passengerCountComplies (busUse : BusUse) (builtAfter1973 allPositionsBelted : Bool)
    (seats beltPositions rows passengers : Nat) : Bool :=
  match busUse with
  | .nonSchoolUrban => true
  | .nonSchoolOutsideUrban => passengers ≤ seats + rows
  | .other =>
    if !allPositionsBelted then passengers ≤ seats
    else if builtAfter1973 then passengers ≤ beltPositions
    else true

def frontOccupantsComply (chairSeats : Bool) (occupants : Nat) : Bool :=
  occupants ≤ (if chairSeats then 2 else 3)

def movingTrailerOccupancyProhibited (moving occupied speciallyDesignedAndEquipped
    paradeOrPopularEvent closedToOtherTraffic : Bool) : Bool :=
  moving && occupied && !(speciallyDesignedAndEquipped && paradeOrPopularEvent &&
    closedToOtherTraffic)

def boardingOrAlightingProhibited (vehicleMoving boardingOrAlighting : Bool) : Bool :=
  vehicleMoving && boardingOrAlighting

end QuebecLaw.HighwaySafety.RacingSanctionsAndVehicleOccupancy
