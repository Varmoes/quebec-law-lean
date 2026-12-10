namespace QuebecLaw.MunicipalIndustrialImmovables.Schedules

/-- The provision must belong to S.Q. 1984, c. 10 as in force on July 1, 1984.
    The repeal under R-3, s. 17, is triggered by commencement of revised I-0.1. -/
def predecessorSectionRepealed
    (matchesPredecessorVersion revisedChapterCommenced : Prop)
    (sectionNumber : Nat) : Prop :=
  matchesPredecessorVersion ∧ revisedChapterCommenced ∧
    sectionNumber ≠ 21

end QuebecLaw.MunicipalIndustrialImmovables.Schedules
