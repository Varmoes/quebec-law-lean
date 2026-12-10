namespace QuebecLaw.Railways.Schedules

/-- Under R-3, s. 9, the predecessor S.Q. 1993, c. 75 as in force
    September 1, 1994 is repealed on the commencement of revised C-14.1,
    except for section 60. -/
def predecessorSectionRepealed (matchesPredecessorVersion revisedChapterCommenced : Prop)
    (sectionNumber : Nat) : Prop :=
  matchesPredecessorVersion ∧ revisedChapterCommenced ∧ sectionNumber ≠ 60

end QuebecLaw.Railways.Schedules
