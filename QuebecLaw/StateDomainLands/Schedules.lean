namespace QuebecLaw.StateDomainLands.Schedules

/-- An original-survey identifier. Modern parcel identity is resolved externally. -/
structure SurveyLot where
  township : String
  range : String
  lot : Nat
  deriving DecidableEq, Repr

def scheduleIExamplesOfWholeLots : List SurveyLot :=
  [⟨"Antoine", "I", 25⟩, ⟨"Arago", "I", 23⟩, ⟨"Boyer", "VI", 25⟩,
   ⟨"Campbell", "I", 16⟩, ⟨"Campbell", "II", 22⟩,
   ⟨"Campbell", "III", 17⟩, ⟨"Campbell", "Sud-Est", 40⟩]

/-- Initial Schedule I reservation branch of s. 45.2.1. Later notices are separate. -/
def scheduleIReserveInitiallyRetained (scheduleIListedLand affectedByReserve : Prop) : Prop :=
  scheduleIListedLand ∧ affectedByReserve

/-- Selected original-survey entries in Schedule II, with De Calonne range I expanded. -/
def scheduleIIExamplesOfWholeLots : List SurveyLot :=
  [⟨"Alleyn", "VI", 9⟩, ⟨"Alleyn", "VII", 5⟩, ⟨"Alton", "V", 3⟩,
   ⟨"Belleau", "I", 34⟩, ⟨"Belleau", "I", 38⟩, ⟨"De Calonne", "II", 3⟩] ++
  ([2, 3, 4, 5, 6, 11, 12, 13, 14, 16, 17, 18, 19, 31, 32, 33, 36, 37].map
    fun lot => ⟨"De Calonne", "I", lot⟩)

/-- Schedule II and s. 45.4 apply by parcel listing or by frontage on a listed river segment. -/
def scheduleIIRightOfWayApplies
    (listedLand bordersListedRiverSegment affectedByReserveOn19871112
      exemptedByEffectiveMinisterialOrder : Prop) : Prop :=
  (listedLand ∨ bordersListedRiverSegment) ∧ affectedByReserveOn19871112 ∧
    ¬ exemptedByEffectiveMinisterialOrder

def scheduleIIRiparianStripDepthMetres : Nat := 10

/-- Date of the repealed version of S.Q. 1987, c. 23. -/
def sourceChapterVersionDate : Nat := 19870901

def predecessorSectionRepealed (sectionNumber : Nat) (revisedChapterT8_1InForce : Prop) : Prop :=
  revisedChapterT8_1InForce ∧ sectionNumber ≠ 76 ∧ sectionNumber ≠ 99

end QuebecLaw.StateDomainLands.Schedules
