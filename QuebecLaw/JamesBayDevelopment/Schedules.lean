namespace QuebecLaw.JamesBayDevelopment.Schedules

/-- The schedule specifies these latitude parallels as the southern and northern bounds. -/
def southernBoundaryArcMinutesNorth : Nat := 49 * 60

def northernBoundaryArcMinutesNorth : Nat := 55 * 60

/-- A closed interval captures the stated north–south bounds at whole-arc-minute precision. -/
def withinStatedLatitudeBounds (arcMinutesNorth : Nat) : Prop :=
  southernBoundaryArcMinutesNorth ≤ arcMinutesNorth ∧ arcMinutesNorth ≤ northernBoundaryArcMinutesNorth

/-- Longitude-side classifications depend on the historical legal boundary descriptions. -/
def withinScheduleTerritory (arcMinutesNorth : Nat)
    (insideQuebecWestBoundary insideEasternDistrictsOrExtensionBoundary : Prop) : Prop :=
  withinStatedLatitudeBounds arcMinutesNorth ∧ insideQuebecWestBoundary ∧
    insideEasternDistrictsOrExtensionBoundary

/-- The version of the former chapter D-8 addressed by the repeal schedule. -/
def formerChapterD8VersionDate : Nat := 20020401

/-- The schedule links repeal of former D-8 to the commencement of D-8.2. -/
def formerChapterD8RepealTriggered (chapterD8_2InForce : Prop) : Prop :=
  chapterD8_2InForce

end QuebecLaw.JamesBayDevelopment.Schedules
