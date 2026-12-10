import QuebecLaw.CreeInuitNaskapiEducation.Provisions651To700

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions651To700

example : referendumDateAndNoticeTimely True True True 90 15 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : ¬ referendumDateAndNoticeTimely True True True 91 15 :=
  fun h => (by decide : ¬ 91 ≤ 90) h.2.2.2.1

example : creeSchoolBylawInForce True True True False 40 :=
  ⟨trivial, trivial, trivial, (fun h => h), by decide⟩

example : ¬ creeSchoolBylawInForce True True True True 40 :=
  fun h => h.2.2.2.1 trivial

example : nonCreePersonMayVoteForCommunitySeat True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ordinaryRemoteParticipationAllowed True True True True 5 3 :=
  ⟨trivial, trivial, trivial, trivial, by decide, by decide⟩

example : ¬ ordinaryRemoteParticipationAllowed True True True True 6 3 :=
  fun h => (by decide : ¬ 6 < 2 * 3) h.2.2.2.2.2

example : ¬ schoolCommitteeCompositionConditions True True True True False 5 6 :=
  fun h => h.2.2.2.2.2.2 (by decide)

end QuebecLaw.CreeInuitNaskapiEducation.Provisions651To700
