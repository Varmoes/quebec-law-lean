import QuebecLaw.PublicContracting.PromptPayment001To047

namespace QuebecLaw.PublicContracting.PromptPayment001To047

example : ¬ requestSendingDaySatisfied true 2 := by
  simp [requestSendingDaySatisfied]

example : ¬ requestDeemedValidByUnraisedDeficiency False False := by
  simp [requestDeemedValidByUnraisedDeficiency]

example : publicBodyPerformanceWithholdingWithinCap 1000 100 := by
  simp [publicBodyPerformanceWithholdingWithinCap]

example : ¬ ordinaryRecusationNoticeTimely 2 True False True := by
  simp [ordinaryRecusationNoticeTimely]

end QuebecLaw.PublicContracting.PromptPayment001To047
