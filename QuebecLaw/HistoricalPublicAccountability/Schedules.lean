namespace QuebecLaw.HistoricalPublicAccountability.Schedules

/-- The I-4.1 schedule reaches the March 1, 1996 version of chapter R-2.3
    upon verified commencement of revised chapter I-4.1. -/
def consolidationRepeals
    (verifiedScheduleApplies targetInMarch1996R23 revisedChapterCommenced : Prop) : Prop :=
  verifiedScheduleApplies ∧ targetInMarch1996R23 ∧ revisedChapterCommenced

end QuebecLaw.HistoricalPublicAccountability.Schedules
