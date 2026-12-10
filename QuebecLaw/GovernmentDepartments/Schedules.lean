namespace QuebecLaw.GovernmentDepartments.Schedules

/-- M-34 repeal schedule, predecessor R.S.Q. 1964, c. 15 as in force on December 31, 1977. -/
def repealsPredecessorChapter
    (specifiedPredecessorVersion revisedChapterInForce verifiedScheduleApplicability : Prop) : Prop :=
  verifiedScheduleApplicability ∧ specifiedPredecessorVersion ∧ revisedChapterInForce

end QuebecLaw.GovernmentDepartments.Schedules
