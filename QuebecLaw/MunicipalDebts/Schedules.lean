namespace QuebecLaw.MunicipalDebts.Schedules

/-- R-3, s. 17 repeals the predecessor R.S.Q. 1964, c. 171 as in force on
    December 31, 1977, when the revised chapter D-7 comes into force. -/
def predecessorChapterRepealed
    (matchesPredecessorVersion revisedChapterCommenced : Prop) : Prop :=
  matchesPredecessorVersion ∧ revisedChapterCommenced

end QuebecLaw.MunicipalDebts.Schedules
