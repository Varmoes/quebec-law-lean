import QuebecLaw.LegalAid.RefusalReviewAndSpecialServices

namespace QuebecLaw.LegalAid.RefusalReviewAndSpecialServices

example : ¬ refusalOrWithdrawalAvailable True True False False False False False := by
  unfold refusalOrWithdrawalAvailable
  decide

example : refusalOrWithdrawalAvailable True False False False False False True := by
  unfold refusalOrWithdrawalAvailable
  decide

example : recoveryPrescribed True True True False := by
  unfold recoveryPrescribed
  decide

example : reviewApplicationTimely True False False 30 := by
  unfold reviewApplicationTimely
  decide

example : ¬ eligibilityContestReviewTimely True True 16 := by
  unfold eligibilityContestReviewTimely
  decide

example : ¬ chosenPrivateCounselMustBeEntrusted True True True True := by
  unfold chosenPrivateCounselMustBeEntrusted
  decide

example : ¬ alternationSatisfied True True True True := by
  unfold alternationSatisfied
  decide

example : alternationSatisfied True False True True := by
  unfold alternationSatisfied
  decide

end QuebecLaw.LegalAid.RefusalReviewAndSpecialServices
