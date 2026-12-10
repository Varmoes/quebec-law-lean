namespace QuebecLaw.MiningArchive

/-- G-1.01 repeal schedule, for 2001, c. 12 as in force on April 1, 2002. -/
def geologistsConsolidationRepeals (verifiedScheduleApplies namedPredecessorProvision
    revisedChapterInForce : Prop) (sectionNumber : Nat) : Prop :=
  verifiedScheduleApplies ∧ namedPredecessorProvision ∧ revisedChapterInForce ∧
    sectionNumber ≠ 25

/-- C-47 repeal schedule, for R.S. 1964, c. 283 as in force on December 31, 1977. -/
def miningCompaniesConsolidationRepeals (verifiedScheduleApplies namedPredecessorProvision
    revisedChapterInForce : Prop) : Prop :=
  verifiedScheduleApplies ∧ namedPredecessorProvision ∧ revisedChapterInForce

end QuebecLaw.MiningArchive
