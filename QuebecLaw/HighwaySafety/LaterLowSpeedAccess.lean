/-! Partial historical model of C-24.2, r. 0.2.1. -/

namespace QuebecLaw.HighwaySafety.LaterLowSpeedAccess

/-- Archive applicability. Dates use YYYYMMDD. The caller verifies the historical
version and any other temporal conditions in the case. -/
def historicalApplicability (civilDate : Nat) (versionVerified : Prop) : Prop :=
  versionVerified ∧ 20140113 ≤ civilDate ∧ civilDate < 20170719

def historicRule (civilDate : Nat) (versionVerified rule : Prop) : Prop :=
  historicalApplicability civilDate versionVerified ∧ rule

/-- Section 2, off-road registration under the general rule. -/
def offRoadRegistrationCompliant (registeredForOffRoad vPrefixCompliant : Prop) : Prop :=
  registeredForOffRoad ∧ vPrefixCompliant

inductive ExcludedCodeRule where
  | section215Paragraph2 | section215Paragraph7 | section215Paragraph9
  | section215Paragraph10 | section221 | section258 | section274

/-- Section 14, second paragraph. -/
def redSideLampsExemptionApplies (vehicleQualifies : Prop) : Prop := vehicleQualifies

structure Equipment where
  slowVehicleTriangle : Prop
  rearMaximumSpeedSign : Prop
  proximityWarning : Prop
  scheduleANotice : Prop
  defrost : Prop
  heating : Prop
  threePointBelt : Prop
  seventeenCharacterVIN : Prop
  doors : Prop

def scheduleANoticeCompliant (matchesFacsimile insideVehicle visibleToOccupants : Prop)
    (widthCm heightCm : Nat) : Prop :=
  matchesFacsimile ∧ insideVehicle ∧ visibleToOccupants ∧ widthCm = 13 ∧ heightCm = 18

inductive EquipmentViolation where
  | triangle | speedSign | proximityWarning | notice | other

def EquipmentViolation.fineRange (violation : EquipmentViolation) (dollars : Nat) : Prop :=
  match violation with
  | .triangle | .speedSign => 30 ≤ dollars ∧ dollars ≤ 60
  | .proximityWarning | .notice => 100 ≤ dollars ∧ dollars ≤ 200
  | .other => False

inductive RegulatorySign where
  | scheduleBProhibition
  | scheduleCDirection (directionIndicated : Prop)

def RegulatorySign.hasRequiredContent : RegulatorySign → Prop
  | .scheduleBProhibition => True
  | .scheduleCDirection directionIndicated => directionIndicated

/-- Section 1. Federal definition and required compliance label. -/
def lowSpeedVehicle
    (federalCategory complianceLabel : Prop) : Prop :=
  federalCategory ∧ complianceLabel

/-- Section 2. General prohibition subject to section 3. Section 2 registration uses the V prefix. -/
def generalPublicRoadProhibition
    (vehicleQualifies grandfatheredAccess : Prop) : Prop :=
  vehicleQualifies ∧ ¬ grandfatheredAccess

/-- Section 3. Pilot registration and limited-operation C-prefix plate exception, subject to sections 4–19. -/
def grandfatheredPublicRoadAccess
    (vehicleQualifies registeredInPilotEndingJuly172013 limitedPassengerRegistration cPrefixCompliant : Prop) : Prop :=
  vehicleQualifies ∧ registeredInPilotEndingJuly172013 ∧ limitedPassengerRegistration ∧ cPrefixCompliant

/-- Section 4. 50 km/h ordinary boundary, limited-road exclusion and crossing exception above 50. -/
def roadMovementPermitted
    (postedLimitKmh : Nat) (expresswayOrLimitedAccess crossingAtSignalStopSignOrRoundabout : Prop) : Prop :=
  (postedLimitKmh ≤ 50 ∧ ¬ expresswayOrLimitedAccess) ∨ (50 < postedLimitKmh ∧ crossingAtSignalStopSignOrRoundabout)

/-- Section 5. Same direction and far-right lane, subject to the left-turn and unavailable-lane exceptions. -/
def laneUseCompliant
    (atLeastTwoSameDirectionLanes travelsWithTraffic turningLeft rightLaneUnavailable inFarRight inAdjacentToFarRight : Prop) : Prop :=
  atLeastTwoSameDirectionLanes → travelsWithTraffic ∧ (turningLeft ∨ ((rightLaneUnavailable → inAdjacentToFarRight) ∧ (¬ rightLaneUnavailable → inFarRight)))

/-- Section 6. Advance signalling and safe manoeuvre. -/
def laneChangeCompliant
    (changingLanes signalledSufficientDistanceWithoutEndangerment ensuredSafeChange : Prop) : Prop :=
  changingLanes → signalledSufficientDistanceWithoutEndangerment ∧ ensuredSafeChange

/-- Section 7. Public-road incline must be below 15%. -/
def gradePermitted
    (gradeBasisPoints : Nat) : Prop :=
  gradeBasisPoints < 1500

/-- Section 8. Headlights if without daytime running lights or required by daytime weather. -/
def headlightsCompliant
    (daytimeRunningLights daytimeWeatherRequiresHeadlights headlightsOn : Prop) : Prop :=
  (¬ daytimeRunningLights ∨ daytimeWeatherRequiresHeadlights) → headlightsOn

/-- Section 9. Trailer and semi-trailer prohibition. -/
def towingCompliant
    (towsTrailerOrSemiTrailer : Prop) : Prop :=
  ¬ towsTrailerOrSemiTrailer

/-- Section 10. Fine of $100–$200 for a section 4–9 offence. -/
def drivingOffenceFine
    (violatedSection4Through9 : Prop) (dollars : Nat) : Prop :=
  violatedSection4Through9 ∧ 100 ≤ dollars ∧ dollars ≤ 200

/-- Section 11. Class 5 required and $300–$360 fine for driving without it. -/
def unlicensedDriverFine
    (drivesLowSpeedVehicle hasClass5 : Prop) (dollars : Nat) : Prop :=
  drivesLowSpeedVehicle ∧ ¬ hasClass5 ∧ 300 ≤ dollars ∧ dollars ≤ 360

/-- Section 12. Immediate seizure and 30-day impoundment with reasonable grounds. -/
def seizureAuthorized
    (peaceOfficer reasonableGroundsDrivingWithoutRequiredLicence immediate ownerExpense onBehalfOfSociete : Prop) (days : Nat) : Prop :=
  peaceOfficer ∧ reasonableGroundsDrivingWithoutRequiredLicence ∧ immediate ∧ ownerExpense ∧ onBehalfOfSociete ∧ days = 30

/-- Section 13. Enumerated C-24.2 requirements excluded. -/
def codeExclusionApplies
    (vehicleQualifies : Prop) (_ : ExcludedCodeRule) : Prop :=
  vehicleQualifies

/-- Section 14. At least one red rear reflector, plus separate exemption for the red side lamps under s. 215(8). -/
def rearReflectorRequirementMet
    (redRearReflectorCount : Nat) : Prop :=
  1 ≤ redRearReflectorCount

/-- Section 15. All nine equipment categories with referenced standards represented as compliance inputs. -/
def equipmentCompliant
    (equipment : Equipment) : Prop :=
  equipment.slowVehicleTriangle ∧ equipment.rearMaximumSpeedSign ∧ equipment.proximityWarning ∧ equipment.scheduleANotice ∧ equipment.defrost ∧ equipment.heating ∧ equipment.threePointBelt ∧ equipment.seventeenCharacterVIN ∧ equipment.doors

/-- Section 16. Two fine bands for the specified paragraphs of section 15. -/
def ownerEquipmentFine
    (owner : Prop) (violation : EquipmentViolation) (dollars : Nat) : Prop :=
  owner ∧ violation.fineRange dollars

/-- Section 17. VBV legend identifies intended audience. -/
def signAddressesLowSpeedVehicle
    (legend : String) : Prop :=
  legend = "VBV"

/-- Section 18. Road maintainer may install Schedule B prohibition and Schedule C direction signs. -/
def signInstallationAuthorized
    (publicRoadMaintainer publicRoad : Prop) (message : RegulatorySign) (matchesSchedule : Prop) : Prop :=
  publicRoadMaintainer ∧ publicRoad ∧ matchesSchedule ∧ message.hasRequiredContent

/-- Section 19. Driver fine for disobeying an authorized section 18 sign. -/
def signViolationFine
    (driver violatesAuthorizedSection18Sign : Prop) (dollars : Nat) : Prop :=
  driver ∧ violatesAuthorizedSection18Sign ∧ 100 ≤ dollars ∧ dollars ≤ 200

end QuebecLaw.HighwaySafety.LaterLowSpeedAccess
