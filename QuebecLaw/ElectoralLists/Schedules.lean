namespace QuebecLaw.ElectoralLists.Schedules

/-- The L-4.1 consolidation schedule concerns chapter E-3 of the Revised
    Statutes as in force on November 1, 1980. The commencement of revised
    chapter L-4.1 must be established independently. -/
def predecessorEditionRepealed
    (verifiedScheduleApplies belongsToNovember1980E3Edition revisedChapterCommenced : Prop) :
    Prop :=
  verifiedScheduleApplies ∧ belongsToNovember1980E3Edition ∧ revisedChapterCommenced

end QuebecLaw.ElectoralLists.Schedules
