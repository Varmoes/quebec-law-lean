import QuebecLaw.PenalProcedure.PenaltyNotices

namespace QuebecLaw.PenalProcedure.PenaltyNotices

example : ¬ generalWarrantLegalGate True True True True False := by
  simp [generalWarrantLegalGate]

example : noticeExtensionLegalGate 3 True True True True := by
  simp [noticeExtensionLegalGate]

example : ¬ noticeExtensionLegalGate 4 True True True True := by
  simp [noticeExtensionLegalGate]

example : productionOrderChallenge 30 3 True True True := by
  simp [productionOrderChallenge]

example : ¬ productionOrderChallenge 30 2 True True True := by
  simp [productionOrderChallenge]

example : penalVenue False False False True := by simp [penalVenue]

end QuebecLaw.PenalProcedure.PenaltyNotices
