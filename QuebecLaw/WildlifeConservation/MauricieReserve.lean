namespace QuebecLaw.WildlifeConservation.MauricieReserve

/-- This gate accepts independently verified inclusion in the territory described in section 1. -/
def inReserve1 (verifiedAgainstStatutoryBoundary : Prop) : Prop :=
  verifiedAgainstStatutoryBoundary

/-- Express coordinates transcribed as northing and easting in metres. -/
def boundaryStart1 : Nat × Nat := (5167750, 653000)

inductive Activity where
  | fishing | canoeing | crossCountrySkiing | snowshoeing | camping | excursion | other
  deriving DecidableEq

def isStopover2 (activity : Activity) (designatedCampsite overnightParkExcursion : Bool) : Bool :=
  match activity with
  | .fishing | .canoeing | .crossCountrySkiing | .snowshoeing => true
  | .camping => designatedCampsite
  | .excursion => overnightParkExcursion
  | .other => false

def dutyExemption13 (sectionNumber : Nat) (parkEmployee peaceOfficer performingDuties : Prop) :
    Prop :=
  (sectionNumber = 3 ∨ (9 ≤ sectionNumber ∧ sectionNumber ≤ 12)) ∧
    (parkEmployee ∨ peaceOfficer) ∧ performingDuties

def huntingBarred3 (inReserve hunting exemptUnder13 : Prop) : Prop :=
  inReserve ∧ hunting ∧ ¬ exemptUnder13

def stopoverPermitRequired4 (inReserve stopoverActivity : Prop) : Prop :=
  inReserve ∧ stopoverActivity

def freePermitIssueRequired5 (appliedAtEntranceReception requestedActivityAvailable : Prop) : Prop :=
  appliedAtEntranceReception ∧ requestedActivityAvailable

def withinPermit6 (listedActivity listedPlace authorizedHours : Prop) : Prop :=
  listedActivity ∧ listedPlace ∧ authorizedHours

def permitReturnRequired7 (holder leavingPark : Prop) : Prop := holder ∧ leavingPark

def permitValid8 (trueDeclaration remainsAsIssued usedByHolder carriedByHolder listedPlace
    authorizedHours : Prop) : Prop :=
  trueDeclaration ∧ remainsAsIssued ∧ usedByHolder ∧ carriedByHolder ∧ listedPlace ∧ authorizedHours

def travelBarred9 (inReserve outsidePublicRoadsAndDevelopments holdsStopoverPermit exemptUnder13 :
    Prop) : Prop :=
  inReserve ∧ outsidePublicRoadsAndDevelopments ∧ ¬ holdsStopoverPermit ∧ ¬ exemptUnder13

def vehicleBarred10 (inReserve coveredVehicle snowmobileOnDesignatedTrail exemptUnder13 : Prop) :
    Prop :=
  inReserve ∧ coveredVehicle ∧ ¬ snowmobileOnDesignatedTrail ∧ ¬ exemptUnder13

def gearPossessionBarred11 (inReserve regulatedGear statutorySealingRequirementMet
    eligibleFishingGear exemptionUnder13 : Prop) : Prop :=
  inReserve ∧ regulatedGear ∧ ¬ statutorySealingRequirementMet ∧ ¬ eligibleFishingGear ∧
    ¬ exemptionUnder13

/-- Power is supplied in hundredths of the statutory unit. -/
def motorboatBarred12 (inReserve namedLake exemptionUnder13 : Prop)
    (motorPowerHundredths : Nat) : Prop :=
  inReserve ∧ ¬ exemptionUnder13 ∧ ¬ (namedLake ∧ motorPowerHundredths < 1000)

def leashRequired14 (inReserve dogPresent : Prop) : Prop := inReserve ∧ dogPresent

inductive PlanEdition
  | french | english
  deriving DecidableEq

def scheduleAPlanFile : PlanEdition → String
  | .french => "C-61.1R26_FR_001_001.pdf"
  | .english => "C-61.1R26_EN_001_001.pdf"

def scheduleAOriginatingSection : Nat := 1

inductive PermitFormGroup
  | permitIdentifier | activityAndTimes | holderContactAndParty | destinationAndRoute
  | fishingCensus | signatures
  deriving DecidableEq

def scheduleBPermitGroups : List PermitFormGroup :=
  [.permitIdentifier, .activityAndTimes, .holderContactAndParty, .destinationAndRoute,
   .fishingCensus, .signatures]

def scheduleBOriginatingSection : Nat := 5

end QuebecLaw.WildlifeConservation.MauricieReserve
