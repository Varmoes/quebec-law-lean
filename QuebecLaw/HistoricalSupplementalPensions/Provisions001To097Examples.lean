import QuebecLaw.HistoricalSupplementalPensions.Provisions001To097

namespace QuebecLaw.HistoricalSupplementalPensions.Provisions001To097

example : ordinaryBoardReviewApplication True True True True 60 := by
  unfold ordinaryBoardReviewApplication
  decide

example : ¬ ordinaryBoardReviewApplication True True True True 61 := by
  unfold ordinaryBoardReviewApplication
  decide

example : ¬ ordinaryBoardReviewApplication False True True True 60 := by
  unfold ordinaryBoardReviewApplication
  decide

example : ordinaryDeferredAnnuityEligibility True True 45 65 9 10 := by
  unfold ordinaryDeferredAnnuityEligibility
  decide

example : ¬ ordinaryDeferredAnnuityEligibility True True 44 65 10 10 := by
  unfold ordinaryDeferredAnnuityEligibility
  decide

example : smallAnnuityCashPaymentGate True True 24 := by
  unfold smallAnnuityCashPaymentGate
  decide

example : ¬ smallAnnuityCashPaymentGate True True 25 := by
  unfold smallAnnuityCashPaymentGate
  decide

example : proRataPriorityPensionCredits True True 10 50 40 8 := by
  unfold proRataPriorityPensionCredits
  decide

example : historicalOffenceFineCeiling True 2 1150 := by
  unfold historicalOffenceFineCeiling
  decide

example : ¬ historicalOffenceFineCeiling True 1 251 := by
  unfold historicalOffenceFineCeiling
  decide

end QuebecLaw.HistoricalSupplementalPensions.Provisions001To097
