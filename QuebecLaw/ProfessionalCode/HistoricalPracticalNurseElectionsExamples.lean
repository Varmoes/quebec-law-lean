import QuebecLaw.ProfessionalCode.HistoricalPracticalNurseElections

namespace QuebecLaw.ProfessionalCode.HistoricalPracticalNurseElections

example : historicallyApplicable True 20180530 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable True 20180531 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable False 20180530 := by
  unfold historicallyApplicable
  decide

example : popularPresidentPollClose True 20170501 2017 5 1 17 := by
  unfold popularPresidentPollClose historicallyApplicable
  decide

example : ¬ popularPresidentPollClose True 20170501 2017 5 1 16 := by
  unfold popularPresidentPollClose historicallyApplicable
  decide

example : nominationTimely True 20170317 45 True True := by
  unfold nominationTimely historicallyApplicable
  decide

example : ¬ ballotRejectionGround True 20170501 1 2 True True True False False True := by
  unfold ballotRejectionGround historicallyApplicable
  decide

example : ballotRejectionGround True 20170501 1 2 True True True True False True := by
  unfold ballotRejectionGround historicallyApplicable
  decide

end QuebecLaw.ProfessionalCode.HistoricalPracticalNurseElections
