import QuebecLaw.Referendum.Provisions001To027

namespace QuebecLaw.Referendum.Provisions001To027

private def applicable : Context := ⟨fun _ => True⟩
private def unverified : Context := ⟨fun _ => False⟩

example : regulatedExpensePeriod applicable 1 12 12 := by
  simp [regulatedExpensePeriod, applicable]

example : ¬ referendumAppealException applicable True False := by
  simp [referendumAppealException, applicable]

example : referendumWritMinimumDelay applicable 18 := by
  simp [referendumWritMinimumDelay, applicable]

example : ¬ referendumWritMinimumDelay applicable 17 := by
  simp [referendumWritMinimumDelay, applicable]

example : ¬ referendumWritMinimumDelay unverified 18 := by
  simp [referendumWritMinimumDelay, unverified]

example : noMemberProvisionalCommitteeInvitation applicable True True 20 := by
  simp [noMemberProvisionalCommitteeInvitation, applicable]

example : ¬ noMemberProvisionalCommitteeInvitation applicable True True 21 := by
  simp [noMemberProvisionalCommitteeInvitation, applicable]

example : affiliationApplicationAndDecision applicable 7 7 := by
  simp [affiliationApplicationAndDecision, applicable]

example : ¬ referendumOptionBooklet applicable True True False 10 := by
  simp [referendumOptionBooklet, applicable]

end QuebecLaw.Referendum.Provisions001To027
