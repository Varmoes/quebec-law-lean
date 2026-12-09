import QuebecLaw.IndustrialAccidents.MedicalCostsAndAssessmentReports

namespace QuebecLaw.IndustrialAccidents.MedicalCostsAndAssessmentReports

example : section196RAMQPaymentRequired .occupationalLungDiseaseCommitteeMember true true false =
    true := rfl
example : section196RAMQPaymentRequired .occupationalOncologicalDiseaseCommitteeMember true true false =
    false := rfl
example : section196RAMQPaymentRequired .ordinaryHealthProfessional true true true = false := rfl
example : section196PaymentComplies true false = false := rfl
example : section197CommissionReimbursementRequired true = true := rfl
example : section197ReimbursementAmount 500 15 = 515 := rfl
example : section198AgreementComplies true true false = false := rfl
example : section198_1Entitlement true true false = false := rfl
example : section198_1EquipmentProgramAmount true (some (.healthInsuranceAct, 500)) =
    some 500 := rfl
example : section198_1EquipmentProgramAmount false (some (.healthInsuranceAct, 500)) = none := rfl
example : section198_2CommissionBearsCost true = true := rfl
example : section198_2WorkerClaimAndCourtActionBarApplies true = true := rfl
example : section199CertificateDetail 14 = .expectedDate := rfl
example : section199CertificateDetail 15 = .expectedDuration := rfl
example : section199CertificateComplies true true true 14 .expectedDuration = false := rfl
example : section199ReplacementCertificateRequired true false = false := rfl
example : section200SummaryReportRequired 14 = false := rfl
example : section200SummaryReportRequired 15 = true := rfl
example : section200SummaryReportComplies 6 ⟨true, true, true, true, true, true⟩ = true := rfl
example : section200SummaryReportComplies 7 ⟨true, true, true, true, true, true⟩ = false := rfl
example : section201ImmediateCommissionNotificationRequired true = true := rfl
example : section201NotificationComplies true false = false := rfl
example : section202RequestedReportComplies 10 true true = true := rfl
example : section202RequestedReportComplies 11 true true = false := rfl
example : section203FinalReportRequired true false 14 = false := rfl
example : section203FinalReportRequired true true 14 = true := rfl
example : section203FinalReportRequired true false 15 = true := rfl
example : section203FinalReportComplies true true true true true false = false := rfl
example : section204ExaminationMayBeRequired true true true = true := rfl
example : section204WorkerMustAttend true = true := rfl
example : section204CommissionCostObligationComplies true true false = false := rfl
example : section205ApplicableList false true = .submittedListUsedAfterNextSitting := rfl
example : section205ApplicableList true true = .boardApproved := rfl
example : section205CEOAdditionPermitted true true = false := rfl
example : section205BoardMustBeInformed true = true := rfl
example : section205_1SupplementalReportPermitted .french true false true 30 = false := rfl
example : section205_1SupplementalReportPermitted .english true false true 30 = true := rfl
example : section205_1SupplementalReportPermitted .french true true true 31 = false := rfl
example : section205_1SupplementalReportComplies true true false true = false := rfl
example : section205_1MedicalAssessmentBureauReferralAvailable true = true := rfl

end QuebecLaw.IndustrialAccidents.MedicalCostsAndAssessmentReports
