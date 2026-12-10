namespace QuebecLaw.ForestStandards2017.RoadClassesAndWorkPeriods

/-- Original Schedule 4 road and path categories. The source determines the
    category of a real road from more characteristics than the modeled subset. -/
inductive RoadClass where
  | unclassified | class1 | class2 | class3 | class4 | class5
  | motorizedAllTerrainPath | otherPath | winterRoad
  deriving BEq, DecidableEq, Repr

inductive RightOfWayWidth where
  | listedWidthCm (width : Nat)
  | strictlyBelowCm (limit : Nat)
  deriving BEq, DecidableEq, Repr

def rightOfWayTableEntry : RoadClass → RightOfWayWidth
  | .unclassified | .class1 => .listedWidthCm 3500
  | .class2 | .class3 => .listedWidthCm 3000
  | .class4 => .listedWidthCm 2500
  | .class5 | .winterRoad => .listedWidthCm 2000
  | .motorizedAllTerrainPath => .strictlyBelowCm 1000
  | .otherPath => .strictlyBelowCm 300

/-- Published roadway width bands in centimetres. The upper bound, where
    present, is exclusive. Neither paths nor winter roads have an entry. -/
def roadwayWidthBand : RoadClass → Option (Nat × Option Nat)
  | .unclassified => some (910, none)
  | .class1 => some (850, some 910)
  | .class2 => some (800, some 850)
  | .class3 => some (750, some 800)
  | .class4 => some (550, some 750)
  | .class5 => some (400, some 550)
  | .motorizedAllTerrainPath | .otherPath | .winterRoad => none

def hasListedRoadwayWidth (verifiedOriginalEditionApplicability : Prop)
    (road : RoadClass) (widthCm : Nat) : Prop :=
  verifiedOriginalEditionApplicability ∧
    ∃ lower upper, roadwayWidthBand road = some (lower, upper) ∧ lower ≤ widthCm ∧
      match upper with
      | none => True
      | some bound => widthCm < bound

inductive RoadWorkClass where
  | bridge | culvert | rudimentaryStructure | removableStructure
  deriving BEq, DecidableEq, Repr

def listedRoadWorks : RoadClass → List RoadWorkClass
  | .unclassified | .class1 | .class2 | .class3 | .class4 | .class5
  | .motorizedAllTerrainPath => [.bridge, .culvert]
  | .otherPath => [.culvert, .rudimentaryStructure]
  | .winterRoad => [.removableStructure]

def roadWorkListed (verifiedOriginalEditionApplicability : Prop)
    (road : RoadClass) (work : RoadWorkClass) : Prop :=
  verifiedOriginalEditionApplicability ∧ work ∈ listedRoadWorks road

/-- A region 10 location is separately classified north or south of 55°.
    Classification at the boundary itself requires external determination. -/
inductive WorkRegion where
  | region1 | region2 | region3 | region4 | region5 | region6
  | region7 | region8 | region9 | region10South | region10North
  | region11 | region12 | region13 | region14 | region15 | region16 | region17
  deriving BEq, DecidableEq, Repr

inductive FishCalendarClass where
  | speciesOfInterest | salmonids | salmonOrOuananiche
  deriving BEq, DecidableEq, Repr

/-- Fish named in the schedule's first three footnotes. The labels do not
    determine the species of an observed specimen. -/
inductive ListedFish where
  | smallmouthBass | walleye | sauger | rainbowSmelt | northernPike | muskellunge | yellowPerch
  | lakeWhitefish | brookTrout | lakeTrout | salmon | ouananiche
  deriving BEq, DecidableEq, Repr

def fishCalendarClass : ListedFish → FishCalendarClass
  | .smallmouthBass | .walleye | .sauger | .rainbowSmelt | .northernPike
  | .muskellunge | .yellowPerch => .speciesOfInterest
  | .lakeWhitefish | .brookTrout | .lakeTrout => .salmonids
  | .salmon | .ouananiche => .salmonOrOuananiche

/-- The legal occurrence zone contains the proposed work area and the first
    100 metres downstream. Listed status and actual presence or past presence
    come from the statutory occurrence evidence. -/
def occurrenceWithinScheduleZone
    (verifiedOriginalEditionApplicability listedOccurrence inWorkArea
      inFirstHundredMetresDownstream : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ listedOccurrence ∧
    (inWorkArea ∨ inFirstHundredMetresDownstream)

/-- Month/day codes in MMDD form. The end can precede the start for a
    period that crosses New Year. Calendar date validity is supplied. -/
structure MonthDayPeriod where
  start : Nat
  finish : Nat
  deriving BEq, DecidableEq, Repr

structure Schedule5Periods where
  interest : MonthDayPeriod
  salmonids : MonthDayPeriod
  salmonOrOuananiche : MonthDayPeriod
  deriving BEq, DecidableEq, Repr

def regionPeriods : WorkRegion → Schedule5Periods
  | .region1 => ⟨⟨0601, 0331⟩, ⟨0601, 0930⟩, ⟨0601, 0930⟩⟩
  | .region2 => ⟨⟨0715, 0415⟩, ⟨0601, 0915⟩, ⟨0701, 0915⟩⟩
  | .region3 => ⟨⟨0715, 0415⟩, ⟨0615, 0915⟩, ⟨0701, 0915⟩⟩
  | .region4 => ⟨⟨0715, 0331⟩, ⟨0601, 0915⟩, ⟨0615, 0915⟩⟩
  | .region5 => ⟨⟨0615, 0331⟩, ⟨0615, 0915⟩, ⟨0615, 0915⟩⟩
  | .region6 => ⟨⟨0801, 0331⟩, ⟨0515, 0915⟩, ⟨0515, 0915⟩⟩
  | .region7 => ⟨⟨0715, 0331⟩, ⟨0601, 0930⟩, ⟨0601, 0930⟩⟩
  | .region8 => ⟨⟨0615, 0415⟩, ⟨0515, 0930⟩, ⟨0101, 1231⟩⟩
  | .region9 => ⟨⟨0801, 0415⟩, ⟨0601, 0915⟩, ⟨0701, 0915⟩⟩
  | .region10South => ⟨⟨0715, 0415⟩, ⟨0601, 0915⟩, ⟨0701, 0731⟩⟩
  | .region10North => ⟨⟨0715, 0415⟩, ⟨0701, 0731⟩, ⟨0701, 0731⟩⟩
  | .region11 => ⟨⟨0701, 0430⟩, ⟨0601, 0915⟩, ⟨0801, 0930⟩⟩
  | .region12 => ⟨⟨0701, 0331⟩, ⟨0615, 0915⟩, ⟨0615, 0915⟩⟩
  | .region13 => ⟨⟨0801, 0331⟩, ⟨0515, 0915⟩, ⟨0515, 0915⟩⟩
  | .region14 => ⟨⟨0715, 0331⟩, ⟨0601, 0915⟩, ⟨0601, 0915⟩⟩
  | .region15 => ⟨⟨0701, 0331⟩, ⟨0601, 0930⟩, ⟨0601, 0831⟩⟩
  | .region16 => ⟨⟨0801, 0331⟩, ⟨0515, 0915⟩, ⟨0101, 1231⟩⟩
  | .region17 => ⟨⟨0715, 0331⟩, ⟨0601, 0915⟩, ⟨0615, 0930⟩⟩

def listedPeriod (region : WorkRegion) : FishCalendarClass → MonthDayPeriod
  | .speciesOfInterest => (regionPeriods region).interest
  | .salmonids => (regionPeriods region).salmonids
  | .salmonOrOuananiche => (regionPeriods region).salmonOrOuananiche

def withinMonthDayPeriod (period : MonthDayPeriod) (monthDay : Nat) : Prop :=
  if period.start ≤ period.finish then period.start ≤ monthDay ∧ monthDay ≤ period.finish
  else period.start ≤ monthDay ∨ monthDay ≤ period.finish

/-- The ordinary single-class table route is subject to the occurrence rule.
    The caller supplies the applicable species class and verified date. -/
def ordinaryWorkWindowSatisfied
    (verifiedOriginalEditionApplicability validCalendarDate listedOccurrenceInZone : Prop)
    (region : WorkRegion) (fishClass : FishCalendarClass) (monthDay : Nat) : Prop :=
  verifiedOriginalEditionApplicability ∧ validCalendarDate ∧ ¬ listedOccurrenceInZone ∧
    withinMonthDayPeriod (listedPeriod region fishClass) monthDay

/-- The note for species of interest and salmonids together uses a separate
    classified combined window. Authorization means a verified s. 92(3)
    authorization covering the proposal in question. -/
def jointFishClassWorkWindowSatisfied
    (verifiedOriginalEditionApplicability withinCombinedPeriod listedOccurrenceInZone
      section92Authorization : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧
    ((withinCombinedPeriod ∧ ¬ listedOccurrenceInZone) ∨ section92Authorization)

def occurrenceWorkProhibited
    (verifiedOriginalEditionApplicability listedOccurrenceInZone section92Authorization : Prop) : Prop :=
  verifiedOriginalEditionApplicability ∧ listedOccurrenceInZone ∧ ¬ section92Authorization

end QuebecLaw.ForestStandards2017.RoadClassesAndWorkPeriods
