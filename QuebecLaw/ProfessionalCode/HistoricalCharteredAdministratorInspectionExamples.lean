import QuebecLaw.ProfessionalCode.HistoricalCharteredAdministratorInspection

namespace QuebecLaw.ProfessionalCode.HistoricalCharteredAdministratorInspection

example : ordinaryNoticeSatisfied True 20261101 15 True True True := by
  unfold ordinaryNoticeSatisfied historicallyApplicable
  decide

example : ¬ ordinaryNoticeSatisfied True 20261102 15 True True True := by
  unfold ordinaryNoticeSatisfied historicallyApplicable
  decide

example : ¬ ordinaryNoticeSatisfied False 20261101 15 True True True := by
  unfold ordinaryNoticeSatisfied historicallyApplicable
  decide

example : specialInquiryNoticeSatisfied True 20261101 0 False True True := by
  unfold specialInquiryNoticeSatisfied historicallyApplicable
  decide

example : ¬ specialInquiryNoticeSatisfied True 20261101 4 True True False := by
  unfold specialInquiryNoticeSatisfied historicallyApplicable
  decide

example : committeeRecordingCostShare True 20261101 true true 100 := by
  unfold committeeRecordingCostShare historicallyApplicable
  decide

example : ¬ recommendationProcedureSatisfied True 20261101 90 3 6 True True True := by
  unfold recommendationProcedureSatisfied historicallyApplicable
  decide

example : verificationNoticeFormSatisfied True 20261101 True True True True True True := by
  unfold verificationNoticeFormSatisfied historicallyApplicable
  decide

example : ¬ specialInquiryNoticeFormSatisfied True 20261101 True False True True True True := by
  unfold specialInquiryNoticeFormSatisfied historicallyApplicable
  decide

end QuebecLaw.ProfessionalCode.HistoricalCharteredAdministratorInspection
