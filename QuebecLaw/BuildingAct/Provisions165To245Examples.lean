import QuebecLaw.BuildingAct.Provisions165To245

namespace QuebecLaw.BuildingAct.Provisions165To245

example : ¬ certificateRegisterComplies True True True False :=
  fun applies => applies.1

example : meetingVotePasses 13 7 4 True True :=
  ⟨True.intro, by decide, by decide, by decide, True.intro, by decide⟩

example : ¬ meetingVotePasses 13 6 6 True True :=
  fun passes => (by decide : ¬ 13 < 2 * 6) passes.2.2.2.1

example : ¬ meetingNoticeWaived False True True True := by
  intro waiver
  rcases waiver.2 with explicit | byAttendance
  · exact explicit
  · exact byAttendance.2 True.intro

example : ¬ registeredOrderAffectsPurchaser True True False True :=
  fun applies => applies.2.2.2

example : adverseDecisionProcedureComplies 10 True True True True :=
  ⟨True.intro, True.intro, by decide, True.intro, True.intro⟩

example : ¬ suspectedViolationDisclosurePermitted True False True True :=
  fun applies => applies.2.2.2 True.intro

end QuebecLaw.BuildingAct.Provisions165To245
