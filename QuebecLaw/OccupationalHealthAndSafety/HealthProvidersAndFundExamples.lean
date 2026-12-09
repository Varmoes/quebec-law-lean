import QuebecLaw.OccupationalHealthAndSafety.HealthProvidersAndFund

namespace QuebecLaw.OccupationalHealthAndSafety.HealthProvidersAndFund

example : dangerReportingRequired false true true true = true := by decide
example : dangerReportingRequired true false true false = false := by decide
example : deteriorationNoticeRequired false true true = false := by decide
example : activityReportRecipients false = [] := by decide
example : workplaceAccessPermitted true true false = false := by decide
example : hasSection126Rights .directorDesignee = true := by decide
example : minimumRetentionYear 1980 2010 = 2030 := by decide
example : minimumRetentionYear 1980 1990 = 2020 := by decide
example : DirectorDuty.ensureRequestedServiceLocation ∉ directorDuties false := by decide
example : DirectorDuty.ensureRequestedServiceLocation ∈ directorDuties true := by decide
example : medicalRecordDisclosureRequired true false true false = false := by decide
example : medicalRecordDisclosureRequired true false true true = true := by decide
example : initialFundTransferRequired true true = false := by decide
example : 1263 ∉ applicableCivilCodeArticles := by decide
example : 1316 ∈ applicableCivilCodeArticles := by decide
example : fundPaysExpense false true true = false := by decide
example : fundPaysExpense true false false = true := by decide
example : tablingTriggerDay false 100 120 = 120 := by decide
example : booksExaminationRequired false true = true := by decide

end QuebecLaw.OccupationalHealthAndSafety.HealthProvidersAndFund
