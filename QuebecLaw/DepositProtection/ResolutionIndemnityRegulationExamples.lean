import QuebecLaw.DepositProtection.ResolutionIndemnityRegulation

namespace QuebecLaw.DepositProtection.ResolutionIndemnityRegulation

example : qualifiesAsLiability True False False 10000 False False := by
  simp [qualifiesAsLiability]
example : ¬ qualifiesAsLiability True False False 9999 False False := by
  simp [qualifiesAsLiability]
example : ¬ holdingsInSameClass True False := by simp [holdingsInSameClass]
example : payableIndemnity 1000 800 50 true = some 150 := by decide
example : payableIndemnity 1000 800 50 false = some 200 := by decide
example : payableIndemnity 1000 800 200 true = none := by decide
example : noticeTimingStartsAt (.section2Paragraphs1To3 20 (some 18)) = 18 := by decide
example : ¬ reviewObservationsTimely 46 True True := by simp [reviewObservationsTimely]
example : nominalPaymentDays .ordinarySection14Summary = 135 := by decide
example : usesTransitionalTerminology 20190612 = true := by decide
example : usesTransitionalTerminology 20190613 = false := by decide

end QuebecLaw.DepositProtection.ResolutionIndemnityRegulation
