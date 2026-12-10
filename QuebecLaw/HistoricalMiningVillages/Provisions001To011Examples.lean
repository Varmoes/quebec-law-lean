import QuebecLaw.HistoricalMiningVillages.Provisions001To011

namespace QuebecLaw.HistoricalMiningVillages.Provisions001To011

example : ¬ villageExtensionWithinAggregateLimit ⟨True, 19890101, False⟩ 4 := by
  simp [villageExtensionWithinAggregateLimit, HistoricalContext.applies]

example : villageExtensionWithinAggregateLimit ⟨True, 19881231, False⟩ 5 := by
  simp [villageExtensionWithinAggregateLimit, HistoricalContext.applies]

end QuebecLaw.HistoricalMiningVillages.Provisions001To011
