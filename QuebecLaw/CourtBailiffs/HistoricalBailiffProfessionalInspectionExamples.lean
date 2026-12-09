import QuebecLaw.CourtBailiffs.HistoricalBailiffProfessionalInspection

namespace QuebecLaw.CourtBailiffs.HistoricalBailiffProfessionalInspection

example : historicallyApplicable True 20180328 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable True 20180329 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable False 20180328 := by
  unfold historicallyApplicable
  decide

example : ¬ verificationNoticeSatisfied True 20180328 14 True True := by
  unfold verificationNoticeSatisfied historicallyApplicable
  decide

example : inquiryNoticeSatisfied True 20180328 0 False False True := by
  unfold inquiryNoticeSatisfied historicallyApplicable
  decide

example : committeeRecordingCostShare True 20180328 false true 50 := by
  unfold committeeRecordingCostShare historicallyApplicable
  decide

example : ¬ recommendationProcedureSatisfied True 20180328 90 2 5 True True True := by
  unfold recommendationProcedureSatisfied historicallyApplicable
  decide

example : verificationNoticeFormComplete True 20180328 True True True True True True True := by
  unfold verificationNoticeFormComplete historicallyApplicable
  decide

end QuebecLaw.CourtBailiffs.HistoricalBailiffProfessionalInspection
