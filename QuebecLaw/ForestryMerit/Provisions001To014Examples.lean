import QuebecLaw.ForestryMerit.Provisions001To014

namespace QuebecLaw.ForestryMerit.Provisions001To014

example : awardConfersOrderMembership ⟨True⟩ False False True := by
  simp [awardConfersOrderMembership]

example : ¬ exceptionalMeritAwardGate ⟨False⟩ True True := by
  simp [exceptionalMeritAwardGate]

end QuebecLaw.ForestryMerit.Provisions001To014
