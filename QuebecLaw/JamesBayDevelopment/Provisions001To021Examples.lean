import QuebecLaw.JamesBayDevelopment.Provisions001To021

namespace QuebecLaw.JamesBayDevelopment.Provisions001To021

example : statutoryCompanyName = "Société de développement de la Baie James" := rfl

example : ¬ resourceProjectWithinMission True True True True := by
  simp [resourceProjectWithinMission]

example : ¬ draftDirectiveProposalAllowed True True False False True True := by
  simp [draftDirectiveProposalAllowed]

example : ¬ directiveTabledTimely True 16 := by simp [directiveTabledTimely]

example : ¬ governmentAuthorizationRequired True False True := by
  simp [governmentAuthorizationRequired]

example : ¬ subsidiaryThresholdMet False 50 100 := by simp [subsidiaryThresholdMet]
example : subsidiaryThresholdMet False 51 100 := by simp [subsidiaryThresholdMet]
example : subsidiaryThresholdMet True 0 100 := by simp [subsidiaryThresholdMet]

example : internalBylawEffectiveOn True 21 21 none := by
  exact ⟨True.intro, rfl⟩

example : ¬ directorshipTermWithinLimit False 4 := by simp [directorshipTermWithinLimit]

example : directorContinuesAfterTerm True False := by simp [directorContinuesAfterTerm]

example : ¬ boardQuorum True False 3 7 := by simp [boardQuorum]
example : boardQuorum False True 4 7 := by simp [boardQuorum]
example : boardDecisionHasOrdinaryMajority 2 3 := by simp [boardDecisionHasOrdinaryMajority]

end QuebecLaw.JamesBayDevelopment.Provisions001To021
