import QuebecLaw.MontrealTransportReorganization.Provisions095To142

namespace QuebecLaw.MontrealTransportReorganization.Provisions095To142

example : previousPlanDeemedNetworkPlan True True True False :=
  ⟨trivial, trivial, trivial, id⟩

example : ¬ montrealInterimRulesContinue True := fun h => h trivial

example : ¬ authorityBoardMayDecide True True := fun h => h.2 trivial

example : ministerMayCancelDecision True True True 20160719 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : transitionalRegulationConditions True True 15 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ firstHighwaySafetyRegulationPublicationPermitted True 19 :=
  fun h => (by decide : ¬ 20 ≤ 19) h.2

example : responsibleAuthority = .ministerOfTransport := rfl

end QuebecLaw.MontrealTransportReorganization.Provisions095To142
