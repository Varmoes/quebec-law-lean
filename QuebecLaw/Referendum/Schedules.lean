namespace QuebecLaw.Referendum.Schedules

/-- C-64.1 repeal schedule. The predecessor is S.Q. 1978, c. 6 as in
    force on June 1, 1979. The effect is triggered by commencement of
    revised chapter C-64.1 under R-3, s. 17. -/
def consolidationRepealsPredecessor
    (verifiedScheduleApplies targetInJune1979Edition revisedChapterCommenced : Prop) : Prop :=
  verifiedScheduleApplies ∧ targetInJune1979Edition ∧ revisedChapterCommenced

end QuebecLaw.Referendum.Schedules
