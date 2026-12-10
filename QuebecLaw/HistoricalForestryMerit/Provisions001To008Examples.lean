import QuebecLaw.HistoricalForestryMerit.Provisions001To008

namespace QuebecLaw.HistoricalForestryMerit.Provisions001To008

example : listedOrderAwardPair ⟨True⟩ "Officer" "Great merit" := by
  simp [listedOrderAwardPair]

example : ¬ competitionAwardGate ⟨False⟩ True True True := by
  simp [competitionAwardGate]

end QuebecLaw.HistoricalForestryMerit.Provisions001To008
