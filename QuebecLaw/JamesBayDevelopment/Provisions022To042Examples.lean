import QuebecLaw.JamesBayDevelopment.Provisions022To042

open QuebecLaw.JamesBayDevelopment.Provisions022To042

example : ¬ boardNoticeWaived False True True := by
  unfold boardNoticeWaived
  decide

example : nonmanualSignatureComplies .electronic True False ∧
    ¬ nonmanualSignatureComplies .facsimile True False := by
  unfold nonmanualSignatureComplies
  decide

example : ¬ thirdPartyDirectorCivilDefenceDuty True True True False := by
  unfold thirdPartyDirectorCivilDefenceDuty
  decide

example : penalDirectorExpenseCondition False False True := by
  unfold penalDirectorExpenseCondition
  decide

example : authorizedShareCapitalDollars = 100000000 := rfl

example : ¬ postReductionSubscriptionGate 101 100 True True True True := by
  unfold postReductionSubscriptionGate
  decide
