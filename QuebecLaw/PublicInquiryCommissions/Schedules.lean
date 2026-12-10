namespace QuebecLaw.PublicInquiryCommissions.Schedules

/-- C-37 repeal schedule. The target is R.S.Q. 1964, c. 11 as in force
    on December 31, 1977. Establish the revised chapter’s commencement separately. -/
def consolidationRepeals
    (verifiedScheduleApplies targetInDecember1977Edition revisedChapterCommenced : Prop) :
    Prop :=
  verifiedScheduleApplies ∧ targetInDecember1977Edition ∧ revisedChapterCommenced

end QuebecLaw.PublicInquiryCommissions.Schedules
