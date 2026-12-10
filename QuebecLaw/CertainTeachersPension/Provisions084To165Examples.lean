import QuebecLaw.CertainTeachersPension.Provisions084To165

namespace QuebecLaw.CertainTeachersPension.Provisions084To165

private def verified : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨True, False⟩

example : moreAdvantageousTransition verified 101 100 True := by
  simp [moreAdvantageousTransition, Applicability.verified, verified]
example : ¬ moreAdvantageousTransition verified 100 100 True := by
  simp [moreAdvantageousTransition, Applicability.verified, verified]
example : ¬ moreAdvantageousTransition unverified 101 100 True := by
  simp [moreAdvantageousTransition, Applicability.verified, unverified]
example : earliestTransitionInstalment verified 19860626 True True := by
  simp [earliestTransitionInstalment, Applicability.verified, verified]
example : ¬ earliestTransitionInstalment verified 19860625 True True := by
  simp [earliestTransitionInstalment, Applicability.verified, verified]
example : formerActSurvival verified 21 19860626 True := by
  simp [formerActSurvival, Applicability.verified, verified]
example : ¬ formerActSurvival verified 18 19860626 True := by
  simp [formerActSurvival, Applicability.verified, verified]
example : preTransitionCaisseSums verified 100 25 75 True True True False := by
  simp [preTransitionCaisseSums, Applicability.verified, verified]
example : ¬ timelyRedemptionAcceptance verified 0 True False False := by
  simp [timelyRedemptionAcceptance, Applicability.verified, verified]
example : ¬ amendScheduleIOrder verified 13 True := by
  simp [amendScheduleIOrder, Applicability.verified, verified]

end QuebecLaw.CertainTeachersPension.Provisions084To165
