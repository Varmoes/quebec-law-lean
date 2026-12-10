import QuebecLaw.HistoricalPrivateEducation.Provisions046To089

namespace QuebecLaw.HistoricalPrivateEducation.Provisions046To089

example : historicalApplicability True 19930630 False :=
  ⟨trivial, Or.inl (by decide)⟩

example : ¬ historicalApplicability True 19930701 False :=
  fun h => h.2.elim (by decide) False.elim

example : historicalApplicability True 19930701 True :=
  ⟨trivial, Or.inr trivial⟩

example : engagementCancellationConditionsMet True True False False 10 :=
  ⟨trivial, trivial, (fun h => h), (fun h => h), by decide⟩

example : ¬ engagementCancellationConditionsMet True True False True 10 :=
  fun h => h.2.2.2.1 trivial

example : partialCourseChargeWithinLimits True True False 80 20 100 :=
  ⟨trivial, trivial, (fun h => h), by decide, by decide⟩

example : ¬ partialCourseChargeWithinLimits True True False 90 20 100 :=
  fun h => (by decide : ¬ 90 + 20 ≤ 100) h.2.2.2.2

example : ¬ noLessonIndemnityWithinLimit True True False 11 100 :=
  fun h => (by decide : ¬ 10 * 11 ≤ 100) h.2.2.2

example : institutionFineInRange True True true 1000 :=
  ⟨trivial, trivial, by decide, by decide⟩

end QuebecLaw.HistoricalPrivateEducation.Provisions046To089
