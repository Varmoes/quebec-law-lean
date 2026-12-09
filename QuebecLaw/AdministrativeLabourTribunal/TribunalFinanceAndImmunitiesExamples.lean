import QuebecLaw.AdministrativeLabourTribunal.TribunalFinanceAndImmunities

namespace QuebecLaw.AdministrativeLabourTribunal

example : section98FundCredit (some .proceedsUnderTribunalTariff) = true := rfl

example : section98FinancialAdministrationRuleApplies .section54Paragraph2 = false := rfl

example : section99FundDebit false = false := rfl

example : section100FiscalYearEndMonthDay = (3, 31) := rfl

example : section101BudgetEstimatesComply ⟨true, true, true, true, true, false⟩ = false := rfl

example : section101BudgetEstimatesComply ⟨true, true, true, true, false, false⟩ = true := rfl

example : section102AuditorGeneralAuditRequired false true = true := rfl

example : section103SubmissionIsTimely .french 929 = true := by decide

example : section103SubmissionIsTimely .french 930 = false := by decide

example : section103SubmissionIsTimely .english 930 = true := by decide

example : section103SubmissionIsTimely .english 1001 = false := by decide

example : section103ReportContentComplies true true true = false := rfl

example : section103TablingIsTimely (.resumed 15) = true := by decide

example : section103TablingIsTimely (.resumed 16) = false := by decide

example : section104AnnualPlanComplies true true true true false = false := rfl

example : section105MaySubmitRegulationForGovernmentApproval .exceptionForRecourseOrDivision
    10 5 = false := by decide

example : section105MaySubmitRegulationForGovernmentApproval .exceptionForRecourseOrDivision
    10 6 = true := by decide

example : section106GovernmentMaySetTariffAndPaymentMode true = false := rfl

example : section107ActProtectedFromProceedings .personnelMember true false = false := rfl

example : section108RemedyBarred .labourRelationsOfficer .injunction true true = false := rfl

example : section108RemedyBarred .labourRelationsOfficer .injunction true false = true := rfl

example : section109RecourseBarred .chapterV_1_1 .relatedPublication true = true := rfl

end QuebecLaw.AdministrativeLabourTribunal
