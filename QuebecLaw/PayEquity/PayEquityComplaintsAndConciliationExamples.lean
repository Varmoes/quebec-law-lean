import QuebecLaw.PayEquity.PayEquityComplaintsAndConciliation

namespace QuebecLaw.PayEquity

example : section96_1PostingComplaintAvailable 100 true true 60 = true := by decide
example : section96_1PostingComplaintAvailable 100 true true 61 = false := by decide
example : section97IncompletePlanComplaintAvailable 99 true true = true := by decide
example : section97IncompletePlanComplaintAvailable 100 true true = false := by decide
example : section99AdjustmentComplaintAvailable 49 true true true true = false := by decide
example : section100MissingAuditComplaintAvailable true true false = false := rfl
example : section101ComplaintAvailable .section15 true 80 (some 60) = true := by decide
example : section101_0_1ComplaintFormComplies .section100 true false = false := rfl
example : section101_1ExtendedPrescriptionDays 100 30 = 130 := rfl
example : section102_1MayDiscloseEmployeeIdentityDuringInvestigation false = false := rfl
example : section102_2MustAppointConciliator 2 true = true := by decide
example : section102_2MandatoryDesignationTimely 61 = false := by decide
example : section102_2_2ConciliationDays true = 180 := rfl
example : section103_0_1MultiAssociationRequirementsMet true true true true 31 = false := by decide
example : section103_0_2EmployeeRefusalEffective true true 30 = true := by decide
example : section103_0_2CoveredComplaintSettled true true = false := rfl
example : section103_0_3CommissionMustSetMeasuresAndTime false false true false = true := rfl
example : section103_1Lookback .commissionInitiatedInvestigationOfCompletedExercise =
    .yearsBeforeInvestigation 1 := rfl
example : section103_1UseOfDateAllowed 20200101 20191231 = false := by decide
example : section104TribunalApplicationComplies true true true true 91 = false := by decide
example : section107CommissionMaySeekRelief .testifiesInProceeding .commissionInitiative
    true true false = false := rfl
example : section109EmployeeMayApply true 90 = true := by decide

end QuebecLaw.PayEquity
