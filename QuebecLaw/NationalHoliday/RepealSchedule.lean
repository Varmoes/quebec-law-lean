namespace QuebecLaw.NationalHoliday.RepealSchedule

/-- The June 1, 1979 version of 1978, chapter 5 is the target of the repeal.
The operative event is the commencement of the revised chapter F-1.1. -/
def targetVersionDate : Nat := 19790601

def initialRepealApplies (sectionOfTargetVersion revisedChapterCommenced : Bool)
    (sectionNumber : Nat) : Bool :=
  sectionOfTargetVersion && revisedChapterCommenced && sectionNumber ≠ 10

end QuebecLaw.NationalHoliday.RepealSchedule
