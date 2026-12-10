namespace QuebecLaw.HistoricalPublicInfrastructure.Schedules

/-- M-1.2 repeal schedule under R-3, s. 9. Commencement of the
revised chapter is a separately established historical fact. -/
def predecessorProvisionRepealed
    (year chapter versionDateYYYYMMDD sectionNumber : Nat)
    (revisedChapterM12CameIntoForce : Prop) : Prop :=
  year = 2007 ∧ chapter = 38 ∧ versionDateYYYYMMDD = 20080801 ∧
    sectionNumber ≠ 9 ∧ revisedChapterM12CameIntoForce

end QuebecLaw.HistoricalPublicInfrastructure.Schedules
