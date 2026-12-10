import QuebecLaw.MunicipalAffairsMinistry.Provisions057To084

namespace QuebecLaw.MunicipalAffairsMinistry.Provisions057To084

example : regionalDevelopmentFundAffirmativeVoteGate True 1 := fun _ => by decide
example : regionalAdditionalBoardMemberCapComplies 2 6 := by
  unfold regionalAdditionalBoardMemberCapComplies
  decide
example : regionalExecutiveMembershipComplies True 1 3 := ⟨trivial, by decide⟩
example : regionalBoardPublicMeetingDutyComplies False False := id
example : regionsFundRegionalCouncilVoteCarries 3 5 501 1000 := ⟨by decide, by decide⟩
example : ¬ regionsFundRegionalCouncilVoteCarries 3 5 500 1000 :=
  fun h => (by decide : ¬ 1000 < 2 * 500) h.2

end QuebecLaw.MunicipalAffairsMinistry.Provisions057To084
