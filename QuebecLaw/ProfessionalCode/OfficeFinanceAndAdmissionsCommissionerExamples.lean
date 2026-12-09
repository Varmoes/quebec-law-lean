import QuebecLaw.ProfessionalCode.OfficeFinanceAndAdmissionsCommissioner

namespace QuebecLaw.ProfessionalCode.OfficeFinanceAndAdmissionsCommissioner

example : annualReportTablingTimely false 60 30 := by
  simp [annualReportTablingTimely]

example : ¬ annualReportTablingTimely true 31 0 := by
  simp [annualReportTablingTimely]

example : progressReportDue 90 True := by simp [progressReportDue]
example : progressReportDue 120 True := by simp [progressReportDue]
example : ¬ progressReportDue 119 True := by simp [progressReportDue]
example : ¬ progressReportDue 120 False := by simp [progressReportDue]

example : ¬ matterWithinAdmissionScope True .excludedEducationalProgram := by
  simp [matterWithinAdmissionScope]

example : complaintExaminationMustStop False True := by simp [complaintExaminationMustStop]

end QuebecLaw.ProfessionalCode.OfficeFinanceAndAdmissionsCommissioner
