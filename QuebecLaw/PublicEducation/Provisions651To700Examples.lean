import QuebecLaw.PublicEducation.Provisions651To700

namespace QuebecLaw.PublicEducation.Provisions651To700

example : headOfficeRequirementsMet True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

example : ¬ substituteMaySitAndVote True True False True :=
  fun h => h.2.2.1

example : directorTerminationVoteMet True True 4 6 :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩

example : ¬ directorTerminationVoteMet True True 3 6 :=
  fun h => (by decide : ¬ 2 * 6 ≤ 3 * 3) h.2.2.2.2

example : agreementRevenuesRemitted True True 500 800 100 1200 :=
  ⟨trivial, trivial, by decide, rfl⟩

example : remainderAllocationCompliant True True True True 2 3 :=
  ⟨trivial, trivial, trivial, trivial, by decide, by decide, by decide⟩

example : ¬ remainderAllocationCompliant True True False True 6 6 :=
  fun h => h.2.2.1

end QuebecLaw.PublicEducation.Provisions651To700
