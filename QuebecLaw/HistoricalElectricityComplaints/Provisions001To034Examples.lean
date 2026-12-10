import QuebecLaw.HistoricalElectricityComplaints.Provisions001To034

namespace QuebecLaw.HistoricalElectricityComplaints.Provisions001To034

example : ¬ deemedElectricityCustomer True False True False := by
  simp [deemedElectricityCustomer]

example : initialComplaintProcedurePublicationTimely True 30 2 True := by
  simp [initialComplaintProcedurePublicationTimely]

example : ¬ initialComplaintProcedurePublicationTimely True 30 1 True := by
  simp [initialComplaintProcedurePublicationTimely]

example : complaintProcessingTimely True true 45 := by
  simp [complaintProcessingTimely]

example : ¬ complaintProcessingTimely True false 45 := by
  simp [complaintProcessingTimely]

example : ¬ complaintProcessingTimely False true 10 := by
  simp [complaintProcessingTimely]

example : ¬ discretionaryExaminationRefusalAvailable True False True True := by
  simp [discretionaryExaminationRefusalAvailable]

example : parallelJudicialProceedingBarsExamination True True True True := by
  simp [parallelJudicialProceedingBarsExamination]

example : ¬ recommendationResponseTimely True 15 True True True False := by
  simp [recommendationResponseTimely]

example : semiannualDistributorReportDate True 10 31 := by
  simp [semiannualDistributorReportDate]

end QuebecLaw.HistoricalElectricityComplaints.Provisions001To034
