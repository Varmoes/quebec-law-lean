import QuebecLaw.HighwaySafety.HistoricalLowSpeedPilot

namespace QuebecLaw.HighwaySafety.HistoricalLowSpeedPilot

example : nonGemRoadLimit ⟨True⟩ 51 True := by simp [nonGemRoadLimit]

example : ¬ gemRoadLimit ⟨True⟩ 40 True := by simp [gemRoadLimit]

example : permittedCrossing ⟨True⟩ 60 true True := by simp [permittedCrossing]

example : ¬ permittedCrossing ⟨True⟩ 41 true False := by simp [permittedCrossing]

example : ¬ beforeEffectiveRevocation ⟨True⟩ 20130717 := by simp [beforeEffectiveRevocation]

example : ¬ beforeEffectiveRevocation ⟨False⟩ 20130716 := by simp [beforeEffectiveRevocation]

example : signMeaning ⟨True⟩ .a .prohibited := by simp [signMeaning]

example : signMeaning ⟨True⟩ .b .followIndicatedDirection := by simp [signMeaning]

end QuebecLaw.HighwaySafety.HistoricalLowSpeedPilot
