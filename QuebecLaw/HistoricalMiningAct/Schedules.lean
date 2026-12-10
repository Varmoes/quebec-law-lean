namespace QuebecLaw.HistoricalMiningAct

/-- Schedule I fixes the northwest point by the intersection of two UTM lines. -/
structure UTMPoint where
  zone : Nat
  eastingMetres : Nat
  northingMetres : Nat
  deriving DecidableEq

def scheduleINorthwestPoint : UTMPoint := ⟨18, 660000, 5090000⟩

/-- A line in the legal description, with the Canada–United States boundary
    represented independently of UTM. -/
inductive ScheduleIBoundaryLine
  | meridian (zone eastingMetres : Nat)
  | parallel (zone northingMetres : Nat)
  | internationalBoundary
  | northwestPoint
  deriving DecidableEq

inductive ScheduleIBoundaryDirection
  | east | north | south | southwestThenWest
  deriving DecidableEq

/-- Ordered directions from the northwest point in the archived schedule.
    Survey data establish the path within and across projections. -/
def scheduleIBoundaryCourse : List (ScheduleIBoundaryDirection × ScheduleIBoundaryLine) :=
  [(.east, .meridian 18 690000), (.north, .parallel 18 5120000),
    (.east, .meridian 18 720000), (.north, .parallel 18 5150000),
    (.east, .meridian 19 340000), (.south, .internationalBoundary),
    (.southwestThenWest, .meridian 18 660000), (.north, .northwestPoint)]

/-- Spatial membership is a verified survey finding for the legal boundary,
    applicable to the Schedule I routes of sections 27(f) and 240.6. -/
def scheduleITerritoryApplies (verifiedHistoricalVersionApplies parcelWithinSurveyedBoundary :
    Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ parcelWithinSurveyedBoundary

/-- Repeal schedule for 1965 (1st Session), c. 34 as in force December 31, 1977. -/
def consolidationRepeals (verifiedScheduleApplies coveredPredecessorSection
    revisedChapterInForce : Prop) (sectionNumber : Nat) : Prop :=
  verifiedScheduleApplies ∧ coveredPredecessorSection ∧ revisedChapterInForce ∧
    (sectionNumber < 309 ∨ 314 < sectionNumber) ∧ sectionNumber ≠ 316 ∧ sectionNumber ≠ 317

end QuebecLaw.HistoricalMiningAct
