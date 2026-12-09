namespace QuebecLaw.AdministrativeJustice.RepealSchedule

/-- The target is chapter 54 of the statutes of 1996 as in force on April 1,
1998. The repeal takes effect on commencement of the revised chapter J-3. -/
def targetVersionDate : Nat := 19980401

def consolidationRepealApplies (withinTargetVersion revisedChapterCommenced : Bool)
    (sectionNumber : Nat) : Bool :=
  withinTargetVersion && revisedChapterCommenced && sectionNumber ≠ 201

end QuebecLaw.AdministrativeJustice.RepealSchedule
