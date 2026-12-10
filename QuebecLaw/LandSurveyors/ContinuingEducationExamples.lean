import QuebecLaw.LandSurveyors.ContinuingEducation

namespace QuebecLaw.LandSurveyors.ContinuingEducation

example : ¬ referencePeriodTrainingQuotaMet 36 True True False :=
  fun h => h.1

example : referencePeriodTrainingQuotaMet 36 True True True :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ referencePeriodTrainingQuotaMet 35 True True True :=
  fun h => (by decide : ¬ 36 ≤ 35) h.2.2.2

example : ¬ advanceRecognitionApplicationComplies 59 True True True :=
  fun h => (by decide : ¬ 60 ≤ 59) h.2.2.2

example : ¬ recognitionDecisionProcedureComplies 60 15 True True False True True :=
  fun h => h.2.2.2.1 True.intro

example : trainingExemptionGround False True False False True True :=
  ⟨True.intro, Or.inr (Or.inr True.intro)⟩

example : ¬ unremediedDefaultTriggersStrikingOff True False True True :=
  fun h => h.2.2.1

example : strikingOffRemainsInForce True True False True :=
  ⟨True.intro, True.intro, fun completion => completion.2⟩

end QuebecLaw.LandSurveyors.ContinuingEducation
