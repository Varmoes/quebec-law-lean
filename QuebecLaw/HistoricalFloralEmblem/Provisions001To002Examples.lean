import QuebecLaw.HistoricalFloralEmblem.Provisions001To002

namespace QuebecLaw.HistoricalFloralEmblem.Provisions001To002

example : designatedFloralEmblem "lilium candidum" True :=
  ⟨True.intro, rfl⟩

example : ¬ designatedFloralEmblem "lilium candidum" False :=
  fun h => h.1

example : ¬ designatedFloralEmblem "Iris versicolor" True :=
  fun h => (by decide : "Iris versicolor" ≠ "lilium candidum") h.2

end QuebecLaw.HistoricalFloralEmblem.Provisions001To002
