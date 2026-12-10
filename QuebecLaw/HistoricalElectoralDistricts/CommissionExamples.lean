import QuebecLaw.HistoricalElectoralDistricts.Commission

namespace QuebecLaw.HistoricalElectoralDistricts.Commission

private def historical : Context := ⟨19790101, True, fun _ => True, fun _ => False⟩
private def withoutSaving : Context := ⟨19800110, True, fun _ => True, fun _ => False⟩
private def withSaving : Context := ⟨19800110, True, fun _ => True, fun p => p = "8"⟩

example : historicalDistrictElectorCount historical 32000 True False False := by
  simp [historicalDistrictElectorCount, Context.sectionApplies, historical]

example : historicalDistrictElectorCount historical 24000 True True False := by
  simp [historicalDistrictElectorCount, Context.sectionApplies, historical]

example : ¬ historicalDistrictElectorCount historical 23999 True True False := by
  simp [historicalDistrictElectorCount, Context.sectionApplies, historical]

example : historicalDistrictElectorCount historical 23000 True False True := by
  simp [historicalDistrictElectorCount, Context.sectionApplies, historical]

example : ¬ historicalDistrictElectorCount withoutSaving 32000 True False False := by
  simp [historicalDistrictElectorCount, Context.sectionApplies, withoutSaving]

example : historicalDistrictElectorCount withSaving 32000 True False False := by
  simp [historicalDistrictElectorCount, Context.sectionApplies, withSaving]

example : ¬ commissionEstablished withSaving True := by
  simp [commissionEstablished, Context.sectionApplies, withSaving]

example : postElectionDelimitationReview historical True True True True 5 6 5 := by
  simp [postElectionDelimitationReview, Context.sectionApplies, historical]

example : ¬ postElectionDelimitationReview historical True True True True 5 7 5 := by
  simp [postElectionDelimitationReview, Context.sectionApplies, historical]

end QuebecLaw.HistoricalElectoralDistricts.Commission
