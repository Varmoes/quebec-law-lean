/-! Partial Highway Safety Code speed and lane-use rules. -/
namespace QuebecLaw.HighwaySafety.SpeedAndLaneUse

def treatedAsBicycleForTitle (nonMotorizedScooter adultTricycle : Prop) : Prop :=
  nonMotorizedScooter ∨ adultTricycle

inductive TwoWayLane where
  | rightmost | sameDirectionOther | opposite
  deriving DecidableEq

inductive RoadwayMarking where
  | solidSingle | solidDouble | adjacentSolidInMixedPair | crosshatched | other
  deriving DecidableEq

inductive MarkingException where
  | enterPublicRoadFromShoulderOrPrivatePlace | leaveBlockedLane
  | leftTurnToPrivatePlace | rightTurnToShoulderOrPrivatePlace
  | enterSharedCentreLeftTurnLane | crossExclusiveLane | other
  deriving DecidableEq

inductive ReservedLaneVehicle where
  | police | ambulance | fireSafety | societeEmergency | roadMaintenanceOrSnowRemoval | other
  deriving DecidableEq

inductive DangerousSuspensionRule where
  | section20261 | section20267 | section2027 | section20911Paragraph2 | section20912
  deriving DecidableEq

inductive SpeedRoad where
  | autoroute | pavedOutsideBuiltUpArea | gravelOutsideBuiltUpArea | builtUpAreaNotAutoroute
  deriving DecidableEq

def SpeedRoad.defaultMinimum : SpeedRoad → Nat
  | .autoroute => 60
  | _ => 0

def SpeedRoad.defaultMaximum : SpeedRoad → Nat
  | .autoroute => 100
  | .pavedOutsideBuiltUpArea => 90
  | .gravelOutsideBuiltUpArea => 70
  | .builtUpAreaNotAutoroute => 50

def excessSpeedThresholdMet (authorizedLimit speed : Nat) : Prop :=
  (authorizedLimit ≤ 60 ∧ authorizedLimit + 40 ≤ speed) ∨
  (60 < authorizedLimit ∧ authorizedLimit ≤ 90 ∧ authorizedLimit + 50 ≤ speed) ∨
  (100 ≤ authorizedLimit ∧ authorizedLimit + 60 ≤ speed)

def excessSpeedSuspensionDays (priorQualifyingConvictions priorBandOneConvictions : Nat) : Nat :=
  if 2 ≤ priorBandOneConvictions then 60 else if 1 ≤ priorQualifyingConvictions then 30 else 7

def ministerialSpeedDecisionRegisterCompliant
    (decisionDate approximateSignLocationEntered : Prop) : Prop :=
  decisionDate ∧ approximateSignLocationEntered


/-- Section 319. Title-specific definition of limited access highway and bicycle treatment for specified vehicles. -/
def limitedAccessHighway
    (publicHighway entryAndExitOnlyAtDesignatedPlaces contextDoesNotIndicateOtherwise : Prop) : Prop :=
  publicHighway ∧ entryAndExitOnlyAtDesignatedPlaces ∧ contextDoesNotIndicateOtherwise

/-- Section 320. Right lane or passing/obstruction exception with yield to oncoming traffic. -/
def twoWaySingleLaneEachDirectionUseCompliant
    (usesRightLane passingOrRightLaneObstructedOrClosed yieldedToOncoming : Prop) : Prop :=
  usesRightLane ∨ (passingOrRightLaneObstructedOrClosed ∧ yieldedToOncoming)

/-- Section 321. Rightmost lane baseline, same-direction exceptions, and nearest clear oncoming lane only if all same-direction lanes blocked and yielding. -/
def multiLaneTwoWayUseCompliant
    (lane : TwoWayLane) (passing leftTurn rightmostBlocked allSameDirectionBlocked nearestClearOppositeLane yieldedToOncoming : Prop) : Prop :=
  (lane = .rightmost ∨ (lane = .sameDirectionOther ∧ (passing ∨ leftTurn ∨ rightmostBlocked)) ∨ (lane = .opposite ∧ allSameDirectionBlocked ∧ nearestClearOppositeLane ∧ yieldedToOncoming))

/-- Section 322. Three-lane road with reserved centre lane: right lane except centre to turn left. -/
def threeLaneCentreTurnLaneUseCompliant
    (rightLane centreLane turningLeft : Prop) : Prop :=
  rightLane ∨ (centreLane ∧ turningLeft)

/-- Section 323. Five-lane road with reserved centre lane: either right lane or centre only to turn left. -/
def fiveLaneCentreTurnLaneUseCompliant
    (oneOfTwoRightLanes centreLane turningLeft : Prop) : Prop :=
  oneOfTwoRightLanes ∨ (centreLane ∧ turningLeft)

/-- Section 324. Enumerates the grounds for using the far-left lane. -/
def oneWayFarLeftPurpose (passing leftTurn limitedAccessExit currentLaneBlocked
    doingSnowRemovalOrRoadMaintenance : Prop) : Prop :=
  passing ∨ leftTurn ∨ limitedAccessExit ∨ currentLaneBlocked ∨ doingSnowRemovalOrRoadMaintenance

/-- Section 324. One-way right lane baseline and far-left exceptions. -/
def oneWayLaneUseCompliant
    (lanes : Nat) (rightmost oneOfRightLanes farLeft authorizedFarLeftPurpose : Prop) : Prop :=
  (lanes = 2 ∧ rightmost) ∨ (3 ≤ lanes ∧ oneOfRightLanes) ∨ (2 ≤ lanes ∧ farLeft ∧ authorizedFarLeftPurpose)

/-- Section 325. Below 80 km/h, any lane subject to slower-vehicle rightmost duty and signalled left-side exceptions. -/
def lowLimitOneWayLaneUseCompliant
    (postedLimit : Nat) (slowerThanTrafficOrLowSpeedVehicle extremeRight aboutToTurnParkOrStopOnLeft intentSignalled : Prop) : Prop :=
  postedLimit < 80 ∧ (slowerThanTrafficOrLowSpeedVehicle → extremeRight ∨ (aboutToTurnParkOrStopOnLeft ∧ intentSignalled))

/-- Section 325. Different speeds in adjacent lanes do not alone constitute passing. -/
def differingLaneSpeedsAloneNotPassing (postedLimit : Nat) : Prop := postedLimit < 80

/-- Section 326. Cross raised physical separation only at designated places and after confirming safety. -/
def raisedMedianCrossingCompliant
    (crossingRaisedPhysicalSeparation designatedCrossing safetyAscertained : Prop) : Prop :=
  crossingRaisedPhysicalSeparation → designatedCrossing ∧ safetyAscertained

/-- Section 326.1. General restriction on listed markings, with six safe manoeuvre and referenced exceptions. -/
def roadMarkingCrossingPermitted
    (marking : RoadwayMarking) (manoeuvre : MarkingException) (canBeDoneSafely otherStatutoryException : Prop) : Prop :=
  marking = .other ∨ otherStatutoryException ∨ (manoeuvre ≠ .other ∧ canBeDoneSafely)

/-- Section 326.2. Five covered service categories may use class- or occupancy-reserved lane, maintenance vehicles only while working that lane. -/
def reservedLaneVehicleMayProceed
    (category : ReservedLaneVehicle) (maintainingThisLane : Prop) : Prop :=
  category ≠ .other ∧ (category = .roadMaintenanceOrSnowRemoval → maintainingThisLane)

/-- Section 327. Prohibits endangering speed or action across enumerated roadways and publicly accessible lands. -/
def dangerousDrivingProhibitionApplies
    (coveredRoadOrLand speedOrActCapableOfEndangeringLifeSafetyOrProperty : Prop) : Prop :=
  coveredRoadOrLand ∧ speedOrActCapableOfEndangeringLifeSafetyOrProperty

/-- Section 327.1. Immediate seven-day suspension, thirty with qualifying history, covering licence or right to obtain it. -/
def dangerousDrivingSuspensionRequired
    (contravenedSection327 : Prop) (priorQualifyingConvictionsWithinTenYears periodDays : Nat) : Prop :=
  contravenedSection327 ∧ periodDays = (if 1 ≤ priorQualifyingConvictionsWithinTenYears then 30 else 7)

/-- Section 327.2. Judicial lifting of thirty-day s. 327.1 suspension upon establishing no violation. -/
def courtMayLiftDangerousDrivingSuspension
    (suspensionDays : Nat) (underSection3271 courtOfQuebecCivilPractice judgeSatisfiedNoContravention : Prop) : Prop :=
  suspensionDays = 30 ∧ underSection3271 ∧ courtOfQuebecCivilPractice ∧ judgeSatisfiedNoContravention

/-- Section 327.3. Five specified provisions incorporated with adaptations. -/
def incorporatedDangerousSuspensionRuleApplies
    (_ : DangerousSuspensionRule) (suspendedUnderSection3271 : Prop) : Prop :=
  suspendedUnderSection3271

/-- Section 328. Default minimum and maximum by road type with posted limits and special lower-speed authorization. -/
def speedWithinGeneralLimits
    (road : SpeedRoad) (speed : Nat) (postedMinimum postedMaximum : Option Nat) (validSpecialLowerAutoroutePermit : Prop) : Prop :=
  ((road = .autoroute ∧ validSpecialLowerAutoroutePermit ∧ postedMinimum = none) ∨ (postedMinimum.getD (road.defaultMinimum)) ≤ speed) ∧ speed ≤ postedMaximum.getD road.defaultMaximum

/-- Section 328.1. Exact three excess-speed thresholds and seven, thirty or sixty-day suspension for qualifying histories. -/
def excessSpeedSuspensionRequired
    (authorizedLimit speed priorQualifyingConvictions priorBandOneConvictions suspensionDays : Nat) : Prop :=
  excessSpeedThresholdMet authorizedLimit speed ∧ suspensionDays = excessSpeedSuspensionDays priorQualifyingConvictions priorBandOneConvictions

/-- Section 328.2. Discretionary thirty-day impoundment at owner's expense for repeat band-one speeding. -/
def repeatBandOneImpoundmentMayBeOrdered
    (priorBandOneConvictionsWithinTenYears : Nat) (newBandOneOffence : Prop) : Prop :=
  1 ≤ priorBandOneConvictionsWithinTenYears ∧ newBandOneOffence

/-- Section 328.2 provides for thirty days at the owner's expense. -/
def repeatBandOneImpoundmentTermsCompliant (days : Nat) (atOwnersExpense onSocieteBehalf : Prop) :
    Prop := days = 30 ∧ atOwnersExpense ∧ onSocieteBehalf

/-- Section 328.3. Court-ordered return where non-driving owner could not foresee qualifying speeding or owner did not consent to possession. -/
def ownerRecoveryByCourtAllowed
    (courtOfQuebecCivilChambers authorizedRelease ownerNotDriver couldNotReasonablyForeseeBandOneSpeed didNotConsentToPossession : Prop) : Prop :=
  courtOfQuebecCivilChambers ∧ authorizedRelease ∧ ((ownerNotDriver ∧ couldNotReasonablyForeseeBandOneSpeed) ∨ didNotConsentToPossession)

/-- Section 328.4. Owner recovers after administrative relief based on preponderance against qualifying speed. -/
def ownerRecoveryAfterSocieteReliefAllowed
    (ownerOfSeizedVehicle societeLiftedSuspension preponderanceNoBandOneSpeed : Prop) : Prop :=
  ownerOfSeizedVehicle ∧ societeLiftedSuspension ∧ preponderanceNoBandOneSpeed

/-- Section 328.5. Administrative lifting for qualifying thirty or sixty-day suspension outside s. 328.4. -/
def driverAdministrativeReliefAvailable
    (suspensionDays : Nat) (notCoveredBySection3284 underReferencedParagraph preponderanceNoApplicableExcessSpeed : Prop) : Prop :=
  (suspensionDays = 30 ∨ suspensionDays = 60) ∧ notCoveredBySection3284 ∧ underReferencedParagraph ∧ preponderanceNoApplicableExcessSpeed

/-- Section 329. Minister may change or set variable limits. Sign proves decision and date and approximate location logged. -/
def ministerialSpeedCompliance
    (speed postedLimit : Nat) (signUnderThisSectionOr628Paragraph2 : Prop) : Prop :=
  signUnderThisSectionOr628Paragraph2 → speed ≤ postedLimit

/-- Section 329.1. School-zone limit no greater than 50 km/h during defined school period. -/
def schoolZoneLimitCompliant
    (limit : Nat) (schoolZoneDuringRegulatorySchoolPeriod : Prop) : Prop :=
  schoolZoneDuringRegulatorySchoolPeriod → limit ≤ 50

/-- Section 330. Speed reduction required in insufficient visibility, slippery or uncleared conditions. -/
def adverseConditionsSpeedDutyCompliant
    (visibilityInsufficientOrRoadSlipperyOrNotCleared speedReduced : Prop) : Prop :=
  visibilityInsufficientOrRoadSlipperyOrNotCleared → speedReduced

/-- Section 331. Obstructively slow driving only where necessary and with hazards. -/
def impedingSlowTravelCompliant
    (slowTravelMayImpedeTraffic necessary flashingEmergencyLights : Prop) : Prop :=
  slowTravelMayImpedeTraffic → necessary ∧ flashingEmergencyLights

/-- Section 333. Prohibits driving with equipment within statutory detection or interference categories. -/
def prohibitedVehicleEquipmentDriving
    (drivesVehicle hasProhibitedDetectionOrInterferenceEquipment : Prop) : Prop :=
  drivesVehicle ∧ hasProhibitedDetectionOrInterferenceEquipment

/-- Section 334. Reasonable-grounds inspection authority and confiscation receipt and remittance duties. -/
def inspectionAuthorityAndCustodyCompliant
    (peaceOfficer reasonableGroundsOfProhibitedDetector confiscated issuedReceipt remittedDeviceToSociete : Prop) : Prop :=
  peaceOfficer ∧ reasonableGroundsOfProhibitedDetector ∧ (confiscated → issuedReceipt ∧ remittedDeviceToSociete)

end QuebecLaw.HighwaySafety.SpeedAndLaneUse
