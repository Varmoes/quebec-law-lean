import QuebecLaw.ProfessionalCode.DisciplinePanelAndSyndicInquiry

namespace QuebecLaw.ProfessionalCode.DisciplinePanelAndSyndicInquiry

example : interimRequestGate 5 True True := by simp [interimRequestGate]

example : ¬ interimRequestGate 4 True True := by simp [interimRequestGate]

example : progressReportDue 90 True := by simp [progressReportDue]

example : progressReportDue 150 True := by simp [progressReportDue]

example : ¬ progressReportDue 149 True := by simp [progressReportDue]

example : ¬ conciliationProposalGate True True True False := by simp [conciliationProposalGate]

example : conciliationSettlement True True True True := by simp [conciliationSettlement]

end QuebecLaw.ProfessionalCode.DisciplinePanelAndSyndicInquiry
