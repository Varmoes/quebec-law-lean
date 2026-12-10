import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions251To300

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions251To300

private def verified : HistoricalContext := ⟨True⟩

example : leadershipVoteThreshold verified 6 9 := ⟨trivial, by decide⟩

example : ¬ leadershipVoteThreshold verified 5 9 :=
  fun h => (by decide : ¬ 3 * 5 ≥ 2 * 9) h.2

example : ¬ educationalPlanDelegation verified True True True False :=
  fun h => h.2.2.2.2

example : registrationInstructionDefault verified none (some .protestant) .protestant :=
  ⟨trivial, rfl⟩

example : registrationInstructionDefault verified none none .moral :=
  ⟨trivial, rfl⟩

example : ¬ transferOrExpulsion verified True True True True False :=
  fun h => h.2.2.2.2 trivial

example : schoolDayCare verified True False True False False := by
  simp [schoolDayCare, verified]

example : ¬ teacherEngagement ⟨False⟩ True False :=
  fun h => h.1

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions251To300
