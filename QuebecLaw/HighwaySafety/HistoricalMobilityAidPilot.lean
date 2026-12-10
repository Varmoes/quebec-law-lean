namespace QuebecLaw.HighwaySafety.HistoricalMobilityAidPilot

/-- The archived pilot was revoked on June 1, 2020. The date is the legal regime
date, and the relevant historical version must be verified independently. -/
def historicalPilotApplies (verifiedVersion : Prop) (regimeDate : Nat) : Prop :=
  verifiedVersion ∧ 20150601 ≤ regimeDate ∧ regimeDate < 20200601

inductive PilotPurpose where
  | developSafeTrafficRules | trialUseOnRoadSurfaces | promoteJudgmentAndSafety
  | setEquipmentStandards | collectUseAndImpactInformation
  deriving DecidableEq

/-- Section 1. A purpose listed in the historical authorization. -/
def pilotPurposeAuthorized (historical : Prop) (_purpose : PilotPurpose) : Prop := historical

structure OtherAidFacts where
  forSingleSeatedPersonUnableToWalk : Prop
  handlebarSteeringViaColumnToFrontWheels : Prop
  framedFootrest : Prop
  electricMotorSeatAndBackrest : Prop
  wheels : Nat
  wheelDiameterCm : Nat
  widthMm : Nat
  lengthCm : Nat
  weightKg : Nat

/-- Section 2. Width expressed in millimetres preserves the statutory 67.5 cm value. -/
def qualifiesAsOtherMobilityAid (facts : OtherAidFacts) : Prop :=
  facts.forSingleSeatedPersonUnableToWalk ∧
    facts.handlebarSteeringViaColumnToFrontWheels ∧ facts.framedFootrest ∧
    facts.electricMotorSeatAndBackrest ∧ (facts.wheels = 3 ∨ facts.wheels = 4) ∧
    20 ≤ facts.wheelDiameterCm ∧ facts.widthMm ≤ 675 ∧ facts.lengthCm ≤ 150 ∧
    facts.weightKg ≤ 150

def classifiedMobilityAid (electricWheelchair qualifyingOtherAid assistedTricycle toyVehicle :
    Prop) : Prop :=
  (electricWheelchair ∨ qualifyingOtherAid) ∧ ¬ assistedTricycle ∧ ¬ toyVehicle

/-- Section 3. Places covered by these historical rules. -/
def placeCovered (publicRoad privateRoadOpenToVehicularTraffic
    shoppingCentreLand otherLandAllowsPublicTraffic : Prop) : Prop :=
  publicRoad ∨ privateRoadOpenToVehicularTraffic ∨ shoppingCentreLand ∨
    otherLandAllowsPublicTraffic

/-- Sections 4–5. Dealer document delivery and equipment requirements on covered offers. -/
def dealerMustSupplyDepartmentDocument (historical saleOrLeaseByDealer : Prop) : Prop :=
  historical ∧ saleOrLeaseByDealer

def dealerEquipmentTransactionProhibited (historical dealerTransactionOrOfferForValue
    compliesWithSection7 compliesWithApplicableSection10 : Prop) : Prop :=
  historical ∧ dealerTransactionOrOfferForValue ∧
    ¬ (compliesWithSection7 ∧ compliesWithApplicableSection10)

/-- Section 6. Incorporated accident provisions apply with necessary modifications. -/
def accidentRulesIncorporated (historical accidentInvolvesMobilityAid : Prop) : Prop :=
  historical ∧ accidentInvolvesMobilityAid

/-- Section 7. Concealed reflectors must also be reproduced on the concealing object. -/
def reflectorsConform (whiteFront redRear properSideReflectorsOrStrips
    prescribedSignalConcealed concealingObjectCarriesCompliantSignal : Prop) : Prop :=
  whiteFront ∧ redRear ∧ properSideReflectorsOrStrips ∧
    (prescribedSignalConcealed → concealingObjectCarriesCompliantSignal)

/-- Sections 8–10. High-speed road flag, night lighting and visibility. -/
def flagRequired (historical travellingOnPublicHighway : Prop) (speedLimitKmh : Nat) :
    Prop :=
  historical ∧ travellingOnPublicHighway ∧ 70 ≤ speedLimitKmh

def flagConforms (triangularOrange : Prop) (areaCm2 topHeightCm : Nat) : Prop :=
  triangularOrange ∧ 300 ≤ areaCm2 ∧ 150 ≤ topHeightCm

def whiteFrontAndRedRearLightsRequired (historical night qualifyingOtherAid : Prop) : Prop :=
  historical ∧ night ∧ qualifyingOtherAid

def lightVisibilityConforms (headlightMetres rearLightMetres : Nat) : Prop :=
  150 ≤ headlightMetres ∧ 150 ≤ rearLightMetres

/-- Section 11. Exact archived cross-references govern from their 2018 version date. -/
def archivedSection11RuleSetApplies (historical : Prop) (regimeDate : Nat) : Prop :=
  historical ∧ 20180630 ≤ regimeDate

def incorporatedPedestrianRules : List String :=
  ["444", "445", "446", "450", "451", "453.1"]

def incorporatedCyclistRules : List String := ["424(2)", "443.2", "488", "489"]

def incorporatedWithAdaptedYieldDuty : List Nat := [447, 404, 405]

def section443_1IncorporatedOnRoadway (archivedSection11Applies onRoadway : Prop) : Prop :=
  archivedSection11Applies ∧ onRoadway

/-- Section 12. Passenger exception for a minor under five carried by an authorized
person with an appropriate restraint. -/
def passengerExceptionApplies (historical parentalAuthorityOrCustody appropriateRestraint :
    Prop) (ageYears : Nat) : Prop :=
  historical ∧ parentalAuthorityOrCustody ∧ appropriateRestraint ∧ ageYears < 5

/-- Section 13. Both the conduct and tolerance by the user are prohibited. -/
def holdingPullingOrPushingProhibited (historical aidMoving engagesInOrToleratesPractice : Prop) :
    Prop :=
  historical ∧ aidMoving ∧ engagesInOrToleratesPractice

/-- Section 14. Sidewalk or cycle lane use is conditional on other users' safety. -/
def sidewalkOrCycleLaneUseAllowed (historical sidewalkOrCycleLane noLikelySafetyCompromise :
    Prop) : Prop :=
  historical ∧ sidewalkOrCycleLane ∧ noLikelySafetyCompromise

/-- Section 15. Where the ordinary low-speed-road rule applies, the roadway edge is
available only for a qualifying roadway configuration. -/
def lowSpeedRoadTravelConforms (historical publicHighway notOnSidewalkOrCycleLane
    sameDirection onShoulder qualifyingRoadwayConfiguration onExtremeRight : Prop)
    (speedLimitKmh : Nat) : Prop :=
  historical ∧ publicHighway ∧ notOnSidewalkOrCycleLane ∧ speedLimitKmh ≤ 50 ∧
    sameDirection ∧ (onShoulder ∨ (qualifyingRoadwayConfiguration ∧ onExtremeRight))

/-- Sections 16–17. Separate higher-speed and pedestrian-accompaniment routes. -/
def highSpeedRoadTravelConforms (historical publicHighway noSidewalkOrCycleLane
    onShoulder sameDirection safeTravelConfirmed : Prop) (speedLimitKmh : Nat) : Prop :=
  historical ∧ publicHighway ∧ noSidewalkOrCycleLane ∧ 50 < speedLimitKmh ∧
    onShoulder ∧ sameDirection ∧ safeTravelConfirmed

def pedestrianCompanionException (historical accompaniedByPedestrian alongsideCurb
    oppositeDirection safeTravelConfirmed : Prop) : Prop :=
  historical ∧ accompaniedByPedestrian ∧ alongsideCurb ∧ oppositeDirection ∧
    safeTravelConfirmed

/-- Sections 18–20. Intersection priority and distinct crosswalk duties. -/
def rightTurnYieldRequired (historical onRoadway turningRightAtIntersection
    protectedUserCrossingEnteredRoadway : Prop) : Prop :=
  historical ∧ onRoadway ∧ turningRightAtIntersection ∧ protectedUserCrossingEnteredRoadway

def mustCrossAsPedestrianInsteadOfLeftTurn (historical onRoadway wouldTurnLeft : Prop) :
    Prop :=
  historical ∧ onRoadway ∧ wouldTurnLeft

def mobilityAidUserMustStopForPedestrian (historical onRoadway pedestrianEntersCrosswalk :
    Prop) : Prop :=
  historical ∧ onRoadway ∧ pedestrianEntersCrosswalk

def mustStopForMobilityAidInCrosswalk (historical coveredDriverCyclistOrAidUser onRoadway
    aidUserEntersCrosswalk : Prop) : Prop :=
  historical ∧ coveredDriverCyclistOrAidUser ∧ onRoadway ∧ aidUserEntersCrosswalk

/-- Sections 21–23. Passing space, group formation and towing prohibition. -/
def sameLanePassingProhibited (historical passingMobilityAidInSameLane sufficientSafeSpace :
    Prop) : Prop :=
  historical ∧ passingMobilityAidInSameLane ∧ ¬ sufficientSafeSpace

def crossingLineToPassAllowed (historical passingMobilityAid safeToCross : Prop) : Prop :=
  historical ∧ passingMobilityAid ∧ safeToCross

def singleFileRequired (historical onRoadway : Prop) (groupSize : Nat) : Prop :=
  historical ∧ onRoadway ∧ 2 ≤ groupSize

def towingByMobilityAidProhibited (historical towingTrailerOrOtherObjectByAid : Prop) :
    Prop :=
  historical ∧ towingTrailerOrOtherObjectByAid

/-- Sections 24–25. Departmental collection and identified written feedback. -/
def transportDepartmentCollectsPilotInformation (historical : Prop) : Prop := historical

def feedbackMayBeSubmitted (historical identityProvided observationsInWriting : Prop) :
    Prop :=
  historical ∧ identityProvided ∧ observationsInWriting

inductive PilotFineClass where
  | dealerSections4Or5
  | equipmentOwnerSections7To10
  | userListedSections
  | anyPersonSection13
  | mobilityAidUserOrCyclistSection20
  | driverSection20
  | driverSection21
  deriving DecidableEq

/-- Sections 26–31. Classification includes a proven contravention and the requisite role. -/
def fineBounds (historical : Bool) (category : PilotFineClass) : Option (Nat × Nat) :=
  if !historical then none
  else some (match category with
    | .dealerSections4Or5 => (300, 360)
    | .driverSection20 | .driverSection21 => (200, 300)
    | _ => (30, 60))

/-- Sections 32–33. Precedence only within the verified historical period. -/
def pilotRuleHasPrecedence (historical inconsistentHighwaySafetyCodeProvision : Prop) :
    Prop :=
  historical ∧ inconsistentHighwaySafetyCodeProvision

def pilotRevocationDate : Nat := 20200601

end QuebecLaw.HighwaySafety.HistoricalMobilityAidPilot
