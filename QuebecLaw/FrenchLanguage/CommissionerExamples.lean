import QuebecLaw.FrenchLanguage.Commissioner

namespace QuebecLaw.FrenchLanguage

example : commissionerAppointmentProcedureMet true true true 84 125 = true := by decide
example : commissionerDismissalResolutionAuthorized 83 125 = false := by decide
example : commissionerRemainsAfterExpiry false = true := by decide
example : commissionerTermRenewable = false := by decide
example : commissionerExercisesInsteadOfOrdinaryAuthority true .section204_19 = true := by decide
example : coveredRegulationCanApplyToParliamentaryInstitution false = false := by decide
example : commissionerMustReceiveParliamentaryComplaint true true = true := by decide
example : commissionerMustEnsureRemedy true false = false := by decide
example : commissionerAdviceDue true false true = true := by decide
example : commissionerAuditReportRequired true .government = false := by decide
example : commissionerAuditReportRequired true .nationalAssembly = true := by decide
example : progressionReportAnalysisTimely 6 = true := by decide
example : commissionerReportProcedureMet true (.nextOpeningOrResumption 3) 3 = true := by decide
example : commissionerReportProcedureMet true (.receivedWhileAssemblySitting 4) 3 = false := by decide
example : commissionerAccessDutyUnder202 true true true true = false := by decide
example : commissionerAccessDutyUnder202 true true true false = true := by decide
example : commissionerMayRefuseCommunication false true false 4 = true := by decide
example : commissionerMayRefuseCommunication false true false 5 = false := by decide
example : commissionerMayRefuseCommunication false true true 1 = false := by decide
example : commissionerMayRefuseCommunication true true true 8 = true := by decide

end QuebecLaw.FrenchLanguage
