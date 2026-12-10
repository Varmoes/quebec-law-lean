namespace QuebecLaw.HighwaySafety.HistoricalLowSpeedAccess

/-- Sections 20–21. Dates use valid Gregorian YYYYMMDD values. -/
def commentDeadline : Nat := 20131015
def revocationDate : Nat := 20140113

structure HistoricalContext where
  eventDate : Nat
  applicableVersionVerified : Prop

def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  c.applicableVersionVerified ∧ 20130717 ≤ c.eventDate ∧ c.eventDate < revocationDate

/-- Section 1. Both federal classification and the required label are needed. -/
def lowSpeedVehicle (federalClass complianceLabel : Prop) : Prop :=
  federalClass ∧ complianceLabel

structure VehicleContext where
  historical : HistoricalContext
  qualifyingLowSpeedVehicle : Prop
  enrolledInEndingPilot : Prop
  compliantRestrictedPassengerCPrefix : Prop

/-- Section 3. Eligibility for the grandfathered exception, subject to sections 4–19. -/
def VehicleContext.grandfathered (v : VehicleContext) : Prop :=
  v.enrolledInEndingPilot ∧ v.compliantRestrictedPassengerCPrefix

def VehicleContext.specialRulesApply (v : VehicleContext) : Prop :=
  v.historical.applies ∧ v.qualifyingLowSpeedVehicle ∧ v.grandfathered

/-- Section 2. General public-road bar and off-road registration route. -/
def publicRoadAccessBar (v : VehicleContext) : Prop :=
  v.historical.applies ∧ v.qualifyingLowSpeedVehicle ∧ ¬ v.grandfathered

def offRoadVRegistrationRequired (v : VehicleContext) : Prop :=
  publicRoadAccessBar v

/-- Section 4. Ordinary travel and permitted crossings are separate routes. -/
def roadClassAllowed (v : VehicleContext) (postedKmh : Nat)
    (neitherExpresswayNorLimitedAccess qualifyingIntersectionCrossing : Prop) : Prop :=
  v.specialRulesApply ∧
    ((postedKmh ≤ 50 ∧ neitherExpresswayNorLimitedAccess) ∨
      (50 < postedKmh ∧ qualifyingIntersectionCrossing))

/-- Section 5. Direction and lane requirements on a multilane roadway. -/
def multilaneRequirementsMet (sameDirection turningLeft farRightUnavailable
    usingFarRight usingAdjacentLane : Prop) : Prop :=
  sameDirection ∧ (turningLeft ∨
    ((farRightUnavailable ∧ usingAdjacentLane) ∨ (¬ farRightUnavailable ∧ usingFarRight)))

/-- Section 6. Both notice and safety are required before a lane change. -/
def laneChangeRequirementsMet (signalsOverSufficientDistance safeToChange : Prop) : Prop :=
  signalsOverSufficientDistance ∧ safeToChange

/-- Section 7. Incline is in basis points of grade, so 1500 represents 15%. -/
def inclineBar (v : VehicleContext) (gradeBasisPoints : Nat) : Prop :=
  v.specialRulesApply ∧ 1500 ≤ gradeBasisPoints

/-- Section 8. The two independent headlight triggers. -/
def headlightsRequired (v : VehicleContext)
    (daytimeRunningLights daylightWithWeatherRequiringHeadlights : Prop) : Prop :=
  v.specialRulesApply ∧ (¬ daytimeRunningLights ∨ daylightWithWeatherRequiringHeadlights)

/-- Section 9. Trailer and semi-trailer are both prohibited. -/
def towingBar (v : VehicleContext) (towingTrailerOrSemiTrailer : Prop) : Prop :=
  v.specialRulesApply ∧ towingTrailerOrSemiTrailer

/-- Sections 10–11, 16 and 19. Monetary endpoints are inclusive, in dollars. -/
def generalFineAmount (dollars : Nat) : Prop := 100 ≤ dollars ∧ dollars ≤ 200
def classFiveFineAmount (dollars : Nat) : Prop := 300 ≤ dollars ∧ dollars ≤ 360
def warningMarkingFineAmount (dollars : Nat) : Prop := 30 ≤ dollars ∧ dollars ≤ 60

def drivingRuleFineAvailable (v : VehicleContext) (offenceUnderSections4To9 : Prop)
    (dollars : Nat) : Prop :=
  v.specialRulesApply ∧ offenceUnderSections4To9 ∧ generalFineAmount dollars

def classFiveLicenceRequired (v : VehicleContext) : Prop :=
  v.specialRulesApply

def classFiveFineAvailable (v : VehicleContext) (drivingWithoutClassFive : Prop)
    (dollars : Nat) : Prop :=
  classFiveLicenceRequired v ∧ drivingWithoutClassFive ∧ classFiveFineAmount dollars

/-- Section 12. Discretionary seizure and 30-day impoundment. -/
def seizureAvailable (v : VehicleContext) (peaceOfficer reasonableGrounds : Prop)
    (impoundDays : Nat) : Prop :=
  v.specialRulesApply ∧ peaceOfficer ∧ reasonableGrounds ∧ impoundDays = 30

/-- Sections 13–14. References identify exclusions for the historical exception. -/
def excludedCodeRequirement (v : VehicleContext) (sectionNumber : Nat)
    (paragraph : Option Nat) : Prop :=
  v.specialRulesApply ∧
    ((sectionNumber = 215 ∧ (paragraph = some 2 ∨ paragraph = some 7 ∨
      paragraph = some 8 ∨ paragraph = some 9 ∨ paragraph = some 10)) ∨
      (paragraph = none ∧ (sectionNumber = 221 ∨ sectionNumber = 258 ∨ sectionNumber = 274)))

def rearRedReflectorRequirementMet (rearRedReflectors : Nat) : Prop := 1 ≤ rearRedReflectors

/-- Section 15 and Schedule A. Dimensions and installation of the scheduled notice. -/
def informationNoticeCompliant (scheduleAForm visibleInsideToOccupants : Prop)
    (widthCm heightCm : Nat) : Prop :=
  scheduleAForm ∧ visibleInsideToOccupants ∧ widthCm = 13 ∧ heightCm = 18

def equipmentRequirementsMet (slowVehicleSign rearSpeedMarking proximityWarning
    compliantScheduleANotice defrost heating threePointBelt doors : Prop)
    (idCharacters : Nat) : Prop :=
  slowVehicleSign ∧ rearSpeedMarking ∧ proximityWarning ∧ compliantScheduleANotice ∧
    defrost ∧ heating ∧ threePointBelt ∧ idCharacters = 17 ∧ doors

def equipmentFineAvailable (v : VehicleContext) (ownerOffence : Prop)
    (paragraph dollars : Nat) : Prop :=
  v.specialRulesApply ∧ ownerOffence ∧
    (((paragraph = 1 ∨ paragraph = 2) ∧ warningMarkingFineAmount dollars) ∨
      ((paragraph = 3 ∨ paragraph = 4) ∧ generalFineAmount dollars))

/-- Section 17. Statutory addressee marker. -/
def lowSpeedSignMarker (letters : String) : Prop := letters = "VBV"

inductive SignEffect where
  | prohibitTravel
  | requireIndicatedDirection
  deriving DecidableEq

/-- Section 18 and Schedules B–C. The sign forms are supplied as facts. -/
def signAuthorized (c : HistoricalContext) (maintainer publicRoad scheduleBForm
    scheduleCForm specifiesDirection : Prop) (effect : SignEffect) : Prop :=
  c.applies ∧ maintainer ∧ publicRoad ∧
    match effect with
    | .prohibitTravel => scheduleBForm
    | .requireIndicatedDirection => scheduleCForm ∧ specifiesDirection

def signViolationFineAvailable (v : VehicleContext) (disobeyedSection18Sign : Prop)
    (dollars : Nat) : Prop :=
  v.specialRulesApply ∧ disobeyedSection18Sign ∧ generalFineAmount dollars

def commentsTimely (c : HistoricalContext) (interestedPerson : Prop) : Prop :=
  c.applies ∧ interestedPerson ∧ c.eventDate < commentDeadline

end QuebecLaw.HighwaySafety.HistoricalLowSpeedAccess
