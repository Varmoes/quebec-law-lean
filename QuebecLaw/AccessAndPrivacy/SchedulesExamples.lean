import QuebecLaw.AccessAndPrivacy.Schedules

namespace QuebecLaw.AccessAndPrivacy.Schedules

example : preservedUnderScheduleA (.referendumAppendixTwo 155) := Or.inr ⟨by decide, by decide⟩

example : ¬ preservedUnderScheduleA (.referendumAppendixTwo 60) := by
  unfold preservedUnderScheduleA
  decide

example : ¬ oathContainsScheduleBCommitments ⟨True, True, True, True, True, False⟩ := by
  simp [oathContainsScheduleBCommitments]

example : ¬ historicalRepealScope .initial (.numberedSection 183) := by
  simp [historicalRepealScope]

example : repealedAtConsolidation .july1984 .scheduleA True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ repealedAtConsolidation .march1986 (.numberedSection 16) True False := by
  simp [repealedAtConsolidation]

end QuebecLaw.AccessAndPrivacy.Schedules
