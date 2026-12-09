import QuebecLaw.ProfessionalCode.HistoricalRespiratoryTherapistInspection

namespace QuebecLaw.ProfessionalCode.HistoricalRespiratoryTherapistInspection

example : historicallyApplicable True 20180131 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable True 20180201 := by
  unfold historicallyApplicable
  decide

example : ¬ historicallyApplicable False 20180131 := by
  unfold historicallyApplicable
  decide

example : ¬ ownFileConsultationAllowed True 20180131 True True True True False := by
  unfold ownFileConsultationAllowed historicallyApplicable
  decide

example : ownFileConsultationAllowed True 20180131 True True True True True := by
  unfold ownFileConsultationAllowed historicallyApplicable
  decide

example : ¬ generalInspectionNoticeSatisfied True 20180131 14 True True True := by
  unfold generalInspectionNoticeSatisfied historicallyApplicable
  decide

example : particularInquiryReportTimely True 20180131 5 True := by
  unfold particularInquiryReportTimely historicallyApplicable
  decide

example : recommendationCarries True 20180131 2 4 True True := by
  unfold recommendationCarries historicallyApplicable
  decide

end QuebecLaw.ProfessionalCode.HistoricalRespiratoryTherapistInspection
