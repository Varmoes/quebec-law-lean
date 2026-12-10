import QuebecLaw.HistoricalMineDiseaseIndemnities.Provisions001To016

namespace QuebecLaw.HistoricalMineDiseaseIndemnities.Provisions001To016Examples

open QuebecLaw.HistoricalMineDiseaseIndemnities.Provisions001To016

private def noRecurrence : RecurrenceFacts := ⟨False, False, False⟩

example : historicalClaimScope True True 19850818 noRecurrence :=
  ⟨True.intro, Or.inl ⟨True.intro, by decide⟩⟩

example : ¬ historicalClaimScope True True 19850819 noRecurrence := by
  intro scope
  rcases scope.2 with timely | recurrence
  · exact (by decide : ¬ 19850819 < 19850819) timely.2
  · exact recurrence.1

example : historicalClaimScope True False 20000101 ⟨True, True, True⟩ :=
  ⟨True.intro, Or.inr ⟨True.intro, True.intro, True.intro⟩⟩

example : ¬ historicalClaimScope True False 20000101 ⟨True, True, False⟩ := by
  intro scope
  rcases scope.2 with timely | recurrence
  · exact timely.1
  · exact recurrence.2.2

example : reemploymentIndemnityReduction True True 19850818 noRecurrence True 6000 3250 :=
  ⟨⟨True.intro, Or.inl ⟨True.intro, by decide⟩⟩, True.intro, by decide, by decide⟩

end QuebecLaw.HistoricalMineDiseaseIndemnities.Provisions001To016Examples
