import QuebecLaw.MasterPipeMechanics.Provisions001To035

namespace QuebecLaw.MasterPipeMechanics.Provisions001To035

example : ¬ corporationMembershipEntitlement True True True False :=
  fun h => h.1

example : meetingQuestionPassesByOrdinaryMajority 6 10 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide, by decide⟩

example : ¬ meetingQuestionPassesByOrdinaryMajority 5 10 True True True :=
  fun h => (by decide : ¬ 10 < 2 * 5) h.2.2.2.2

example : chairCastingVoteAvailable True True True :=
  ⟨True.intro, True.intro, True.intro⟩

example : committeeMemberDeemedResigned 3 True False True :=
  ⟨True.intro, True.intro, by decide, False.elim⟩

example : ¬ committeeMemberDeemedResigned 3 True True True :=
  fun h => h.2.2.2 True.intro

example : listedWorkDoesNotContravene False True False True False True :=
  ⟨True.intro, Or.inr (Or.inl ⟨True.intro, Or.inr True.intro⟩)⟩

example : ¬ membershipRequiredToPractiseTrade True False True True :=
  fun h => h.2.2.2 True.intro

end QuebecLaw.MasterPipeMechanics.Provisions001To035
