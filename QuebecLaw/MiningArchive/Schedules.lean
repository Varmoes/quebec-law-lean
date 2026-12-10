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

/-- The V-6 and V-7 repeal schedules apply to different predecessor chapters
    of the Revised Statutes, 1964, as in force on December 31, 1977. -/
inductive MiningSettlementSchedule
  | villages | towns

def MiningSettlementSchedule.predecessorChapter : MiningSettlementSchedule → Nat
  | .villages => 195
  | .towns => 194

def miningSettlementConsolidationRepeals (schedule : MiningSettlementSchedule)
    (verifiedScheduleApplies provisionInNamedVersion revisedChapterInForce : Prop)
    (predecessorChapter : Nat) : Prop :=
  verifiedScheduleApplies ∧ provisionInNamedVersion ∧ revisedChapterInForce ∧
    predecessorChapter = schedule.predecessorChapter

end QuebecLaw.MiningArchive
