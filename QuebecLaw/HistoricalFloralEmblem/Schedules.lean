namespace QuebecLaw.HistoricalFloralEmblem.Schedules

/-- E-5 repeal schedule. Its predecessor is chapter 3 of the 1964 Revised Statutes. -/
def repealScheduleApplies
    (predecessorChapterAsInForceDecember31_1977 revisedChapterE5InForce
      verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ predecessorChapterAsInForceDecember31_1977 ∧
    revisedChapterE5InForce

end QuebecLaw.HistoricalFloralEmblem.Schedules
