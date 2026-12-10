namespace QuebecLaw.HistoricalGovernmentCommunications.Schedules

/-- M-23.01 repeal schedule for S.Q. 1986, c. 52 as in force on September 1, 1986. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterInForce
      verifiedHistoricalScheduleApplicability : Prop) : Prop :=
  verifiedHistoricalScheduleApplicability ∧ sectionInSpecifiedPredecessorEdition ∧
    revisedChapterInForce ∧ predecessorSection ≠ 28

end QuebecLaw.HistoricalGovernmentCommunications.Schedules
