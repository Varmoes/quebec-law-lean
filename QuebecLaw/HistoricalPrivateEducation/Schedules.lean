namespace QuebecLaw.HistoricalPrivateEducation.Schedules

/-- E-9 repeal schedule, first clause. The target must be part of S.Q. 1968,
    c. 67 as in force on December 31, 1977. Numbered exceptions use their
    whole-section labels. -/
def originalConsolidationRepeals
    (verifiedScheduleApplies targetBelongsTo1977Edition revisedChapterCommenced : Prop)
    (targetSectionLabel : String) : Prop :=
  verifiedScheduleApplies ∧ targetBelongsTo1977Edition ∧ revisedChapterCommenced ∧
    targetSectionLabel ∉ ["74", "75", "77", "78", "79", "80"]

/-- E-9 repeal schedule, second clause. Applies to the November 1, 1980
    edition of section 62a on commencement of that update. -/
def consolidationUpdateRepealsSection62a
    (verifiedScheduleApplies targetIsSection62aOf1980Edition updateCommenced : Prop) : Prop :=
  verifiedScheduleApplies ∧ targetIsSection62aOf1980Edition ∧ updateCommenced

end QuebecLaw.HistoricalPrivateEducation.Schedules
