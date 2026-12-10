namespace QuebecLaw.MunicipalTerritorySpecial.Schedules

/-- The schedule excludes section 22 and the specified part of section 20.
    Identifying that part requires the historical text. -/
def predecessorRepealTriggered (year chapter versionDateYYYYMMDD sectionNumber : Nat)
    (chapterO8CameIntoForce : Prop) (withinExcludedPartOfSection20 : Bool) : Prop :=
  year = 1971 ∧ chapter = 54 ∧ versionDateYYYYMMDD = 19771231 ∧
    chapterO8CameIntoForce ∧ sectionNumber ≠ 22 ∧
    (sectionNumber = 20 → withinExcludedPartOfSection20 = false)

end QuebecLaw.MunicipalTerritorySpecial.Schedules
