namespace QuebecLaw.HistoricalRoads.Schedules

/-- R-3, s. 17. The schedule affects R.S.Q. 1964, c. 133 as in force
    December 31, 1977, on commencement of revised chapter V-8. -/
def predecessorChapterRepealed
    (matchesPredecessorVersion revisedChapterCommenced : Prop) : Prop :=
  matchesPredecessorVersion ∧ revisedChapterCommenced

end QuebecLaw.HistoricalRoads.Schedules
