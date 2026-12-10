import QuebecLaw.LandSurveyors.Provisions001To069

namespace QuebecLaw.LandSurveyors.Provisions001To069

example : ¬ landSurveyorUnderDefinition True False :=
  fun h => h.1

example : orderSealInscriptionComplies "Ordre des arpenteurs-géomètres du Québec" True True :=
  ⟨True.intro, True.intro, rfl⟩

example : ¬ unauthorizedSurveyPracticeProhibited True False False False True True :=
  fun h => h.2.2.2.2.2 True.intro

example : boundaryMarkingCoreComplies True True False True True :=
  ⟨True.intro, fun _ => Or.inr ⟨True.intro, True.intro⟩⟩

example : recordsDepositTimely 90 true True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, by decide⟩

example : ¬ recordsDepositTimely 31 false True True True True :=
  fun h => (by decide : ¬ 31 ≤ 30) h.2.2.2.2

example : differentInterestedRequesterMustReceiveDocument True False True True :=
  ⟨True.intro, True.intro, Or.inr True.intro⟩

end QuebecLaw.LandSurveyors.Provisions001To069
