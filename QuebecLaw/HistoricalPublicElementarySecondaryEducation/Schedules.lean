namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Schedules

/-- E-8.1 repeal schedule, first clause. The target must belong to S.Q. 1984,
    c. 39 as in force on March 1, 1985. -/
def originalConsolidationRepeals
    (verifiedScheduleApplies targetBelongsToMarch1985Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetBelongsToMarch1985Edition ∧ revisedChapterCommenced ∧
    ¬ (622 ≤ targetSection ∧ targetSection ≤ 627) ∧ targetSection ≠ 655

/-- E-8.1 repeal schedule, second clause. The September 1, 1985 update
    repeals section 627 as it read in the specified predecessor edition. -/
def updatingRepealsSection627
    (verifiedScheduleApplies targetIsSection627OfSeptember1985Edition updateCommenced : Prop) :
    Prop :=
  verifiedScheduleApplies ∧ targetIsSection627OfSeptember1985Edition ∧ updateCommenced

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Schedules
