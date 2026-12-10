namespace QuebecLaw.MunicipalFranchises.Schedules

/-- The repeal concerns R.S.Q. 1964, c. 184 as in force on December 31, 1977. -/
def predecessorChapterRepealed
    (matchesPredecessorVersion revisedChapterCommenced : Prop) : Prop :=
  matchesPredecessorVersion ∧ revisedChapterCommenced

end QuebecLaw.MunicipalFranchises.Schedules
