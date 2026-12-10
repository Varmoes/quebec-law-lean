namespace QuebecLaw.PetroleumArchive

/-- C-31 repeal schedule for 1971, c. 33 as in force December 31, 1977. -/
def petroleumTradeConsolidationRepeals (verifiedScheduleApplies namedPredecessorProvision
    revisedChapterInForce : Prop) (sectionNumber : Nat) : Prop :=
  verifiedScheduleApplies ∧ namedPredecessorProvision ∧ revisedChapterInForce ∧
    sectionNumber ≠ 37

/-- P-30.01 repeal schedule for P-29.1 as in force August 1, 2008. -/
def petroleumProductsConsolidationRepeals (verifiedScheduleApplies namedPredecessorProvision
    revisedChapterInForce : Prop) : Prop :=
  verifiedScheduleApplies ∧ namedPredecessorProvision ∧ revisedChapterInForce

end QuebecLaw.PetroleumArchive
