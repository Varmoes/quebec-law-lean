import QuebecLaw.HistoricalLandsAndForests.Provisions086To169

namespace QuebecLaw.HistoricalLandsAndForests.Provisions086To169

example : replacedByForestAct True 85 19870401 := by simp [replacedByForestAct]

example : replacedByForestAct True 168 19870401 := by simp [replacedByForestAct]

example : ¬ replacedByForestAct True 169 19870401 := by simp [replacedByForestAct]

example : ¬ replacedByForestAct True 85 19870331 := by simp [replacedByForestAct]

example : ¬ replacedByForestAct False 85 19870401 := by simp [replacedByForestAct]

end QuebecLaw.HistoricalLandsAndForests.Provisions086To169
